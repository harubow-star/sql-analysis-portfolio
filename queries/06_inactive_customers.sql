 -- 注文したことがない顧客を抽出してください。

-- select customer_id, customer_name
-- from customers
-- EXCEPT

-- select c.customer_id, c.customer_name
-- from customers c
-- join orders o
-- on c.customer_id = o.customer_id;

SELECT
    c.customer_id,
    c.customer_name
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.customer_id IS NULL;