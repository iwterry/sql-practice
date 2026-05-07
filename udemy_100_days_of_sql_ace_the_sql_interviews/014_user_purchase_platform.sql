USE sql_challenges;

DROP TABLE IF EXISTS spending;

CREATE TABLE spending(
	"user_id" INT,
	spend_date DATE,
	"platform" VARCHAR(10),
	amount INT
);

INSERT INTO spending("user_id", spend_date, "platform", amount)
VALUES
	(1,'2019-07-01','mobile',100),
	(1,'2019-07-01','desktop',100),
	(2,'2019-07-01','mobile',100),
	(2,'2019-07-02','mobile',100),
	(3,'2019-07-01','desktop',100),
	(3,'2019-07-02','desktop',100);

SELECT * FROM spending;

WITH cte1 AS (
	SELECT 
		"user_id",
		spend_date,
		CASE "platform"
			WHEN 'desktop,mobile' THEN 'both'
			ELSE "platform"
		END AS "platform",
		amount
	FROM (
		SELECT
			"user_id",
			spend_date,
			STRING_AGG("platform", ',') WITHIN GROUP (ORDER BY "platform") AS "platform",
			SUM(amount) AS amount
		FROM spending
		GROUP BY "user_id", spend_date
	) AS t1
),
	cte2 AS (
	SELECT t1.spend_date, t2."platform"
	FROM (SELECT DISTINCT spend_date FROM spending) AS t1
	CROSS JOIN (VALUES ('both'), ('desktop'), ('mobile')) AS t2("platform")
)
SELECT
	cte2.spend_date,
	cte2."platform",
	COALESCE(SUM(cte1.amount), 0) AS total_amount,
	COUNT(cte1."user_id") AS total_users -- assuming a user does not spend on the same platform multiple times on the same day; otherwise, use COUNT(DISTINCT cte1."user_id")
FROM cte2 LEFT JOIN cte1 ON cte2."platform" = cte1."platform" AND cte2.spend_date = cte1.spend_date
GROUP BY cte2.spend_date, cte2."platform";
