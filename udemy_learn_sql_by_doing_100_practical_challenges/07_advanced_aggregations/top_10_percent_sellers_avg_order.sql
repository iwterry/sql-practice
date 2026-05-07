USE sql_challenges;


DROP TABLE IF EXISTS seller_orders;

CREATE TABLE seller_orders (
  seller_id INT,
  total_sales_amount FLOAT
);

INSERT INTO seller_orders (seller_id, total_sales_amount) VALUES
(101, 1000),
(102, 2000),
(103, 3000),
(104, 1500),
(105, 9000),   
(106, 800),
(107, 8500), 
(108, 7500),
(109, 2500),
(110, 6000),
(111, 5900),
(112, 5800),
(113, 5700),
(114, 5600),
(115, 5500),
(116, 5400),
(117, 5300),
(118, 5200),
(119, 5100),
(120, 5000),
(121, 4950),
(122, 4900),
(123, 4800),
(124, 4700),
(125, 4600),
(126, 4500),
(127, 4400),
(128, 4300),
(129, 4200),
(130, 4100);

SELECT * FROM seller_orders;

-- approach #1
SELECT FORMAT(AVG(total_sales_amount), 'F2') AS avg_top_10_percent_order
FROM (
	SELECT TOP(10) PERCENT 
		total_sales_amount
	FROM seller_orders
	ORDER BY total_sales_amount DESC
) AS t1;

-- approach #2
SELECT
	FORMAT(AVG(total_sales_amount), 'F2')  AS avg_top_10_percent_order
FROM (
	SELECT
		total_sales_amount,
		NTILE(10) OVER(ORDER BY total_sales_amount DESC) AS total_sales_amount_group
	FROM seller_orders
) AS t1
WHERE total_sales_amount_group = 1;

