USE DATABASE ECOMMERCE_DB;
USE SCHEMA BRONZE;

CREATE OR REPLACE STAGE ecommerce_stage
COMMENT = 'Stage for loading Parquet files from ETL pipeline';

SHOW STAGES;