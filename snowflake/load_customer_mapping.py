import os
from pathlib import Path
from getpass import getpass

import pandas as pd
import snowflake.connector
from snowflake.connector.pandas_tools import write_pandas

# 1. Read the original customer CSV
csv_path = Path("data/raw/olist_customers_dataset.csv")
customers = pd.read_csv(csv_path)

mapping = customers[["customer_id", "customer_unique_id"]].copy()
mapping.columns = ["CUSTOMER_ID", "CUSTOMER_UNIQUE_ID"]

print("Customer mapping rows:", len(mapping))
print("Unique customer IDs:", mapping["CUSTOMER_ID"].nunique())
print("Unique customer unique IDs:", mapping["CUSTOMER_UNIQUE_ID"].nunique())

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

    # 3. Safety check: stop if the target table is not empty
    cur.execute("""
        SELECT COUNT(*)
        FROM ECOMMERCE_DB.GOLD.CUSTOMER_MAPPING
    """)
    existing_rows = cur.fetchone()[0]
    print("Existing mapping rows:", existing_rows)

    if existing_rows != 0:
        raise RuntimeError(
            "Customer mapping table is not empty. "
            "No data was loaded."
        )

    # 4. Load the mapping without replacing the table
    success, chunks, rows_loaded, output = write_pandas(
        conn,
        mapping,
        "CUSTOMER_MAPPING",
        database="ECOMMERCE_DB",
        schema="GOLD",
        auto_create_table=False,
        overwrite=False,
        quote_identifiers=False,
        chunk_size=10000,
    )

    print("Load successful:", success)
    print("Chunks loaded:", chunks)
    print("Rows loaded:", rows_loaded)

    # 5. Verify the loaded mapping
    cur.execute("""
        SELECT
            COUNT(*) AS TOTAL_ROWS,
            COUNT(DISTINCT CUSTOMER_ID) AS DISTINCT_CUSTOMER_IDS,
            COUNT(DISTINCT CUSTOMER_UNIQUE_ID) AS DISTINCT_UNIQUE_IDS
        FROM ECOMMERCE_DB.GOLD.CUSTOMER_MAPPING
    """)
    print("Mapping validation:", cur.fetchone())

finally:
    conn.close()
