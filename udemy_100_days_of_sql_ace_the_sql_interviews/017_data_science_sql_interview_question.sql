USE sql_challenges;

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;


CREATE TABLE products (
	id INT,
	"name" VARCHAR(10)
);

CREATE TABLE orders (
	order_id INT,
	customer_id INT,
	product_id INT,
);


INSERT INTO products(id, "name")
VALUES 
	(1, 'A'),
	(2, 'B'),
	(3, 'C'),
	(4, 'D'),
	(5, 'E');

INSERT INTO orders(order_id, customer_id, product_id)
VALUES
	(1, 1, 1),
	(1, 1, 2),
	(1, 1, 3),
	(2, 2, 1),
	(2, 2, 2),
	(2, 2, 4),
	(3, 1, 5);


SELECT * FROM products;
SELECT * FROM orders;

WITH cte1 AS (
	SELECT
		o.order_id,
		o.product_id,
		p."name" AS product_name
	FROM orders AS o
	INNER JOIN products AS p
	ON o.product_id = p.id
)
SELECT
	CONCAT_WS(' ', c1.product_name, c2.product_name) AS product_pair,
	COUNT(*) AS purchase_frequency
FROM cte1 AS c1
INNER JOIN cte1 AS c2
ON c1.order_id = c2.order_id AND c1.product_id < c2.product_id
GROUP BY CONCAT_WS(' ', c1.product_name, c2.product_name);
