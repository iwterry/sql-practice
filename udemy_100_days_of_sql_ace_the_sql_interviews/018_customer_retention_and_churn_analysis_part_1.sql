USE sql_challenges;

DROP TABLE IF EXISTS transactions;

CREATE TABLE transactions(
	order_id INT,
	cust_id INT,
	order_date DATE,
	amount INT
);

INSERT INTO transactions
VALUES
	(1,1,'2020-01-15',150),
	(2,1,'2020-02-10',150),
	(3,2,'2020-01-16',150),
	(4,2,'2020-02-25',150),
	(5,3,'2020-01-10',150),
	(6,3,'2020-02-20',150),
	(7,4,'2020-01-20',150),
	(8,5,'2020-02-20',150);

SELECT * FROM transactions;

-- approach #1
WITH cte1 AS (
	SELECT DISTINCT
		DATETRUNC(MONTH, order_date) AS order_month,
		cust_id
	FROM transactions AS t
	WHERE EXISTS (
		SELECT 1
		FROM transactions 
		WHERE t.cust_id = cust_id AND
				order_date BETWEEN DATEADD(MONTH, -1, DATETRUNC(MONTH, t.order_date)) AND DATEADD(DAY, -1, DATETRUNC(MONTH, t.order_date)) 
	)
)
SELECT
	t1.order_month,
	COUNT(t2.order_month) AS number_of_customers_retained_compared_to_a_month_ago
FROM (
	SELECT DISTINCT DATETRUNC(MONTH, order_date) AS order_month
	FROM transactions
) AS t1
LEFT JOIN cte1 AS t2
ON t1.order_month = t2.order_month
GROUP BY t1.order_month;

-- approach #2
WITH cte1 AS (
	SELECT DISTINCT
		DATETRUNC(MONTH, order_date) AS order_month,
		cust_id
	FROM transactions
)
SELECT
	t1.order_month,
	COUNT(t2.order_month) AS number_of_customers_retained_compared_to_a_month_ago
FROM cte1 AS t1
LEFT JOIN cte1 AS t2
ON t1.cust_id = t2.cust_id AND t1.order_month = DATEADD(MONTH, 1, t2.order_month)
GROUP BY t1.order_month;

-- approach #3
WITH cte1 AS (
	SELECT
		order_month,
		cust_id,
		LAG(DATEADD(MONTH, 1, order_month), 1, NULL) OVER(PARTITION BY cust_id ORDER BY order_month) AS next_month_of_previous_order_month
	FROM (
		SELECT DISTINCT
			DATETRUNC(MONTH, order_date) AS order_month,
			cust_id
		FROM transactions
	) AS t1
)
SELECT
	order_month,
	COUNT(CASE order_month WHEN next_month_of_previous_order_month THEN 1 END) AS number_of_customers_retained_compared_to_a_month_ago
FROM cte1
GROUP BY order_month;
