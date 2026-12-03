SELECT SUM(payment_value) AS total_sales
FROM GOLD.fact_orders;


SELECT COUNT(DISTINCT order_id) AS total_orders
FROM GOLD.fact_orders;


SELECT
    p.product_category_name,
    COUNT(*) AS total_orders
FROM GOLD.fact_orders f
JOIN GOLD.dim_products p
ON f.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY total_orders DESC
LIMIT 10;



SHOW COLUMNS IN TABLE GOLD.DIM_PRODUCTS;


-- Top 10 Most Ordered Product Categories

SELECT
    p.product_category_name,
    COUNT(*) AS total_orders
FROM GOLD.fact_orders f
JOIN GOLD.dim_products p
    ON f.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY total_orders DESC
LIMIT 10;

SELECT
    ROUND(SUM(payment_value),2) AS total_revenue
FROM GOLD.fact_orders;


SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM GOLD.fact_orders;

SELECT
    COUNT(DISTINCT customer_id) AS total_customers
FROM GOLD.fact_orders;


SELECT
    s.seller_city,
    SUM(f.payment_value) AS total_sales
FROM GOLD.fact_orders f
JOIN GOLD.dim_sellers s
ON f.seller_id = s.seller_id
GROUP BY s.seller_city
ORDER BY total_sales DESC
LIMIT 10;


SELECT
    payment_type,
    COUNT(*) AS total_payments
FROM GOLD.fact_orders
GROUP BY payment_type
ORDER BY total_payments DESC;

SELECT
    ROUND(AVG(review_score),2) AS average_review_score
FROM GOLD.fact_orders;


SELECT
    order_status,
    COUNT(*) AS total_orders
FROM GOLD.fact_orders
GROUP BY order_status
ORDER BY total_orders DESC;


SELECT
    c.customer_state,
    ROUND(SUM(f.payment_value),2) AS total_revenue
FROM GOLD.fact_orders f
JOIN GOLD.dim_customers c
ON f.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY total_revenue DESC
LIMIT 10;


SELECT
    s.seller_state,
    ROUND(SUM(f.payment_value),2) AS total_revenue
FROM GOLD.fact_orders f
JOIN GOLD.dim_sellers s
ON f.seller_id = s.seller_id
GROUP BY s.seller_state
ORDER BY total_revenue DESC
LIMIT 10;


SELECT
    p.product_category_name,
    ROUND(AVG(f.price),2) AS average_price
FROM GOLD.fact_orders f
JOIN GOLD.dim_products p
ON f.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY average_price DESC
LIMIT 10;


SELECT
    p.product_category_name,
    ROUND(AVG(f.freight_value),2) AS average_freight
FROM GOLD.fact_orders f
JOIN GOLD.dim_products p
ON f.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY average_freight DESC;


SELECT
    customer_id,
    ROUND(SUM(payment_value),2) AS total_spent
FROM GOLD.fact_orders
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 10;


SELECT
    ROUND(AVG(payment_value),2) AS average_order_value
FROM GOLD.fact_orders;


SELECT
    ROUND(SUM(freight_value),2) AS total_freight
FROM GOLD.fact_orders;

