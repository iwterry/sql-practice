USE sql_challenges;

DROP TABLE IF EXISTS purchase_history;

CREATE TABLE purchase_history (
	"user_id" INT,
	product_id INT,
	purchase_date DATE
);

INSERT INTO purchase_history("user_id", product_id, purchase_date)
VALUES 
	(1, 1, TRY_PARSE('23-01-2012' AS DATE USING 'en-GB')),
	(1, 2, TRY_PARSE('23-01-2012' AS DATE USING 'en-GB')),
	(1, 3, TRY_PARSE('25-01-2012' AS DATE USING 'en-GB')),
	(2, 1, TRY_PARSE('23-01-2012' AS DATE USING 'en-GB')),
	(2, 2, TRY_PARSE('23-01-2012' AS DATE USING 'en-GB')),
	(2, 2, TRY_PARSE('25-01-2012' AS DATE USING 'en-GB')),
	(2, 4, TRY_PARSE('25-01-2012' AS DATE USING 'en-GB')),
	(3, 4, TRY_PARSE('23-01-2012' AS DATE USING 'en-GB')),
	(3, 1, TRY_PARSE('23-01-2012' AS DATE USING 'en-GB')),
	(4, 1, TRY_PARSE('23-01-2012' AS DATE USING 'en-GB')),
	(4, 2, TRY_PARSE('25-01-2012' AS DATE USING 'en-GB'));

SELECT * FROM purchase_history;

-- approach #1
WITH cte1 AS ( -- users purchasing the same product on multiple days
	SELECT "user_id"
	FROM (
		SELECT
			"user_id",
			product_id,
			ROW_NUMBER() OVER(PARTITION BY "user_id" ORDER BY product_id ASC) AS row_num
		FROM purchase_history
		GROUP BY "user_id", product_id
		HAVING COUNT(DISTINCT purchase_date) > 1
	) AS t1
	WHERE row_num = 1
),
cte2 AS ( -- users that made a purchase on multiple days
	SELECT "user_id"
	FROM purchase_history
	GROUP BY "user_id"
	HAVING COUNT(DISTINCT purchase_date) > 1
)
SELECT cte2."user_id"
FROM cte2
LEFT JOIN cte1
ON cte1."user_id" = cte2."user_id"
WHERE cte1."user_id" IS NULL;

-- approach #2
WITH cte1 AS ( -- users purchasing the same product on multiple days
	SELECT "user_id"
	FROM (
		SELECT
			"user_id",
			product_id,
			ROW_NUMBER() OVER(PARTITION BY "user_id" ORDER BY product_id ASC) AS row_num
		FROM purchase_history
		GROUP BY "user_id", product_id
		HAVING COUNT(DISTINCT purchase_date) > 1
	) AS t1
	WHERE row_num = 1
),
cte2 AS ( -- users that made a purchase on multiple days
	SELECT "user_id"
	FROM purchase_history
	GROUP BY "user_id"
	HAVING COUNT(DISTINCT purchase_date) > 1
)
SELECT "user_id"
FROM cte2

EXCEPT

SELECT "user_id"
FROM cte1;

-- approach #3
SELECT "user_id"
FROM (
	SELECT DISTINCT -- makes sure that not counting the same purchase of a product on same date by a user multiple times
		"user_id",
		product_id,
		purchase_date
	FROM purchase_history
) AS t1
GROUP BY "user_id"
HAVING COUNT(DISTINCT purchase_date) > 1 -- user makes purchases on more than one date
	AND COUNT(product_id) = COUNT(DISTINCT product_id)  -- no purchase is repeated (which means each puchase made by a user was for a different product for that particular user)
