USE WAREHOUSE ECOMMERCE_WH;
USE DATABASE ECOMMERCE_DB;
USE SCHEMA BRONZE;

DROP TABLE IF EXISTS reviews;

CREATE TABLE reviews (
    review_id STRING,
    order_id STRING,
    review_score STRING,
    review_comment_title STRING,
    review_comment_message STRING,
    review_creation_date STRING,
    review_answer_timestamp STRING
);

COPY INTO reviews
FROM @ECOMMERCE_STAGE/reviews
FILE_FORMAT = (FORMAT_NAME = PARQUET_FORMAT)
MATCH_BY_COLUMN_NAME = CASE_INSENSITIVE
FORCE = TRUE;

SELECT COUNT(*) FROM reviews;



USE WAREHOUSE ECOMMERCE_WH;
USE DATABASE ECOMMERCE_DB;
USE SCHEMA BRONZE;

DROP TABLE IF EXISTS sellers;

CREATE TABLE sellers (
    seller_id STRING,
    seller_zip_code_prefix STRING,
    seller_city STRING,
    seller_state STRING
);

COPY INTO sellers
FROM @ECOMMERCE_STAGE/sellers
FILE_FORMAT = (FORMAT_NAME = PARQUET_FORMAT)
MATCH_BY_COLUMN_NAME = CASE_INSENSITIVE
FORCE = TRUE;

SELECT COUNT(*) FROM sellers;

LIST @ECOMMERCE_STAGE/sellers;

PUT 'file://D:/project/Ecommerce_ETL/data/bronze/sellers/*.parquet'
@ECOMMERCE_STAGE/sellers
AUTO_COMPRESS=FALSE
OVERWRITE=TRUE;



SELECT COUNT(*) FROM sellers;




USE WAREHOUSE ECOMMERCE_WH;
USE DATABASE ECOMMERCE_DB;
USE SCHEMA BRONZE;

DROP TABLE IF EXISTS geolocation;

CREATE TABLE geolocation (
    geolocation_zip_code_prefix STRING,
    geolocation_lat STRING,
    geolocation_lng STRING,
    geolocation_city STRING,
    geolocation_state STRING
);

PUT 'file://D:/project/Ecommerce_ETL/data/bronze/geolocation/*.parquet'
@ECOMMERCE_STAGE/geolocation
AUTO_COMPRESS=FALSE
OVERWRITE=TRUE;

COPY INTO geolocation
FROM @ECOMMERCE_STAGE/geolocation
FILE_FORMAT=(FORMAT_NAME=PARQUET_FORMAT)
MATCH_BY_COLUMN_NAME=CASE_INSENSITIVE
FORCE=TRUE;

SELECT COUNT(*) FROM geolocation;


USE WAREHOUSE ECOMMERCE_WH;
USE DATABASE ECOMMERCE_DB;
USE SCHEMA BRONZE;

DROP TABLE IF EXISTS category_translation;

CREATE TABLE category_translation (
    product_category_name STRING,
    product_category_name_english STRING
);

PUT 'file://D:/project/Ecommerce_ETL/data/bronze/category_translation/*.parquet'
@ECOMMERCE_STAGE/category_translation
AUTO_COMPRESS=FALSE
OVERWRITE=TRUE;

COPY INTO category_translation
FROM @ECOMMERCE_STAGE/category_translation
FILE_FORMAT=(FORMAT_NAME=PARQUET_FORMAT)
MATCH_BY_COLUMN_NAME=CASE_INSENSITIVE
FORCE=TRUE;

SELECT COUNT(*) FROM category_translation;