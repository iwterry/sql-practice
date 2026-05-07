USE sql_challenges;


DROP TABLE IF EXISTS cart_items;
DROP TABLE IF EXISTS orders;

CREATE TABLE cart_items (
  user_id INT,
  item_id INT,
  product_id INT,
  added_ts DATE
);

CREATE TABLE orders (
  order_id INT,
  user_id INT,
  order_ts DATE
);

INSERT INTO cart_items VALUES
(1, 101, 501, '2024-01-10'),
(1, 102, 502, '2024-01-10'),
(1, 103, 503, '2024-01-10'),
(2, 104, 504, '2024-01-11'),
(3, 105, 505, '2024-01-12'),
(3, 106, 506, '2024-01-12'),
(3, 107, 507, '2024-01-12'),
(4, 108, 508, '2024-01-13');

INSERT INTO orders VALUES
(9001, 1, '2024-01-15'),
(9002, 4, '2024-01-16');

SELECT * FROM orders;
SELECT * FROM cart_items;

WITH cte1 AS ( -- get all users with dates for when more than 2 items added to the cart on a given date
	SELECT
		user_id,
		added_ts
	FROM cart_items AS ci
	GROUP BY user_id, added_ts
	HAVING COUNT(*) > 2
),
	cte2 AS ( -- get the last order date for a user
	SELECT
		user_id,
		MAX(order_ts) AS last_order_date -- because a user could make multiple orders, so I want the last order date for a user
	FROM orders
	GROUP BY user_id
)
SELECT 
	user_id,
	MAX(added_ts) AS cart_date  -- because a user could add more than 2 items to a cart on different days while abandoning the cart, so I just take the latest date
FROM (
	SELECT
		cte1.user_id,
		cte1.added_ts
	FROM cte1 LEFT JOIN cte2 ON cte1.user_id = cte2.user_id
	WHERE last_order_date > last_order_date -- no order purchased since adding to cart
			OR cte2.user_id IS NULL  -- no order ever occurred
) AS t1
GROUP BY user_id;