USE sql_challenges;


DROP TABLE IF EXISTS order_returns;
DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
  order_id INT,
  customer_id INT
);

CREATE TABLE order_returns (
  order_id INT
);

INSERT INTO orders VALUES
(101, 1),
(102, 1),
(103, 1),
(104, 2),
(105, 2),
(106, 3);

INSERT INTO order_returns VALUES
(101),
(103),
(104);

SELECT * FROM orders;
SELECT * FROM order_returns;

SELECT 
	o.customer_id,
	COUNT(o.order_id) AS total_orders,
	COUNT("or".order_id) AS total_returns,
	FORMAT(
		CASE COUNT(o.order_id) 
			WHEN 0 THEN 0.0
			ELSE (COUNT("or".order_id) * 100.0) / COUNT(o.order_id)
		END,
		'F2'
	) AS return_rate
FROM orders AS o
LEFT JOIN order_returns AS "or"
ON o.order_id = "or".order_id
GROUP BY o.customer_id
HAVING CAST(COUNT("or".order_id) AS FLOAT) / NULLIF(COUNT(o.order_id), 0) > 0.5
