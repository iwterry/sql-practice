USE sql_challenges;


DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;

CREATE TABLE products (
  product_id INT,
  category   VARCHAR(100)
);

CREATE TABLE orders (
  order_id   INT,
  product_id INT,
  status     VARCHAR(20)
);

INSERT INTO products (product_id, category) VALUES
(101, 'Electronics'),
(102, 'Electronics'),
(103, 'Clothing'),
(104, 'Clothing'),
(105, 'Clothing'),
(106, 'Clothing'),
(107, 'Furniture'),
(108, 'Furniture');

INSERT INTO orders (order_id, product_id, status) VALUES
(1, 101, 'Completed'),
(2, 101, 'Cancelled'),
(3, 102, 'Completed'),
(4, 103, 'Cancelled'),
(5, 104, 'Completed'),
(6, 104, 'Cancelled'),
(7, 105, 'Completed'),
(8, 105, 'Cancelled'),
(9, 106, 'Completed'),
(10, 107, 'Cancelled'),
(11, 108, 'Completed');

SELECT * FROM products;
SELECT * FROM orders;

WITH cte1 AS (
	SELECT
		p.category,
		COUNT(*) AS total_orders,
		COUNT(CASE status WHEN 'Cancelled' THEN 1 END) AS cancelled_orders
	FROM products AS p
	INNER JOIN orders AS o
	ON p.product_id = o.product_id
	GROUP BY category
)
SELECT
	category,
	total_orders,
	cancelled_orders,
	FORMAT((cancelled_orders * 100.0) / total_orders, 'F2') AS cancelled_percentage
FROM cte1
WHERE total_orders >= 5
ORDER BY (cancelled_orders * 1.0) / total_orders DESC;