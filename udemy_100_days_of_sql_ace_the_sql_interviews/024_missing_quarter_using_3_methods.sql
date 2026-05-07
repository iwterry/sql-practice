USE sql_challenges;

DROP TABLE IF EXISTS stores;

CREATE TABLE stores (
	store VARCHAR(10),
	"quarter" VARCHAR(10),
	amount INT
);

INSERT INTO stores(store, "quarter", amount)
VALUES
	('S1', 'Q1', 200),
	('S1', 'Q2', 300),
	('S1', 'Q4', 400),
	('S2', 'Q1', 500),
	('S2', 'Q3', 600),
	('S2', 'Q4', 700),
	('S3', 'Q1', 800),
	('S3', 'Q2', 750),
	('S3', 'Q3', 900);

SELECT * FROM stores;

-- approach #1
WITH cte1 AS (
	SELECT
		t2.store,
		t1."quarter"
	FROM (
		SELECT DISTINCT "quarter"
		FROM stores
	) AS t1
	CROSS JOIN (
		SELECT DISTINCT store
		FROM stores
	) AS t2

	EXCEPT

	SELECT
		store,
		"quarter"
	FROM stores
)
SELECT
	store,
	"quarter" AS missing_quarter
FROM cte1;


-- approach #2
WITH cte1 AS (
	SELECT
		t2.store,
		t1."quarter"
	FROM (
		SELECT DISTINCT "quarter"
		FROM stores
	) AS t1
	CROSS JOIN (
		SELECT DISTINCT store
		FROM stores
	) AS t2
)
SELECT
	cte1.store,
	cte1."quarter" AS missing_quarter
FROM cte1
LEFT JOIN stores
ON cte1.store = stores.store AND cte1."quarter" = stores."quarter"
WHERE stores."quarter" IS NULL;


-- approach #3
WITH cte1 AS (
	SELECT
		t2.store,
		t1."quarter"
	FROM (
		SELECT DISTINCT "quarter"
		FROM stores
	) AS t1
	CROSS JOIN (
		SELECT DISTINCT store
		FROM stores
	) AS t2
)
SELECT
	store,
	"quarter" AS missing_quarter
FROM cte1
WHERE NOT EXISTS (SELECT 1 FROM stores WHERE store = cte1.store AND "quarter" = cte1."quarter");


-- approach #4
SELECT
	store,
	CASE 
		WHEN q1 IS NULL THEN 'Q1'
		WHEN q2 IS NULL THEN 'Q2'
		WHEN q3 IS NULL THEN 'Q3'
		WHEN q4 IS NULL THEN 'Q4'
	END	AS missing_quarter
FROM (
	SELECT
		store,
		MIN(CASE "quarter" WHEN 'Q1' THEN "quarter" END) AS q1, -- min or max can work here
		MIN(CASE "quarter" WHEN 'Q2' THEN "quarter" END) AS q2, -- min or max can work here
		MIN(CASE "quarter" WHEN 'Q3' THEN "quarter" END) AS q3, -- min or max can work here
		MIN(CASE "quarter" WHEN 'Q4' THEN "quarter" END) AS q4 -- min or max can work here
	FROM stores
	GROUP BY store
) AS t1;


-- approach #5
WITH cte1 AS (
	SELECT
		store,
		sum_of_all_four_quarter_nums - sum_of_available_three_quarter_nums AS missing_quarter_num
	FROM (
		SELECT
			store,
			SUM(quarter_num) AS sum_of_available_three_quarter_nums,
			10 AS sum_of_all_four_quarter_nums
		FROM (
			SELECT
				store,
				CASE WHEN "quarter" IN ('Q1', 'Q2', 'Q3', 'Q4') THEN CAST(RIGHT("quarter", 1) AS INT) END AS quarter_num
			FROM stores
		) AS t1
		GROUP BY store
	) AS t2
)
SELECT
	store,
	'Q' || missing_quarter_num AS missing_quarter
FROM cte1;


-- approach #6
WITH cte1 AS (
	SELECT  DISTINCT
		store,
		'Q1' AS "quarter",
		2 AS next_quarter_num
	FROM stores
	UNION ALL
	SELECT
		store,
		'Q' || CAST(next_quarter_num AS CHAR(1)) AS "quarter",
		next_quarter_num + 1 AS next_quarter_num
	FROM cte1
	WHERE next_quarter_num <= 4
)
SELECT 
	cte1.store,
	cte1."quarter" AS missing_quarter
FROM cte1
LEFT JOIN stores
ON cte1.store = stores.store AND cte1."quarter" = stores."quarter"
WHERE stores."quarter" IS NULL;
