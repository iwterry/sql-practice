USE sql_challenges;


DROP TABLE IF EXISTS orders

CREATE TABLE orders (
  order_id    INT,
  brand_name  VARCHAR(100),
  is_returned BIT
);

INSERT INTO orders VALUES
(1, 'Nike', 'true'),
(2, 'Nike', 'false'),
(3, 'Adidas', 'true'),
(4, 'Nike', 'true'),
(5, 'Adidas', 'false'),
(6, 'Reebok', 'false'),
(7, 'Reebok', 'false'),
(8, 'Adidas', 'true');

SELECT * FROM orders;

SELECT
	brand_name,
	COUNT(*) AS total_orders,
	COUNT(CASE is_returned WHEN 'true' THEN 1 END) AS returned_orders,
	FORMAT(
		(COUNT(CASE is_returned WHEN 'true' THEN 1 END) * 100.0) / COUNT(*),
		'F2'
	) AS return_percentage
FROM orders
GROUP BY brand_name
ORDER BY (COUNT(CASE is_returned WHEN 'true' THEN 1 END) * 1.0) / COUNT(*) DESC;
