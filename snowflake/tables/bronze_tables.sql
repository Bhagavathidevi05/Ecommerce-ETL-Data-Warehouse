USE DATABASE ECOMMERCE_DB;
USE SCHEMA BRONZE;

----------------------------------------------------------
-- CUSTOMERS
----------------------------------------------------------

CREATE TABLE IF NOT EXISTS customers (
    customer_id STRING,
    customer_unique_id STRING,
    customer_zip_code_prefix INTEGER,
    customer_city STRING,
    customer_state STRING
);

----------------------------------------------------------
-- ORDERS
----------------------------------------------------------

CREATE TABLE IF NOT EXISTS orders (
    order_id STRING,
    customer_id STRING,
    order_status STRING,
    order_purchase_timestamp STRING,
    order_approved_at STRING,
    order_delivered_carrier_date STRING,
    order_delivered_customer_date STRING,
    order_estimated_delivery_date STRING
);

----------------------------------------------------------
-- ORDER ITEMS
----------------------------------------------------------

CREATE TABLE IF NOT EXISTS order_items (
    order_id STRING,
    order_item_id INTEGER,
    product_id STRING,
    seller_id STRING,
    shipping_limit_date STRING,
    price FLOAT,
    freight_value FLOAT
);

----------------------------------------------------------
-- PAYMENTS
----------------------------------------------------------

CREATE TABLE IF NOT EXISTS payments (
    order_id STRING,
    payment_sequential INTEGER,
    payment_type STRING,
    payment_installments INTEGER,
    payment_value FLOAT
);

----------------------------------------------------------
-- PRODUCTS
----------------------------------------------------------

CREATE TABLE IF NOT EXISTS products (
    product_id STRING,
    product_category_name STRING,
    product_name_length INTEGER,
    product_description_length INTEGER,
    product_photos_qty INTEGER,
    product_weight_g INTEGER,
    product_length_cm INTEGER,
    product_height_cm INTEGER,
    product_width_cm INTEGER
);

----------------------------------------------------------
-- REVIEWS
----------------------------------------------------------

CREATE TABLE IF NOT EXISTS reviews (
    review_id STRING,
    order_id STRING,
    review_score INTEGER,
    review_comment_title STRING,
    review_comment_message STRING,
    review_creation_date STRING,
    review_answer_timestamp STRING
);

----------------------------------------------------------
-- SELLERS
----------------------------------------------------------

CREATE TABLE IF NOT EXISTS sellers (
    seller_id STRING,
    seller_zip_code_prefix INTEGER,
    seller_city STRING,
    seller_state STRING
);

----------------------------------------------------------
-- GEOLOCATION
----------------------------------------------------------

CREATE TABLE IF NOT EXISTS geolocation (
    geolocation_zip_code_prefix INTEGER,
    geolocation_lat FLOAT,
    geolocation_lng FLOAT,
    geolocation_city STRING,
    geolocation_state STRING
);

----------------------------------------------------------
-- CATEGORY TRANSLATION
----------------------------------------------------------

CREATE TABLE IF NOT EXISTS category_translation (
    product_category_name STRING,
    product_category_name_english STRING
);


SHOW TABLES IN SCHEMA BRONZE;


SELECT COUNT(*) FROM customers;
SELECT COUNT(*) FROM orders;
SELECT COUNT(*) FROM order_items;
SELECT COUNT(*) FROM payments;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM reviews;
SELECT COUNT(*) FROM sellers;
SELECT COUNT(*) FROM geolocation;
SELECT COUNT(*) FROM category_translation;
