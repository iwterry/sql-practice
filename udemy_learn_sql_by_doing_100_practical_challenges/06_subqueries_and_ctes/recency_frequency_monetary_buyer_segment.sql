USE sql_challenges;


DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
  order_id INT,
  user_id INT,
  order_date DATE,
  amount INT
);

INSERT INTO orders VALUES
(1, 101, '2025-07-14', 100),
(2, 101, '2025-06-20', 100),
(3, 101, '2025-05-15', 100),
(4, 102, '2025-06-01', 200),
(5, 102, '2025-04-15', 200),
(6, 103, '2025-03-01', 500),
(7, 104, '2025-07-01', 150);

SELECT * FROM orders;

WITH cte1 AS (
	SELECT
		user_id,
		DATEDIFF(DAY,MAX(order_date),DATEFROMPARTS(2025, 7, 15)) AS recency_days,
		COUNT(CASE WHEN DATEDIFF(DAY, order_date, DATEFROMPARTS(2025, 7, 15)) <= 90 THEN 1 END) AS frequency,
		SUM(CASE WHEN DATEDIFF(DAY, order_date, DATEFROMPARTS(2025, 7, 15)) <= 90 THEN amount END) AS total_spent
	FROM orders
	GROUP BY user_id
)
SELECT
	user_id,
	recency_days, 
	frequency,
	COALESCE(total_spent, 0) AS total_spent,
	CASE
		WHEN recency_days <= 30 AND frequency >= 3 AND total_spent >= 300 THEN 'Champions'
		WHEN recency_days <= 60 AND frequency >= 2 THEN 'Loyal'
		WHEN recency_days > 60 THEN 'At Risk'
		ELSE 'Others'
	END AS segment
FROM cte1;
