USE sql_challenges;


DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
  order_id INT,
  order_date DATE,
  order_status VARCHAR(20)
);

INSERT INTO orders VALUES
(1, '2024-07-01', 'Shipped'),
(2, '2024-07-01', 'Cancelled'),
(3, '2024-07-01', 'Shipped'),
(4, '2024-07-02', 'Processing'),
(5, '2024-07-02', 'Shipped'),
(6, '2024-07-02', 'Cancelled'),
(7, '2024-07-03', 'Shipped');

SELECT * FROM orders;
-- approach #1
SELECT
	order_date,
	COUNT(CASE order_status WHEN 'Shipped' THEN 1 END) AS shipped,
	COUNT(CASE order_status WHEN 'Cancelled' THEN 1 END) AS cancelled,
	COUNT(CASE order_status WHEN 'Processing' THEN 1 END) AS processing
FROM orders
GROUP BY order_date;

-- approach #2
SELECT
	order_date,
	Shipped AS shipped,
	Cancelled AS cancelled,
	Processing AS processing
FROM orders
PIVOT (
	COUNT(order_id) FOR order_status
		IN (Shipped, Cancelled, Processing)
) AS p1;