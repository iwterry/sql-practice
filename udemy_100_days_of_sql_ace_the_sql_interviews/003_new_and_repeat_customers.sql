USE sql_challenges;

DROP TABLE IF EXISTS customer_orders;

CREATE TABLE customer_orders(
	order_id INT,
	customer_id INT,
	order_date DATE,
	order_amount INT
);

INSERT INTO customer_orders(order_id, customer_id, order_date, order_amount)
VALUES
	(1, 100, '2022-01-01', 2000),
	(2, 200, '2022-01-01', 2500),
	(3, 300, '2022-01-01', 2100),
	(4, 100, '2022-01-02', 2000),
	(5, 400, '2022-01-02', 2200),
	(6, 500, '2022-01-02', 2700),
	(7, 100, '2022-01-03', 3000),
	(8, 400, '2022-01-03', 1000),
	(9, 600, '2022-01-03', 3000);

SELECT * FROM customer_orders;

-- approach #1
SELECT
	order_date,
	COUNT(CASE visit_number WHEN 1 THEN 1 END) AS new_customer_count,
	COUNT(CASE WHEN visit_number > 1 THEN 1 END) AS repeat_customer_count
FROM (
	SELECT
		order_date,
		customer_id,
		ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY order_date) AS visit_number
	FROM customer_orders
) AS t1
GROUP BY order_date;



-- approach #2
SELECT
	co.order_date,
	COUNT(CASE co.order_date WHEN t1.first_order_date THEN 1 END) AS new_customer_count,
	COUNT(CASE WHEN co.order_date > t1.first_order_date THEN 1 END) AS repeat_customer_count
FROM  customer_orders AS co
INNER JOIN (
	SELECT
		customer_id,
		MIN(order_date) AS first_order_date
	FROM customer_orders
	GROUP BY customer_id
) AS t1
ON co.customer_id = t1.customer_id
GROUP BY co.order_date