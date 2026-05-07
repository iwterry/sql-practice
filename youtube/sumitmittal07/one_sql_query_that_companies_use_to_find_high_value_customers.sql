USE sql_challenges;

-- problem scenario retrieved from https://www.youtube.com/watch?v=jrEiEjcmspU

DROP TABLE IF EXISTS Purchases;
CREATE TABLE Purchases (
	purchase_id INT PRIMARY KEY,
	customer_id INT,
	purchase_date DATE,
	amount DECIMAL(10, 2)
);

INSERT INTO Purchases(purchase_id, customer_id, purchase_date, amount)
VALUES
	(1, 101, '2023-01-15', 12000.00),
	(2, 101, '2023-02-10', 11000.00),
	(3, 101, '2023-03-20', 10500.00),
	(4, 101, '2023-04-10', 11500.00),
	(5, 101, '2023-05-15', 13000.00),
	(6, 101, '2023-06-25', 12500.00),
	(7, 101, '2023-07-20', 14000.00),
	(8, 101, '2023-08-05', 11000.00),
	(9, 101, '2023-09-15', 15000.00),
	(10, 101, '2023-10-10', 16000.00),
	(11, 101, '2023-11-30', 17000.00),
	(12, 101, '2023-12-20', 18000.00),
	(13, 102, '2023-01-10', 5000.00),
	(14, 102, '2023-02-15', 8000.00),
	(15, 102, '2023-04-10', 6000.00),
	(16, 102, '2023-05-20', 7000.00),
	(17, 102, '2023-06-10', 8000.00),
	(18, 102, '2023-08-15', 9000.00),
	(19, 102, '2023-09-10', 6500.00),
	(20, 102, '2023-10-30', 7000.00),
	(21, 102, '2023-11-15', 10000.00),
	(22, 103, '2023-01-25', 9500.00),
	(23, 103, '2023-02-20', 9800.00),
	(24, 103, '2023-03-10', 9900.00),
	(25, 103, '2023-04-25', 9200.00),
	(26, 103, '2023-05-10', 10500.00),
	(27, 103, '2023-06-05', 11000.00),
	(28, 103, '2023-07-15', 11500.00),
	(29, 103, '2023-08-25', 11000.00),
	(30, 103, '2023-09-20', 9800.00),
	(31, 103, '2023-10-05', 10500.00),
	(32, 103, '2023-11-10', 12000.00),
	(33, 103, '2023-12-30', 14000.00),
	(34, 104, '2023-01-05', 12000.00),
	(35, 104, '2023-02-01', 14000.00),
	(36, 104, '2023-03-12', 13000.00),
	(37, 104, '2023-05-15', 10000.00),
	(38, 104, '2023-07-10', 8000.00),
	(39, 104, '2023-08-25', 11000.00),
	(40, 104, '2023-09-20', 12000.00),
	(41, 104, '2023-11-05', 10500.00);

/*
Write a query to find  customer_id and total_spent for customers who spent more than $10,000 every month in 2023
*/
WITH cte1 AS (
	SELECT
		customer_id,
		DATETRUNC(MONTH, purchase_date) AS "month",
		SUM(amount) AS total_amount_spent_month
	FROM Purchases
	WHERE purchase_date BETWEEN DATEFROMPARTS(2023, 1, 1) AND DATEFROMPARTS(2023, 12, 31)
	GROUP BY
		customer_id,
		DATETRUNC(MONTH, purchase_date)
)
SELECT
	customer_id,
	SUM(total_amount_spent_month) AS total_amount_spent_year
FROM cte1
WHERE total_amount_spent_month > 10000
GROUP BY customer_id
HAVING COUNT(*) = 12;

/*
Write a query to find the customer_id and the missing month for each customer who did not make a purchase in at least one month during 2023.
The missing month should be formatted as 'YYYY-MM'
*/

-- approach #1 using subqueries
WITH cte1 AS (
	SELECT p.customer_id, t1.purchase_month
	FROM (
		SELECT DISTINCT customer_id
		FROM Purchases
	) AS p CROSS JOIN (
		SELECT DATEFROMPARTS(2023, "value", 01) AS purchase_month
		FROM generate_series(1, 12, 1)
	) AS t1
)
SELECT customer_id, FORMAT(cte1.purchase_month, 'yyyy-MM') AS purchase_month
FROM cte1
WHERE NOT EXISTS (
	SELECT customer_id, purchase_date
	FROM Purchases
	WHERE DATETRUNC(MONTH, purchase_date) = cte1.purchase_month AND customer_id = cte1.customer_id
);

-- approach #2 using joins
WITH cte1 AS (
	SELECT p.customer_id, t1.purchase_month
	FROM (
		SELECT DISTINCT customer_id
		FROM Purchases
	) AS p CROSS JOIN (
		SELECT DATEFROMPARTS(2023, "value", 01) AS purchase_month
		FROM generate_series(1, 12, 1)
	) AS t1
)
SELECT
	cte1.customer_id,
	FORMAT(cte1.purchase_month, 'yyyy-MM') AS purchase_month
FROM cte1
LEFT JOIN Purchases AS p
ON cte1.customer_id = p.customer_id AND p.purchase_date BETWEEN cte1.purchase_month AND EOMONTH(cte1.purchase_month)
WHERE p.customer_id IS NULL;