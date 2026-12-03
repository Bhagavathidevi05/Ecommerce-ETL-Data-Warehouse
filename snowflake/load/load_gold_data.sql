USE WAREHOUSE ECOMMERCE_WH;
USE DATABASE ECOMMERCE_DB;
USE SCHEMA GOLD;

---------------------------------------------------
-- DIM_CUSTOMERS
---------------------------------------------------

TRUNCATE TABLE dim_customers;

INSERT INTO dim_customers
SELECT DISTINCT
    customer_id,
    customer_unique_id,
    customer_city,
    customer_state
FROM SILVER.customers;

---------------------------------------------------
-- DIM_PRODUCTS
---------------------------------------------------

TRUNCATE TABLE dim_products;

INSERT INTO dim_products
SELECT DISTINCT
    product_id,
    product_category_name,
    product_name_length,
    product_description_length,
    product_photos_qty,
    product_weight_g
FROM SILVER.products;

---------------------------------------------------
-- DIM_SELLERS
---------------------------------------------------

TRUNCATE TABLE dim_sellers;

INSERT INTO dim_sellers
SELECT DISTINCT
    seller_id,
    seller_city,
    seller_state
FROM SILVER.sellers;

---------------------------------------------------
-- DIM_DATE
---------------------------------------------------

TRUNCATE TABLE dim_date;

INSERT INTO dim_date
SELECT DISTINCT
    CAST(order_purchase_timestamp AS DATE) AS order_purchase_date,
    YEAR(order_purchase_timestamp),
    QUARTER(order_purchase_timestamp),
    MONTH(order_purchase_timestamp),
    MONTHNAME(order_purchase_timestamp),
    WEEK(order_purchase_timestamp),
    DAY(order_purchase_timestamp),
    DAYNAME(order_purchase_timestamp)
FROM SILVER.orders
WHERE order_purchase_timestamp IS NOT NULL;

---------------------------------------------------
-- FACT_ORDERS
---------------------------------------------------

TRUNCATE TABLE fact_orders;

INSERT INTO fact_orders
SELECT

    o.order_id,
    o.customer_id,
    oi.product_id,
    oi.seller_id,

    o.order_status,
    o.order_purchase_timestamp,
    o.order_approved_at,
    oi.shipping_limit_date,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date,

    p.payment_type,
    p.payment_installments,
    p.payment_value,

    oi.price,
    oi.freight_value,

    r.review_score

FROM SILVER.orders o

LEFT JOIN SILVER.order_items oi
ON o.order_id = oi.order_id

LEFT JOIN SILVER.payments p
ON o.order_id = p.order_id

LEFT JOIN SILVER.reviews r
ON o.order_id = r.order_id;

SELECT 'dim_customers' AS table_name, COUNT(*) FROM GOLD.dim_customers
UNION ALL
SELECT 'dim_products', COUNT(*) FROM GOLD.dim_products
UNION ALL
SELECT 'dim_sellers', COUNT(*) FROM GOLD.dim_sellers
UNION ALL
SELECT 'dim_date', COUNT(*) FROM GOLD.dim_date
UNION ALL
SELECT 'fact_orders', COUNT(*) FROM GOLD.fact_orders;