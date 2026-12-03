
import snowflake.connector
from getpass import getpass
from pathlib import Path
import os

password = getpass("Enter your Snowflake password: ")

conn = snowflake.connector.connect(
    account=os.getenv("SNOWFLAKE_ACCOUNT"),
    user=os.getenv("SNOWFLAKE_USER"),
    password=password,
    warehouse=os.getenv("SNOWFLAKE_WAREHOUSE", "COMPUTE_WH"),
    database="ECOMMERCE_DB",
    schema="BRONZE",
    role=os.getenv("SNOWFLAKE_ROLE", "ACCOUNTADMIN")
)

cur = conn.cursor()

folders = [
    "customers",
    "orders",
    "order_items",
    "payments",
    "products",
    "reviews_corrected",
    "sellers",
    "geolocation",
    "category_translation"
]

try:
    for folder_name in folders:
        folder = Path(f"data/bronze/{folder_name}").resolve()

        if not folder.exists():
            print(f"Folder not found: {folder}")
            continue

        file_uri = "file://" + str(folder).replace("\\", "/") + "/*.parquet"

        stage_path = (
            f"@ECOMMERCE_DB.BRONZE.ECOMMERCE_STAGE/{folder_name}"
        )

        sql = f"""
        PUT '{file_uri}'
        {stage_path}
        AUTO_COMPRESS=FALSE
        OVERWRITE=TRUE
        """

        cur.execute(sql)

        print(f"\nUpload results for {folder_name}:")
        for row in cur.fetchall():
            print(row)

    print("\nAll available Bronze folders uploaded!")

finally:
    cur.close()
    conn.close()
