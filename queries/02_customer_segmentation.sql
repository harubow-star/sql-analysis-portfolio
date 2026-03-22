-- SELECT
--     c.customer_id,
--     c.customer_name,
--     SUM(oi.sales_amount) AS total_sales,
--     CASE
--         WHEN SUM(oi.sales_amount)>= 7000
--         THEN 'VIP'
--         WHEN SUM(oi.sales_amount) >= 3000 and SUM(oi.sales_amount) < 7000 
--         THEN 'Regular'
--         ELSE 'Light'
--     END AS customer_rank
-- FROM customers c
-- JOIN orders o
--     ON c.customer_id = o.customer_id
-- JOIN order_items oi
--     ON o.order_id = oi.order_id
-- GROUP BY
--     c.customer_id,
--     c.customer_name
-- ORDER BY total_sales DESC;


-- 他の書き方
-- WITH customer_sales AS (
--     SELECT
--         c.customer_id,
--         c.customer_name,
--         SUM(oi.sales_amount) AS total_sales
--     FROM customers c
--     JOIN orders o
--         ON c.customer_id = o.customer_id
--     JOIN order_items oi
--         ON o.order_id = oi.order_id
--     GROUP BY
--         c.customer_id,
--         c.customer_name
-- )

-- SELECT
--     customer_id,
--     customer_name,
--     total_sales,
--     CASE
--         WHEN total_sales >= 7000 THEN 'VIP'
--         WHEN total_sales >= 3000 THEN 'Regular'
--         ELSE 'Light'
--     END AS customer_rank
-- FROM customer_sales
-- ORDER BY total_sales DESC;

-- 問題２
WITH customer_sales AS (
    SELECT
        c.customer_id,
        c.customer_name,
        count(distinct o.order_id) as order_count,
        SUM(oi.sales_amount) AS total_sales
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY
        c.customer_id,
        c.customer_name
)

SELECT
    customer_id,
    customer_name,
    order_count,
    total_sales,
    CASE
        WHEN total_sales >= 7000 and order_count >= 2 THEN 'VIP'
        WHEN total_sales >= 3000 THEN 'Regular'
        ELSE 'Light'
    END AS customer_rank
FROM customer_sales
ORDER BY total_sales DESC;