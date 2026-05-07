USE sql_challenges;


DROP TABLE IF EXISTS grocery_sales;

CREATE TABLE grocery_sales (
  product_id INT,
  section VARCHAR(50),
  units_sold INT
);

INSERT INTO grocery_sales (product_id, section, units_sold) VALUES
(101, 'Snacks', 500),
(102, 'Snacks', 300),
(103, 'Snacks', 300),
(104, 'Snacks', 100),
(201, 'Bakery', 700),
(202, 'Bakery', 500),
(203, 'Bakery', 400),
(204, 'Bakery', 400),
(205, 'Bakery', 200);

SELECT * FROM grocery_sales;

SELECT *
FROM (
	SELECT
		product_id,
		section,
		units_sold,
		RANK() OVER(PARTITION BY section ORDER BY units_sold DESC) AS "rank"
	FROM grocery_sales
) AS t1
WHERE "rank" <= 3;