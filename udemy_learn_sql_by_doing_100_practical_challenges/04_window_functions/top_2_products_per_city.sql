USE sql_challenges;


DROP TABLE IF EXISTS cafe_sales;
DROP TABLE IF EXISTS cafe_products;

CREATE TABLE cafe_sales (
  sale_id INT,
  city VARCHAR(50),
  product_id INT,
  units_sold INT
);

CREATE TABLE cafe_products (
  product_id INT,
  product_name VARCHAR(100)
);

INSERT INTO cafe_sales (sale_id, city, product_id, units_sold) VALUES
(1, 'Mumbai', 101, 10),
(2, 'Mumbai', 102, 5),
(3, 'Mumbai', 101, 15),
(4, 'Mumbai', 103, 20),
(5, 'Delhi', 102, 25),
(6, 'Delhi', 103, 30),
(7, 'Delhi', 101, 10);

INSERT INTO cafe_products (product_id, product_name) VALUES
(101, 'Cold Brew'),
(102, 'Muffin'),
(103, 'Espresso');

SELECT * FROM cafe_products;
SELECT * FROM cafe_sales;

-- first approach
WITH cte1 AS (
	SELECT
		cs.city,
		cs.product_id,
		cp.product_name,
		SUM(cs.units_sold) OVER(PARTITION BY cs.city, cs.product_id ) AS total_units_sold,
		ROW_NUMBER() OVER(PARTITION BY cs.city, cs.product_id ORDER BY cs.product_id) AS row_num -- will be used to help remove dupicates (instead of relying on the DISTINCT keyword)
	FROM cafe_sales AS cs
	INNER JOIN cafe_products AS cp
	ON cs.product_id = cp.product_id
),
	cte2 AS (
	SELECT
		city,
		product_id,
		product_name,
		total_units_sold,
		DENSE_RANK() OVER(PARTITION BY city ORDER BY total_units_sold DESC) AS "rank"
	FROM cte1
	WHERE row_num = 1 -- remove duplicates
)
SELECT
	city,
	product_id,
	product_name,
	total_units_sold
FROM cte2
WHERE "rank" <= 2;

-- 2nd approach
SELECT
	city,
	product_id,
	product_name,
	total_units_sold
FROM (
	SELECT
		cs.city,
		cs.product_id,
		cp.product_name,
		SUM(cs.units_sold) AS total_units_sold,
		DENSE_RANK() OVER(PARTITION BY city ORDER BY SUM(cs.units_sold) DESC) AS "rank"
	FROM cafe_sales AS cs
	INNER JOIN cafe_products AS cp
	ON cs.product_id = cp.product_id
	GROUP BY cs.city, cs.product_id, product_name
) AS t1
WHERE "rank" <= 2;