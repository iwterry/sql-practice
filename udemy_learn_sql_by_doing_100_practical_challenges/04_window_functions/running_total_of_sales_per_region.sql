USE sql_challenges;


DROP TABLE IF EXISTS orders;


CREATE TABLE orders (
  order_id INT,
  order_date DATE,
  region VARCHAR(50),
  amount DECIMAL(10, 2)
);

INSERT INTO orders (order_id, order_date, region, amount) VALUES
(1, '2023-01-01', 'North', 1200),
(2, '2023-01-02', 'North', 800),
(3, '2023-01-01', 'South', 400),
(4, '2023-01-03', 'North', 900),
(5, '2023-01-02', 'South', 1000);

SELECT * FROM orders;

SELECT
	order_id,
	region,
	order_date,
	amount,
	SUM(amount) OVER(PARTITION BY region ORDER BY order_date) AS running_total
FROM orders
ORDER BY region, order_date;