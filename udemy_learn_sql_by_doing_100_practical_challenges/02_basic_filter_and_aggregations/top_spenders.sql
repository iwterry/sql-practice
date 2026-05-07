USE sql_challenges;


DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
  order_id INT,
  user_id INT,
  order_date DATE,
  total_amt INT
);

INSERT INTO orders VALUES
(101, 1, '2024-01-01', 2500),
(102, 1, '2024-01-05', 8000),
(103, 2, '2024-01-02', 3000),
(104, 3, '2024-01-04', 12000),
(105, 2, '2024-01-07', 3500),
(106, 4, '2024-01-09', 9500);

SELECT * FROM orders;


SELECT
	user_id,
	SUM(total_amt) AS total_spend
FROM orders
GROUP BY user_id
HAVING SUM(total_amt) > 10000
ORDER BY 2 DESC;