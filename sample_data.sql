 INSERT INTO customers (customer_id, customer_name, signup_date) VALUES
(1, 'Tanaka', '2024-01-10'),
(2, 'Sato', '2024-01-15'),
(3, 'Suzuki', '2024-02-01'),
(4, 'Kobayashi', '2024-02-10'),
(5, 'Yamada', '2024-03-05'),
(6, 'Ito', '2024-03-20'),
(7, 'Watanabe', '2024-04-01');

INSERT INTO products (product_id, product_name, category, price) VALUES
(1, 'Notebook', 'Stationery', 500),
(2, 'Pen', 'Stationery', 200),
(3, 'Bag', 'Fashion', 3000),
(4, 'Bottle', 'Lifestyle', 1500),
(5, 'Mouse', 'Electronics', 2500),
(6, 'Keyboard', 'Electronics', 4500);

INSERT INTO orders (order_id, customer_id, order_date) VALUES
(1, 1, '2024-03-01'),
(2, 2, '2024-03-03'),
(3, 1, '2024-03-10'),
(4, 3, '2024-03-12'),
(5, 4, '2024-03-15'),
(6, 2, '2024-04-01'),
(7, 5, '2024-04-05'),
(8, 1, '2024-04-07'),
(9, 6, '2024-04-12'),
(10, 2, '2024-05-01');

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, sales_amount) VALUES
(1, 1, 1, 2, 1000),
(2, 1, 2, 3, 600),
(3, 2, 3, 1, 3000),
(4, 3, 5, 1, 2500),
(5, 4, 4, 2, 3000),
(6, 5, 2, 5, 1000),
(7, 6, 3, 1, 3000),
(8, 7, 1, 1, 500),
(9, 7, 4, 1, 1500),
(10, 8, 6, 1, 4500),
(11, 9, 2, 2, 400),
(12, 10, 3, 1, 3000);
