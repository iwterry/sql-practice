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

-- NOTE: The last month of transaction data has no churn because there is no next month after the last, so I use NULL instead for my output

-- approach #1
WITH cte1 AS (
	SELECT DISTINCT
		DATETRUNC(MONTH, order_date) AS order_month,
		cust_id
	FROM transactions AS t
	WHERE NOT EXISTS (
		SELECT 1
		FROM transactions 
		WHERE t.cust_id = cust_id AND
				-- customer made a purchase in the month of t.order_date, but did not make a purchase the following month after t.order_date
				order_date BETWEEN DATEADD(MONTH, 1, DATETRUNC(MONTH, t.order_date)) AND EOMONTH(DATEADD(MONTH, 1, t.order_date)) 
	) AND t.order_date < ( -- churn cannot occur in the last month of data since there is no following month that the customer could make a transaction after the last month of data
		SELECT MAX(DATETRUNC(MONTH, order_date))
		FROM transactions
	)
)
SELECT
	t1.order_month,
	t2.number_of_customers_making_a_purchase_in_order_month_but_not_following_month
FROM (
	SELECT DISTINCT DATETRUNC(MONTH, order_date) AS order_month
	FROM transactions
) AS t1
LEFT JOIN (
	SELECT
		order_month,
		COUNT(order_month) AS number_of_customers_making_a_purchase_in_order_month_but_not_following_month
	FROM cte1
	GROUP BY order_month
) AS t2
ON t1.order_month = t2.order_month;


-- approach #2
WITH cte1 AS (
	SELECT DISTINCT
		DATETRUNC(MONTH, order_date) AS order_month,
		cust_id
	FROM transactions
)
SELECT
	c1.order_month,
	t3.number_of_customers_making_a_purchase_in_order_month_but_not_following_month
FROM (SELECT DISTINCT order_month FROM cte1) AS c1
LEFT JOIN (
	SELECT
		t1.order_month,
		COUNT(CASE WHEN t2.order_month IS NULL THEN 1 END) AS number_of_customers_making_a_purchase_in_order_month_but_not_following_month
	FROM cte1 AS t1
	LEFT JOIN cte1 AS t2
	ON t1.cust_id = t2.cust_id AND t1.order_month = DATEADD(MONTH, -1, t2.order_month)
	WHERE t1.order_month < (SELECT MAX(DATETRUNC(MONTH, order_date)) FROM transactions)
	GROUP BY t1.order_month
) AS t3
ON c1.order_month = t3.order_month;