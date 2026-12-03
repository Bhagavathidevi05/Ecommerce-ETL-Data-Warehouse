import os
from pathlib import Path
from getpass import getpass

import pandas as pd
import pyarrow.dataset as ds
import snowflake.connector
from snowflake.connector.pandas_tools import write_pandas

# 1. Read the validated Gold data
data_path = Path("data/gold/fact_orders_order_level_typed")
df = ds.dataset(data_path, format="parquet").to_table().to_pandas()

timestamp_columns = [
    "order_purchase_timestamp",
    "order_approved_at",
    "order_delivered_carrier_date",
    "order_delivered_customer_date",
    "order_estimated_delivery_date",
]

# Keep original timestamp values for validation
expected_payment_total = round(
    pd.to_numeric(df["order_payment_total"]).sum(), 2
)
expected_rows = len(df)

# Convert timestamps to text, preserving missing values
for col in timestamp_columns:
    df[col] = pd.to_datetime(df[col]).dt.strftime("%Y-%m-%d %H:%M:%S")

print("Local rows:", expected_rows)
print("Expected payment total:", expected_payment_total)
print(df[["order_id", "order_purchase_timestamp"]].head())

# 2. Connect to Snowflake
password = getpass("Enter your Snowflake password: ")

conn = snowflake.connector.connect(
    account=os.getenv("SNOWFLAKE_ACCOUNT"),
    user=os.getenv("SNOWFLAKE_USER"),
    password=password,
    warehouse=os.getenv("SNOWFLAKE_WAREHOUSE", "COMPUTE_WH"),
    database="ECOMMERCE_DB",
    schema="GOLD",
    role=os.getenv("SNOWFLAKE_ROLE", "ACCOUNTADMIN"),
    login_timeout=30,
)

try:
    cur = conn.cursor()

    # 3. Create a separate target table with timestamp columns as VARCHAR.
    # This table is only for staging the upload; the original stays unchanged.
    cur.execute("""
        CREATE TABLE IF NOT EXISTS ECOMMERCE_DB.GOLD.FACT_ORDERS_ORDER_LEVEL_STAGE (
            ORDER_ID STRING,
            CUSTOMER_ID STRING,
            ORDER_STATUS STRING,
            ORDER_PURCHASE_TIMESTAMP VARCHAR,
            ORDER_APPROVED_AT VARCHAR,
            ORDER_DELIVERED_CARRIER_DATE VARCHAR,
            ORDER_DELIVERED_CUSTOMER_DATE VARCHAR,
            ORDER_ESTIMATED_DELIVERY_DATE VARCHAR,
            ORDER_PAYMENT_TOTAL NUMBER(12,2),
            PAYMENT_RECORD_COUNT NUMBER(10,0),
            ORDER_ITEM_COUNT NUMBER(10,0),
            ITEM_PRICE_TOTAL NUMBER(12,2),
            FREIGHT_TOTAL NUMBER(12,2),
            DISTINCT_PRODUCTS NUMBER(10,0),
            DISTINCT_SELLERS NUMBER(10,0),
            REVIEW_RECORD_COUNT NUMBER(10,0),
            AVERAGE_REVIEW_SCORE FLOAT
        )
    """)

    cur.execute("""
        SELECT COUNT(*)
        FROM ECOMMERCE_DB.GOLD.FACT_ORDERS_ORDER_LEVEL_STAGE
    """)
    existing_rows = cur.fetchone()[0]
    print("Existing staging rows:", existing_rows)

    if existing_rows != 0:
        raise RuntimeError(
            "Staging table is not empty. Stopping to prevent duplicate data."
        )

    # 4. Upload to the staging table
    success, chunks, rows_loaded, output = write_pandas(
        conn,
        df,
        "FACT_ORDERS_ORDER_LEVEL_STAGE",
        database="ECOMMERCE_DB",
        schema="GOLD",
        auto_create_table=False,
        overwrite=False,
        quote_identifiers=False,
        chunk_size=10000,
    )

    print("Upload successful:", success)
    print("Chunks uploaded:", chunks)
    print("Rows uploaded:", rows_loaded)

    if not success or rows_loaded != expected_rows:
        raise RuntimeError("Staging upload failed validation.")

    # 5. Convert text timestamps explicitly into a separate corrected table
    cur.execute("""
        CREATE TABLE IF NOT EXISTS
        ECOMMERCE_DB.GOLD.FACT_ORDERS_ORDER_LEVEL_FIXED
        LIKE ECOMMERCE_DB.GOLD.FACT_ORDERS_ORDER_LEVEL
    """)

    cur.execute("""
        SELECT COUNT(*)
        FROM ECOMMERCE_DB.GOLD.FACT_ORDERS_ORDER_LEVEL_FIXED
    """)
    fixed_rows = cur.fetchone()[0]

    if fixed_rows != 0:
        raise RuntimeError(
            "Corrected table is not empty. Stopping to prevent duplicates."
        )

    cur.execute("""
        INSERT INTO ECOMMERCE_DB.GOLD.FACT_ORDERS_ORDER_LEVEL_FIXED
        SELECT
            ORDER_ID,
            CUSTOMER_ID,
            ORDER_STATUS,
            TRY_TO_TIMESTAMP_NTZ(ORDER_PURCHASE_TIMESTAMP, 'YYYY-MM-DD HH24:MI:SS'),
            TRY_TO_TIMESTAMP_NTZ(ORDER_APPROVED_AT, 'YYYY-MM-DD HH24:MI:SS'),
            TRY_TO_TIMESTAMP_NTZ(ORDER_DELIVERED_CARRIER_DATE, 'YYYY-MM-DD HH24:MI:SS'),
            TRY_TO_TIMESTAMP_NTZ(ORDER_DELIVERED_CUSTOMER_DATE, 'YYYY-MM-DD HH24:MI:SS'),
            TRY_TO_TIMESTAMP_NTZ(ORDER_ESTIMATED_DELIVERY_DATE, 'YYYY-MM-DD HH24:MI:SS'),
            ORDER_PAYMENT_TOTAL,
            PAYMENT_RECORD_COUNT,
            ORDER_ITEM_COUNT,
            ITEM_PRICE_TOTAL,
            FREIGHT_TOTAL,
            DISTINCT_PRODUCTS,
            DISTINCT_SELLERS,
            REVIEW_RECORD_COUNT,
            AVERAGE_REVIEW_SCORE
        FROM ECOMMERCE_DB.GOLD.FACT_ORDERS_ORDER_LEVEL_STAGE
    """)

    # 6. Validate row count, unique orders, payment total and timestamps
    cur.execute("""
        SELECT
            COUNT(*),
            COUNT(DISTINCT ORDER_ID),
            ROUND(SUM(ORDER_PAYMENT_TOTAL), 2),
            MIN(ORDER_PURCHASE_TIMESTAMP),
            MAX(ORDER_PURCHASE_TIMESTAMP),
            COUNT_IF(ORDER_PURCHASE_TIMESTAMP IS NULL)
        FROM ECOMMERCE_DB.GOLD.FACT_ORDERS_ORDER_LEVEL_FIXED
    """)

    result = cur.fetchone()
    print("Corrected table validation:", result)

    if result[0] != expected_rows or result[1] != expected_rows:
        raise RuntimeError("Corrected table row-count validation failed.")

    from decimal import Decimal
    if result[2] != expected_payment_total:
        raise RuntimeError("Corrected table payment-total validation failed.")

    print("Corrected table passed row, order and payment validation.")
    print("Original Snowflake table has not been modified.")

finally:
    conn.close()
