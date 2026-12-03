import os
import snowflake.connector
from getpass import getpass

conn = None

try:
    conn = snowflake.connector.connect(
        account=os.getenv("SNOWFLAKE_ACCOUNT"),
        user=os.getenv("SNOWFLAKE_USER"),
        password=getpass("Snowflake password: "),
        warehouse="SNOWFLAKE_LEARNING_WH",
        database="ECOMMERCE_DB",
        schema="GOLD",
        login_timeout=30
    )

    cur = conn.cursor()

    cur.execute("""
        CREATE TABLE IF NOT EXISTS FACT_ORDERS_ORDER_LEVEL (
            ORDER_ID STRING,
            CUSTOMER_ID STRING,
            ORDER_STATUS STRING,
            ORDER_PURCHASE_TIMESTAMP TIMESTAMP_NTZ,
            ORDER_APPROVED_AT TIMESTAMP_NTZ,
            ORDER_DELIVERED_CARRIER_DATE TIMESTAMP_NTZ,
            ORDER_DELIVERED_CUSTOMER_DATE TIMESTAMP_NTZ,
            ORDER_ESTIMATED_DELIVERY_DATE TIMESTAMP_NTZ,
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

    print("FACT_ORDERS_ORDER_LEVEL table is ready!")

    cur.execute("""
        SELECT COUNT(*)
        FROM ECOMMERCE_DB.GOLD.FACT_ORDERS_ORDER_LEVEL
    """)
    print("Current row count:", cur.fetchone()[0])

except Exception as e:
    print("Error:", e)

finally:
    if conn:
        conn.close()