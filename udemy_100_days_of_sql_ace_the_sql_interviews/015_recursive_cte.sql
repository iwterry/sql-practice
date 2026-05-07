USE sql_challenges;

DROP TABLE IF EXISTS sales;

CREATE TABLE sales (
	product_id INT,
	period_start DATE,
	period_end DATE,
	average_daily_sales INT
);

INSERT INTO sales(product_id, period_start, period_end, average_daily_sales)
VALUES
	(1,'2019-01-25','2019-02-28',100),
	(2,'2018-12-01','2020-01-01',10),
	(3,'2019-12-01','2020-01-31',1);

SELECT * FROM sales;

-- approach #1
WITH cte1 AS (
	SELECT
		product_id,
		period_start AS sales_date,
		average_daily_sales AS sales_amount
	FROM sales
	
	UNION ALL

	SELECT
		cte1.product_id,
		DATEADD(DAY, 1, cte1.sales_date) AS sales_date,
		sales.average_daily_sales AS sales_amount
	FROM sales
	INNER JOIN cte1
	ON sales.product_id = cte1.product_id AND cte1.sales_date <  sales.period_end
)
SELECT
	product_id,
	DATEPART(YEAR, sales_date) AS report_year,
	SUM(sales_amount) AS total_amount
FROM cte1
GROUP BY product_id, DATEPART(YEAR, sales_date)
ORDER BY product_id, report_year
OPTION(MAXRECURSION 500);


-- approach #2
WITH cte1 AS (
	SELECT
		product_id,
		DATEPART(YEAR, period_start) AS sales_year,
		average_daily_sales,
		GREATEST(DATEFROMPARTS(DATEPART(YEAR, period_start), 1, 1), period_start) AS sales_year_start_date,
		LEAST(DATEFROMPARTS(DATEPART(YEAR, period_start), 12, 31), period_end) AS sales_year_end_date
	FROM sales
	
	UNION ALL

	SELECT
		sales.product_id,
		cte1.sales_year + 1 AS sales_year,
		sales.average_daily_sales,
		DATEFROMPARTS(cte1.sales_year + 1, 1, 1) AS sales_year_start_date,
		LEAST(DATEFROMPARTS(cte1.sales_year + 1, 12, 31), sales.period_end) AS sales_year_end_date
	FROM sales
	INNER JOIN cte1
	ON sales.product_id = cte1.product_id AND cte1.sales_year_end_date <  sales.period_end
)
SELECT
	product_id,
	sales_year AS report_year,
	(DATEDIFF(DAY, sales_year_start_date, sales_year_end_date) + 1) * average_daily_sales AS total_amount 
FROM cte1
ORDER BY product_id, report_year;


-- approach # 3
WITH cte1 AS (-- generate the relevant sales dates once
	SELECT
		MIN(period_start) AS current_sales_date,
		MAX(period_end) AS end_sales_date
	FROM sales

	UNION ALL

	SELECT
		DATEADD(DAY, 1, current_sales_date) AS current_sales_date,
		end_sales_date
	FROM cte1
	WHERE current_sales_date < end_sales_date
),
	cte2 AS ( -- combine the appropriate relevant dates with the sales data
	SELECT
		sales.product_id,
		cte1.current_sales_date AS sales_date,
		average_daily_sales AS sales_amount
	FROM cte1
	INNER JOIN sales
	ON cte1.current_sales_date BETWEEN sales.period_start AND sales.period_end
)
SELECT
	product_id,
	DATEPART(YEAR, sales_date) AS report_year,
	SUM(sales_amount) AS total_amount
FROM cte2
GROUP BY product_id, DATEPART(YEAR, sales_date)
ORDER BY product_id, report_year
OPTION(MAXRECURSION 500);
