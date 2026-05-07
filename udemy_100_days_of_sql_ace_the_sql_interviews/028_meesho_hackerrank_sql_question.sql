USE sql_challenges;

DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customer_budget;

CREATE TABLE products (
	product_id VARCHAR(20) ,
	cost INT
);

CREATE TABLE customer_budget (
	customer_id INT,
	budget INT
);


INSERT INTO products(product_id, cost)
VALUES
	('P1', 200),
	('P2', 300),
	('P3', 500),
	('P4', 800);

INSERT INTO customer_budget(customer_id, budget)
VALUES
	(100, 400),
	(200, 800),
	(300, 1500);

SELECT * FROM products;
SELECT * FROM customer_budget;

-- approach #1
WITH cte1 AS (
	SELECT
		product_id,
		cost,
		SUM(cost) OVER(ORDER BY cost ASC ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total_cost
	FROM products
)
SELECT 
	cb.customer_id,
	MAX(cb.budget) AS budget, -- there is only one budget per customer, so MIN, MAX, SUM, and AVG will work
	COUNT(*) AS number_of_products,
	STRING_AGG(c1.product_id, ',') WITHIN GROUP(ORDER BY c1.cost ASC) AS list_of_products
FROM customer_budget AS cb
LEFT JOIN cte1 AS c1
ON cb.budget >= c1.running_total_cost
GROUP BY customer_id;


-- approach #2
SELECT
	customer_id,
	MAX(budget) AS budget, -- there is only one budget per customer, so MIN, MAX, SUM, and AVG will work
	COUNT(CASE WHEN budget >= running_total_cost_for_each_customer THEN 1 END) AS number_of_products,
	STRING_AGG(CASE WHEN budget >= running_total_cost_for_each_customer THEN product_id END, ',') WITHIN GROUP(ORDER BY cost ASC) AS list_of_products
FROM (
	SELECT
		p.product_id,
		p.cost,
		cb.customer_id,
		cb.budget,
		SUM(p.cost) OVER(PARTITION BY cb.customer_id ORDER BY p.cost ASC ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total_cost_for_each_customer
	FROM products AS p
	CROSS JOIN customer_budget AS cb
) AS t1
GROUP BY customer_id;