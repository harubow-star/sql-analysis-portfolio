WITH first_orders AS (
    SELECT
        customer_id,
        MIN(order_date) AS first_order_date
    FROM orders
    GROUP BY customer_id
),
repeat_orders AS (
    SELECT
        o.customer_id,
        MIN(o.order_date) AS repeat_order_date
    FROM orders o
    JOIN first_orders f
        ON o.customer_id = f.customer_id
    WHERE o.order_date > f.first_order_date
    GROUP BY o.customer_id
)

SELECT
    c.customer_id,
    c.customer_name,
    f.first_order_date,
    r.repeat_order_date
FROM customers c
JOIN first_orders f
    ON c.customer_id = f.customer_id
JOIN repeat_orders r
    ON c.customer_id = r.customer_id
ORDER BY f.first_order_date;
