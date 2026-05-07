USE sql_challenges;


DROP TABLE IF EXISTS book_orders;

CREATE TABLE book_orders (
  order_id INT,
  user_id INT,
  order_date DATE
);

INSERT INTO book_orders (order_id, user_id, order_date) VALUES
(201, 1, '2023-01-01'),
(202, 2, '2023-01-05'),
(203, 1, '2023-01-12'),
(204, 3, '2023-01-15'),
(205, 2, '2023-01-18'),
(206, 1, '2023-02-01'),
(207, 4, '2023-02-10');

SELECT * FROM book_orders;

-- approach #1
WITH cte1 AS (
	SELECT
		order_id,
		user_id,
		order_date,
		ROW_NUMBER() OVER(PARTITION BY user_id ORDER BY order_date) AS rank_by_date,
		LAG(order_date, 1, NULL) OVER(PARTITION BY user_id ORDER BY order_date) AS previous_order_date
	FROM book_orders
),
	cte2 AS (
	SELECT
		user_id,
		DATEDIFF(DAY, previous_order_date, order_date) AS days_between_orders
	FROM cte1
	WHERE rank_by_date = 2
)
SELECT
	user_id,
	days_between_orders AS days_between_1st_and_2nd
FROM cte2;

-- 2nd approach
WITH cte1 AS (
	SELECT
		order_id,
		user_id,
		order_date,
		ROW_NUMBER() OVER(PARTITION BY user_id ORDER BY order_date) AS rank_by_date
	FROM book_orders
),
	cte2 AS (
	SELECT
		order_id,
		user_id,
		order_date,
		rank_by_date
	FROM cte1
	WHERE rank_by_date <= 2 -- getting at most the first two orders per user
),
	cte3 AS (
	SELECT
		user_id,
		MIN(CASE WHEN rank_by_date = 1 THEN order_date END) AS first_order, -- either min or max works here
		MIN(CASE WHEN rank_by_date = 2 THEN order_date END) AS second_order -- either min or max works here
		-- using the case statement and rank_by_date to help deal with possibility of making multiple orders per day by a user
		-- if a user can only make at most one order per day, then MIN(order_date) can be first_order and MAX(order_date) can be second_order
	FROM cte2
	GROUP BY user_id
	HAVING COUNT(*) > 1 -- remove users that only ordered once
)
SELECT
	user_id,
	DATEDIFF(DAY, first_order, second_order) days_between_1st_and_2nd
FROM cte3;