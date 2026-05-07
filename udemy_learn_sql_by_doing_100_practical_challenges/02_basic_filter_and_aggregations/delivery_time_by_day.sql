USE sql_challenges;


DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
  order_id INT,
  order_date DATE,
  delivery_date DATE
);

INSERT INTO orders (order_id, order_date, delivery_date) VALUES
(1, '2024-01-05', '2024-01-07'),  -- Friday to Sunday (2 days)
(2, '2024-01-06', '2024-01-09'),  -- Saturday to Tuesday (3 days)
(3, '2024-01-08', '2024-01-09'),  -- Monday to Tuesday (1 day)
(4, '2024-01-07', '2024-01-10');  -- Sunday to Wednesday (3 days)

SELECT * FROM orders;

WITH cte1 AS (
	SELECT
		CASE
			WHEN DATEPART(WEEKDAY, order_date) BETWEEN 2 AND 6 THEN 'Weekday'
			WHEN DATEPART(WEEKDAY, order_date) IN (1, 7) THEN 'Weekend'
		END AS order_type,
		DATEDIFF(DAY, order_date, delivery_date) AS num_days_for_delivery
	FROM orders
)
SELECT
	order_type,
	AVG(CAST(num_days_for_delivery AS FLOAT)) AS avg_delivery_days
FROM cte1
GROUP BY order_type;
