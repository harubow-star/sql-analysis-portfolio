-- 2回以上注文している顧客を抽出してください。

SELECT
    c.customer_id,
    c.customer_name,
    o1.order_date AS first_order_date,
    o2.order_date AS repeat_order_date
FROM customers c
JOIN orders o1
    ON c.customer_id = o1.customer_id
JOIN orders o2
    ON c.customer_id = o2.customer_id
WHERE o1.order_date < o2.order_date
ORDER BY first_order_date;