--  商品売上ランキング

-- 商品ごとの売上を集計し、
-- 売上ランキングを作成してください。

WITH product_sales AS (
    SELECT
        p.product_id,
        p.product_name,
        SUM(oi.sales_amount) AS total_sales
    FROM order_items oi
    JOIN products p
        ON oi.product_id = p.product_id
    GROUP BY
        p.product_id,
        p.product_name
)

SELECT
    product_id,
    product_name,
    total_sales,
    RANK() OVER (ORDER BY total_sales DESC) AS sales_rank
FROM product_sales
ORDER BY total_sales DESC;

-- 問題

-- 商品ごとの売上を集計し、
-- カテゴリごとに商品売上ランキング を作成してください。

WITH product_sales AS (
    SELECT
        p.product_id,
        p.product_name,
        p.category,
        SUM(oi.sales_amount) AS total_sales
    FROM order_items oi
    JOIN products p
        ON oi.product_id = p.product_id
    GROUP BY
        p.product_id,
        p.product_name,
        p.category
)

SELECT
    product_id,
    product_name,
    category,
    total_sales,
    RANK() OVER (
        PARTITION BY category
        ORDER BY total_sales DESC
    ) AS category_rank
FROM product_sales
ORDER BY
    category,
    category_rank;


