SELECT
    customer_id,
    SUM(payment_value) AS total_spent,
    ROW_NUMBER() OVER (ORDER BY SUM(payment_value) DESC) AS row_num
FROM GOLD.fact_orders
GROUP BY customer_id
LIMIT 5;

SELECT
    seller_id,
    SUM(payment_value) AS total_sales,
    RANK() OVER (ORDER BY SUM(payment_value) DESC) AS seller_rank
FROM GOLD.fact_orders
GROUP BY seller_id;


SELECT
    p.product_category_name,
    SUM(f.payment_value) AS total_sales,
    DENSE_RANK() OVER (ORDER BY SUM(f.payment_value) DESC) AS category_rank
FROM GOLD.fact_orders f
JOIN GOLD.dim_products p
ON f.product_id = p.product_id
GROUP BY p.product_category_name;


SELECT
    order_purchase_timestamp,
    payment_value,
    SUM(payment_value)
        OVER (ORDER BY order_purchase_timestamp)
        AS running_total
FROM GOLD.fact_orders;


SELECT
    order_purchase_timestamp,
    payment_value,
    LAG(payment_value)
        OVER (ORDER BY order_purchase_timestamp)
        AS previous_order
FROM GOLD.fact_orders;


SELECT
    order_purchase_timestamp,
    payment_value,
    LEAD(payment_value)
        OVER (ORDER BY order_purchase_timestamp)
        AS next_order
FROM GOLD.fact_orders;