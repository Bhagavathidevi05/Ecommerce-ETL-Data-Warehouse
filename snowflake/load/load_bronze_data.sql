USE WAREHOUSE ECOMMERCE_WH;
USE DATABASE ECOMMERCE_DB;
USE SCHEMA BRONZE;

---------------------------------------------------
-- CUSTOMERS
---------------------------------------------------

PUT 'file://D:/project/Ecommerce_ETL/data/bronze/customers/*.parquet'
@ECOMMERCE_STAGE/customers
AUTO_COMPRESS=FALSE
OVERWRITE=TRUE;

COPY INTO customers
FROM @ECOMMERCE_STAGE/customers
FILE_FORMAT=(FORMAT_NAME=parquet_format)
MATCH_BY_COLUMN_NAME=CASE_INSENSITIVE;

---------------------------------------------------
-- ORDERS
---------------------------------------------------

PUT 'file://D:/project/Ecommerce_ETL/data/bronze/orders/*.parquet'
@ECOMMERCE_STAGE/orders
AUTO_COMPRESS=FALSE
OVERWRITE=TRUE;

COPY INTO orders
FROM @ECOMMERCE_STAGE/orders
FILE_FORMAT=(FORMAT_NAME=parquet_format)
MATCH_BY_COLUMN_NAME=CASE_INSENSITIVE;

---------------------------------------------------
-- ORDER ITEMS
---------------------------------------------------

PUT 'file://D:/project/Ecommerce_ETL/data/bronze/order_items/*.parquet'
@ECOMMERCE_STAGE/order_items
AUTO_COMPRESS=FALSE
OVERWRITE=TRUE;

COPY INTO order_items
FROM @ECOMMERCE_STAGE/order_items
FILE_FORMAT=(FORMAT_NAME=parquet_format)
MATCH_BY_COLUMN_NAME=CASE_INSENSITIVE;

---------------------------------------------------
-- PAYMENTS
---------------------------------------------------

PUT 'file://D:/project/Ecommerce_ETL/data/bronze/payments/*.parquet'
@ECOMMERCE_STAGE/payments
AUTO_COMPRESS=FALSE
OVERWRITE=TRUE;

COPY INTO payments
FROM @ECOMMERCE_STAGE/payments
FILE_FORMAT=(FORMAT_NAME=parquet_format)
MATCH_BY_COLUMN_NAME=CASE_INSENSITIVE;

---------------------------------------------------
-- PRODUCTS
---------------------------------------------------

PUT 'file://D:/project/Ecommerce_ETL/data/bronze/products/*.parquet'
@ECOMMERCE_STAGE/products
AUTO_COMPRESS=FALSE
OVERWRITE=TRUE;

COPY INTO products
FROM @ECOMMERCE_STAGE/products
FILE_FORMAT=(FORMAT_NAME=parquet_format)
MATCH_BY_COLUMN_NAME=CASE_INSENSITIVE;

---------------------------------------------------
-- REVIEWS
---------------------------------------------------

PUT 'file://D:/project/Ecommerce_ETL/data/bronze/reviews/*.parquet'
@ECOMMERCE_STAGE/reviews
AUTO_COMPRESS=FALSE
OVERWRITE=TRUE;

COPY INTO reviews
FROM @ECOMMERCE_STAGE/reviews
FILE_FORMAT=(FORMAT_NAME=parquet_format)
MATCH_BY_COLUMN_NAME=CASE_INSENSITIVE;

---------------------------------------------------
-- SELLERS
---------------------------------------------------

PUT 'file://D:/project/Ecommerce_ETL/data/bronze/sellers/*.parquet'
@ECOMMERCE_STAGE/sellers
AUTO_COMPRESS=FALSE
OVERWRITE=TRUE;

COPY INTO sellers
FROM @ECOMMERCE_STAGE/sellers
FILE_FORMAT=(FORMAT_NAME=parquet_format)
MATCH_BY_COLUMN_NAME=CASE_INSENSITIVE;

---------------------------------------------------
-- GEOLOCATION
---------------------------------------------------

PUT 'file://D:/project/Ecommerce_ETL/data/bronze/geolocation/*.parquet'
@ECOMMERCE_STAGE/geolocation
AUTO_COMPRESS=FALSE
OVERWRITE=TRUE;

COPY INTO geolocation
FROM @ECOMMERCE_STAGE/geolocation
FILE_FORMAT=(FORMAT_NAME=parquet_format)
MATCH_BY_COLUMN_NAME=CASE_INSENSITIVE;

---------------------------------------------------
-- CATEGORY TRANSLATION
---------------------------------------------------

PUT 'file://D:/project/Ecommerce_ETL/data/bronze/category_translation/*.parquet'
@ECOMMERCE_STAGE/category_translation
AUTO_COMPRESS=FALSE
OVERWRITE=TRUE;

COPY INTO category_translation
FROM @ECOMMERCE_STAGE/category_translation
FILE_FORMAT=(FORMAT_NAME=parquet_format)
MATCH_BY_COLUMN_NAME=CASE_INSENSITIVE;

SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM order_items;
SELECT COUNT(*) FROM payments;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM reviews;
SELECT COUNT(*) FROM sellers;
SELECT COUNT(*) FROM geolocation;
SELECT COUNT(*) FROM category_translation;







USE WAREHOUSE ECOMMERCE_WH;
USE DATABASE ECOMMERCE_DB;
USE SCHEMA BRONZE;

---------------------------------------------------
-- CUSTOMERS
---------------------------------------------------

PUT 'file://D:/project/Ecommerce_ETL/data/bronze/customers/*.parquet'
@ECOMMERCE_STAGE/customers
AUTO_COMPRESS=FALSE
OVERWRITE=TRUE;

