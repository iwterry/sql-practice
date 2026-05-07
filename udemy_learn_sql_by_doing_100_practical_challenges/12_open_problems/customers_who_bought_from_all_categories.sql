USE sql_challenges;


DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;

CREATE TABLE products (
  product_id INT,
  category VARCHAR(100)
);

CREATE TABLE orders (
  order_id INT,
  customer_id INT,
  product_id INT
);

INSERT INTO products VALUES
(11, 'Electronics'),
(12, 'Fashion'),
(13, 'Books');

INSERT INTO orders VALUES
(1, 101, 11),
(2, 101, 12),
(3, 102, 13),
(4, 103, 11),
(5, 103, 13),
(6, 101, 13);

SELECT * FROM orders;
SELECT * FROM products;

-- approach #1
SELECT o.customer_id
FROM orders AS o
LEFT JOIN products AS p
ON o.product_id = p.product_id
GROUP BY o.customer_id
HAVING COUNT(DISTINCT p.category) = (
	SELECT COUNT(DISTINCT category) AS total_num_different_categories
	FROM products
);


-- approach #2
WITH cte1 AS (
	SELECT 
		o.customer_id,
		COUNT(DISTINCT p.category) AS num_distinct_categories_ordered
	FROM orders AS o
	LEFT JOIN products AS p
	ON o.product_id = p.product_id
	GROUP BY o.customer_id
)
SELECT
	t1.customer_id
FROM cte1 AS t1
INNER JOIN (
	SELECT COUNT(DISTINCT category) AS total_num_available_different_categories
	FROM products
) AS t2
ON t1.num_distinct_categories_ordered = t2.total_num_available_different_categories;



-- approach #3
WITH cte1 AS (
	SELECT 
		o.customer_id,
		COUNT(DISTINCT p.category) AS num_distinct_categories_ordered
	FROM orders AS o
	LEFT JOIN products AS p
	ON o.product_id = p.product_id
	GROUP BY o.customer_id
)
SELECT
	t1.customer_id
FROM cte1 AS t1
CROSS JOIN (
	SELECT COUNT(DISTINCT category) AS total_num_available_different_categories
	FROM products
) AS t2
WHERE t1.num_distinct_categories_ordered = t2.total_num_available_different_categories;