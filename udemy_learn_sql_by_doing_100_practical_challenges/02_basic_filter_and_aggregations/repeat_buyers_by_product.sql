USE sql_challenges;


DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;


CREATE TABLE products (
  product_id INT,
  category VARCHAR(100)
);

CREATE TABLE orders (
  order_id INT,
  user_id INT,
  product_id INT
);



INSERT INTO products (product_id, category) VALUES
(201, 'Skincare'),
(202, 'Skincare'),
(203, 'Makeup'),
(204, 'Makeup');

INSERT INTO orders (order_id, user_id, product_id) VALUES
(1, 101, 201),
(2, 101, 202),
(3, 102, 203),
(4, 101, 204),
(5, 103, 201),
(6, 102, 204);


SELECT * FROM orders;
SELECT * FROM products;

WITH cte1 AS (
	SELECT
		p.category,
		o.user_id,
		COUNT(*) AS num_purchases
	FROM products AS p
	INNER JOIN orders AS o
	ON p.product_id = o.product_id
	GROUP BY category, user_id
	HAVING COUNT(*) > 1
)
SELECT
	category,
	COUNT(*) AS repeat_user_count
FROM cte1
GROUP BY category;