SELECT
    p.category,
    SUM(oi.sales_amount) AS total_sales,
    SUM(oi.quantity) AS total_quantity
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY total_sales DESC; 
