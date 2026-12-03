USE DATABASE ECOMMERCE_DB;
USE SCHEMA GOLD;

-------------------------------------------------------
-- SALES SUMMARY VIEW
-------------------------------------------------------

CREATE OR REPLACE VIEW vw_sales_summary AS
SELECT
    DATE(fo.order_purchase_timestamp) AS order_date,
    COUNT(DISTINCT fo.order_id) AS total_orders,
    SUM(fo.payment_value) AS total_sales,
    AVG(fo.payment_value) AS average_order_value
FROM fact_orders fo
GROUP BY DATE(fo.order_purchase_timestamp);

-------------------------------------------------------
-- PRODUCT SALES VIEW
-------------------------------------------------------

CREATE OR REPLACE VIEW vw_product_sales AS
SELECT
    dp.product_category_name,
    COUNT(DISTINCT fo.order_id) AS total_orders,
    SUM(fo.price) AS total_revenue,
    AVG(fo.price) AS average_price
FROM fact_orders fo
JOIN dim_products dp
    ON fo.product_id = dp.product_id
GROUP BY dp.product_category_name;

-------------------------------------------------------
-- SELLER SALES VIEW
-------------------------------------------------------

CREATE OR REPLACE VIEW vw_seller_sales AS
SELECT
    ds.seller_state,
    COUNT(DISTINCT ds.seller_id) AS total_sellers,
    COUNT(DISTINCT fo.order_id) AS total_orders,
    SUM(fo.payment_value) AS total_sales,
    AVG(fo.payment_value) AS average_sales
FROM fact_orders fo
JOIN dim_sellers ds
    ON fo.seller_id = ds.seller_id
GROUP BY ds.seller_state;

-------------------------------------------------------
-- CUSTOMER SUMMARY VIEW
-------------------------------------------------------

CREATE OR REPLACE VIEW vw_customer_summary AS
SELECT
    dc.customer_state,
    COUNT(DISTINCT dc.customer_id) AS total_customers,
    COUNT(DISTINCT fo.order_id) AS total_orders,
    SUM(fo.payment_value) AS total_spent,
    AVG(fo.payment_value) AS average_order_value
FROM fact_orders fo
JOIN dim_customers dc
    ON fo.customer_id = dc.customer_id
GROUP BY dc.customer_state;

-------------------------------------------------------
-- REVIEW SUMMARY VIEW
-------------------------------------------------------

CREATE OR REPLACE VIEW vw_review_summary AS
SELECT
    review_score,
    COUNT(*) AS total_reviews,
    ROUND(AVG(payment_value),2) AS average_order_value
FROM fact_orders
GROUP BY review_score;

-------------------------------------------------------
-- MONTHLY SALES VIEW
-------------------------------------------------------

CREATE OR REPLACE VIEW vw_monthly_sales AS
SELECT
    YEAR(order_purchase_timestamp) AS sales_year,
    MONTH(order_purchase_timestamp) AS sales_month,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(payment_value) AS total_sales
FROM fact_orders
GROUP BY
    YEAR(order_purchase_timestamp),
    MONTH(order_purchase_timestamp)
ORDER BY
    sales_year,
    sales_month;

SHOW VIEWS IN SCHEMA GOLD;

SELECT * FROM vw_sales_summary LIMIT 10;