TRUNCATE TABLE customers;

COPY INTO customers
FROM @ECOMMERCE_STAGE/customers
FILE_FORMAT=(FORMAT_NAME=PARQUET_FORMAT)
MATCH_BY_COLUMN_NAME=CASE_INSENSITIVE
FORCE=TRUE;

---------------------------------------------------
-- ORDERS
---------------------------------------------------

PUT 'file://D:/project/Ecommerce_ETL/data/bronze/orders/*.parquet'
@ECOMMERCE_STAGE/orders
AUTO_COMPRESS=FALSE
OVERWRITE=TRUE;

TRUNCATE TABLE orders;

COPY INTO orders
FROM @ECOMMERCE_STAGE/orders
FILE_FORMAT=(FORMAT_NAME=PARQUET_FORMAT)
MATCH_BY_COLUMN_NAME=CASE_INSENSITIVE
FORCE=TRUE;

---------------------------------------------------
-- ORDER ITEMS
---------------------------------------------------

PUT 'file://D:/project/Ecommerce_ETL/data/bronze/order_items/*.parquet'
@ECOMMERCE_STAGE/order_items
AUTO_COMPRESS=FALSE
OVERWRITE=TRUE;

TRUNCATE TABLE order_items;

COPY INTO order_items
FROM @ECOMMERCE_STAGE/order_items
FILE_FORMAT=(FORMAT_NAME=PARQUET_FORMAT)
MATCH_BY_COLUMN_NAME=CASE_INSENSITIVE
FORCE=TRUE;

---------------------------------------------------
-- PAYMENTS
---------------------------------------------------

PUT 'file://D:/project/Ecommerce_ETL/data/bronze/payments/*.parquet'
@ECOMMERCE_STAGE/payments
AUTO_COMPRESS=FALSE
OVERWRITE=TRUE;

TRUNCATE TABLE payments;

COPY INTO payments
FROM @ECOMMERCE_STAGE/payments
FILE_FORMAT=(FORMAT_NAME=PARQUET_FORMAT)
MATCH_BY_COLUMN_NAME=CASE_INSENSITIVE
FORCE=TRUE;

---------------------------------------------------
-- PRODUCTS
---------------------------------------------------

PUT 'file://D:/project/Ecommerce_ETL/data/bronze/products/*.parquet'
@ECOMMERCE_STAGE/products
AUTO_COMPRESS=FALSE
OVERWRITE=TRUE;

TRUNCATE TABLE products;

COPY INTO products
FROM @ECOMMERCE_STAGE/products
FILE_FORMAT=(FORMAT_NAME=PARQUET_FORMAT)
MATCH_BY_COLUMN_NAME=CASE_INSENSITIVE
FORCE=TRUE;

---------------------------------------------------
-- REVIEWS
---------------------------------------------------

PUT 'file://D:/project/Ecommerce_ETL/data/bronze/reviews/*.parquet'
@ECOMMERCE_STAGE/reviews
AUTO_COMPRESS=FALSE
OVERWRITE=TRUE;

TRUNCATE TABLE reviews;

COPY INTO reviews
FROM @ECOMMERCE_STAGE/reviews
FILE_FORMAT=(FORMAT_NAME=PARQUET_FORMAT)
MATCH_BY_COLUMN_NAME=CASE_INSENSITIVE
FORCE=TRUE;

---------------------------------------------------
-- SELLERS
---------------------------------------------------

PUT 'file://D:/project/Ecommerce_ETL/data/bronze/sellers/*.parquet'
@ECOMMERCE_STAGE/sellers
AUTO_COMPRESS=FALSE
OVERWRITE=TRUE;

TRUNCATE TABLE sellers;

COPY INTO sellers
FROM @ECOMMERCE_STAGE/sellers
FILE_FORMAT=(FORMAT_NAME=PARQUET_FORMAT)
MATCH_BY_COLUMN_NAME=CASE_INSENSITIVE
FORCE=TRUE;

---------------------------------------------------
-- GEOLOCATION
---------------------------------------------------

PUT 'file://D:/project/Ecommerce_ETL/data/bronze/geolocation/*.parquet'
@ECOMMERCE_STAGE/geolocation
AUTO_COMPRESS=FALSE
OVERWRITE=TRUE;

TRUNCATE TABLE geolocation;

COPY INTO geolocation
FROM @ECOMMERCE_STAGE/geolocation
FILE_FORMAT=(FORMAT_NAME=PARQUET_FORMAT)
MATCH_BY_COLUMN_NAME=CASE_INSENSITIVE
FORCE=TRUE;

---------------------------------------------------
-- CATEGORY TRANSLATION
---------------------------------------------------

PUT 'file://D:/project/Ecommerce_ETL/data/bronze/category_translation/*.parquet'
@ECOMMERCE_STAGE/category_translation
AUTO_COMPRESS=FALSE
OVERWRITE=TRUE;

TRUNCATE TABLE category_translation;

COPY INTO category_translation
FROM @ECOMMERCE_STAGE/category_translation
FILE_FORMAT=(FORMAT_NAME=PARQUET_FORMAT)
MATCH_BY_COLUMN_NAME=CASE_INSENSITIVE
FORCE=TRUE;

---------------------------------------------------
-- VERIFY DATA
---------------------------------------------------

SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'payments', COUNT(*) FROM payments
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'reviews', COUNT(*) FROM reviews
UNION ALL
SELECT 'sellers', COUNT(*) FROM sellers
UNION ALL
SELECT 'geolocation', COUNT(*) FROM geolocation
UNION ALL
SELECT 'category_translation', COUNT(*) FROM category_translation;