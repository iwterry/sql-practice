USE sql_challenges;


DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS products;

CREATE TABLE users (
  user_id INT,
  user_name VARCHAR(100)
);

CREATE TABLE orders (
  order_id INT,
  user_id INT,
  product_id INT,
  order_date DATE
);

CREATE TABLE products (
  product_id INT,
  product_name VARCHAR(100),
  is_discounted VARCHAR(20)
);


INSERT INTO users VALUES
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie'),
(4, 'David');

INSERT INTO products VALUES
(201, 'Phone', 'true'),
(202, 'Laptop', 'true'),
(203, 'Watch', 'false'),
(204, 'Earbuds', 'true');

INSERT INTO orders VALUES
(101, 1, 201, '2023-01-10'),
(102, 1, 202, '2023-01-15'),
(103, 2, 201, '2023-01-20'),
(104, 3, 203, '2023-01-22'),
(105, 3, 204, '2023-01-25');

SELECT * FROM users;
SELECT * FROM products;
SELECT * FROM orders;

-- approach #1
WITH cte1 AS (
	SELECT
		o.user_id,
		CASE p.is_discounted WHEN 'true' THEN 'true' ELSE 'false' END AS is_discounted -- force all values to be 'true' or 'false' (and not NULL or some other value)
	FROM orders AS o
	INNER JOIN products AS p
	ON o.product_id = p.product_id
)
SELECT
	user_id,
	user_name
FROM users AS u2
WHERE EXISTS ( -- user made a purchase
	SELECT 1
	FROM cte1 
	WHERE user_id = u2.user_id
) AND NOT EXISTS ( -- there is a need to make sure the user has no orders where is_discounted is 'false'
	SELECT 1
	FROM cte1 
	WHERE is_discounted = 'false' AND user_id = u2.user_id
);


-- approach #2
WITH cte1 AS ( -- getting users that made orders
	SELECT
		u.user_id,
		u.user_name,
		p.is_discounted
	FROM orders AS o
	INNER JOIN users AS u
	ON o.user_id = u.user_id
	INNER JOIN products AS p
	ON o.product_id = p.product_id
),
	cte2 AS (
	SELECT
		user_id,
		user_name,
		COUNT(*) AS total_num_orders,
		COUNT(CASE is_discounted WHEN 'true' THEN 1 END) AS num_products_ordered_discounted
	FROM cte1
	GROUP BY user_id, user_name
)
SELECT
	user_id,
	user_name
FROM cte2
WHERE total_num_orders = num_products_ordered_discounted; -- all orders were discounted
