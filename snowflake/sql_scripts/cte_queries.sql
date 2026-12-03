WITH monthly_sales AS (
    SELECT
        YEAR(order_purchase_timestamp) AS sales_year,
        MONTH(order_purchase_timestamp) AS sales_month,
        SUM(payment_value) AS total_sales
    FROM GOLD.fact_orders
    GROUP BY
        YEAR(order_purchase_timestamp),
        MONTH(order_purchase_timestamp)
)

SELECT *
FROM monthly_sales
ORDER BY sales_year, sales_month;

WITH category_sales AS (
    SELECT
        p.PRODUCT_CATEGORY_NAME,
        COUNT(f.ORDER_ID) AS TOTAL_ORDERS
    FROM GOLD.FACT_ORDERS f
    JOIN GOLD.DIM_PRODUCTS p
        ON f.PRODUCT_ID = p.PRODUCT_ID
    GROUP BY p.PRODUCT_CATEGORY_NAME
)

SELECT *
FROM category_sales
ORDER BY TOTAL_ORDERS DESC
LIMIT 10;

WITH customer_spending AS (
    SELECT
        customer_id,
        SUM(payment_value) AS total_spent
    FROM GOLD.fact_orders
    GROUP BY customer_id
)

SELECT *
FROM customer_spending
ORDER BY total_spent DESC
LIMIT 10;

WITH seller_sales AS (
    SELECT
        seller_id,
        COUNT(order_id) AS total_orders,
        SUM(payment_value) AS total_sales
    FROM GOLD.fact_orders
    GROUP BY seller_id
)


SELECT *
FROM seller_sales
ORDER BY total_sales DESC
LIMIT 10;

WITH review_summary AS (
    SELECT
        review_score,
        COUNT(*) AS total_reviews
    FROM GOLD.fact_orders
    GROUP BY review_score
)

SELECT *
FROM review_summary
ORDER BY review_score;

