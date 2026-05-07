USE sql_challenges;

DROP TABLE IF EXISTS tbl_orders;
DROP TABLE IF EXISTS tbl_orders_copy;


CREATE TABLE tbl_orders (
	order_id INT,
	order_date DATE
);

INSERT INTO tbl_orders(order_id, order_date)
VALUES
	(1, '2022-10-21'),
	(2, '2022-10-22'),
	(3, '2022-10-25'),
	(4, '2022-10-25');

SELECT *
INTO tbl_orders_copy
FROM  tbl_orders;

INSERT INTO tbl_orders
VALUES
	(5, '2022-10-26'),
	(6, '2022-10-26');

DELETE FROM tbl_orders
WHERE order_id = 1;

SELECT * FROM tbl_orders;
SELECT * FROM tbl_orders_copy;

-- approach #1
SELECT
	COALESCE(t1.order_id, t2.order_id) AS order_id,
	CASE
		WHEN t1.order_id IS NULL THEN 'D'
		WHEN t2.order_id IS NULL THEN 'I'
	END AS flag
FROM tbl_orders AS t1
FULL JOIN tbl_orders_copy AS t2
ON t1.order_id = t2.order_id
WHERE t1.order_id IS NULL OR t2.order_id IS NULL;


-- approach #2
WITH cte1 AS (
	SELECT
		order_id, 
		'I' AS flag
	FROM tbl_orders AS t1
	WHERE NOT EXISTS (
		SELECT 1
		FROM tbl_orders_copy
		WHERE order_id = t1.order_id
	)
),
cte2 AS (
	SELECT
		order_id, 
		'D' AS flag
	FROM tbl_orders_copy AS t1
	WHERE NOT EXISTS (
		SELECT 1
		FROM tbl_orders
		WHERE order_id = t1.order_id
	)
)
SELECT
	COALESCE(cte1.order_id, cte2.order_id) AS order_id,
	COALESCE(cte1.flag, cte2.flag) AS flag
FROM cte1
FULL JOIN cte2
ON cte1.order_id = cte2.order_id;