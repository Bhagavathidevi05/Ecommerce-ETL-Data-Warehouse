
import os
import snowflake.connector
from getpass import getpass

conn = None
cur = None

try:
    account = os.getenv("SNOWFLAKE_ACCOUNT")
    user = os.getenv("SNOWFLAKE_USER")

    if not account or not user:
        raise ValueError("SNOWFLAKE_ACCOUNT and SNOWFLAKE_USER must be set.")

    password = getpass("Enter your Snowflake password: ")

    conn = snowflake.connector.connect(
        account=account,
        user=user,
        password=password,
        warehouse="COMPUTE_WH",
        database="ECOMMERCE_DB",
        role="ACCOUNTADMIN"
    )

    print("Connected to Snowflake successfully!")

    cur = conn.cursor()
    cur.execute("""
        SELECT CURRENT_ACCOUNT(),
               CURRENT_USER(),
               CURRENT_ROLE(),
               CURRENT_WAREHOUSE()
    """)

    print(cur.fetchone())

except Exception as e:
    print("Connection failed:", e)

finally:
    if cur:
        cur.close()
    if conn:
        conn.close()
