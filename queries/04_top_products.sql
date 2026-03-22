-- 商品ごとの売上を集計し、
--売上が3000円以上の商品だけを抽出してください。

-- select p.product_id, p.product_name, 
-- p.category, 
-- sum(oi.sales_amount) as total_sales,
-- sum(oi.quantity) as total_quantity
-- from order_items oi
-- join products p
--     on oi.product_id = p.product_id
-- group by oi.product_id, p.product_name, p.category
-- having sum(oi.sales_amount) >= 3000
-- order by total_sales desc;



-- 売上 TOP3商品 を出してください。　--
with product_sales as (
select p.product_id,
p.product_name,
sum(oi.sales_amount) as total_sales
from order_items oi
join products p
on oi.product_id = p.product_id
group by p.product_id, p.product_name
),

ranked_products as (
select product_id, product_name, total_sales,
rank() over (order by total_sales desc) as sales_rank
from product_sales
)

select *
from ranked_products
where sales_rank <= 3;