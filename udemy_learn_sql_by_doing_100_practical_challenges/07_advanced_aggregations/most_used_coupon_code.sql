USE sql_challenges;


DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
  order_id    INT,
  user_id     INT,
  coupon_code VARCHAR(100)
);

INSERT INTO orders (order_id, user_id, coupon_code) VALUES
(1, 101, 'SAVE10'),
(2, 102, NULL),
(3, 103, 'SAVE20'),
(4, 104, 'SAVE10'),
(5, 105, NULL),
(6, 106, 'SAVE20'),
(7, 107, 'SAVE10'),
(8, 108, 'DIWALI'),
(9, 109, 'SAVE20'),
(10, 110, 'DIWALI'),
(11, 111, 'SAVE10'),
(12, 112, NULL);

SELECT * FROM orders;

-- approach #1
WITH cte1 AS (
	SELECT
		coupon_code,
		COUNT(*) AS total_count
	FROM orders
	WHERE coupon_code IS NOT NULL
	GROUP BY coupon_code
)
SELECT coupon_code
FROM cte1
WHERE total_count = (SELECT MAX(total_count) FROM cte1);

-- approach #2
WITH cte1 AS (
	SELECT
		coupon_code,
		COUNT(*) AS total_count
	FROM orders
	WHERE coupon_code IS NOT NULL
	GROUP BY coupon_code
)
SELECT coupon_code
FROM cte1 AS t1
INNER JOIN  (
	SELECT MAX(total_count) AS max_total_count FROM cte1
) AS t2
ON t1.total_count = t2.max_total_count;

-- approach #3
WITH cte1 AS (
	SELECT
		coupon_code,
		COUNT(*) AS total_count,
		DENSE_RANK() OVER(ORDER BY COUNT(*) DESC) AS rank_by_use_count
	FROM orders
	WHERE coupon_code IS NOT NULL
	GROUP BY coupon_code
)
SELECT
	coupon_code
FROM cte1
WHERE rank_by_use_count = 1;