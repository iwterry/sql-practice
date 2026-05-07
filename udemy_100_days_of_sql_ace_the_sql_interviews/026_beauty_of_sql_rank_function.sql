USE sql_challenges;

DROP TABLE IF EXISTS covid;

CREATE TABLE covid (
	city VARCHAR(50),
	"days" DATE,
	cases INT
);


INSERT INTO covid(city, "days", cases)
VALUES
	('DELHI', '2022-01-01', 100),
	('DELHI', '2022-01-02', 200),
	('DELHI', '2022-01-03', 300),

	('MUMBAI', '2022-01-01', 100),
	('MUMBAI', '2022-01-02', 100),
	('MUMBAI', '2022-01-03', 300),

	('CHENNAI', '2022-01-01', 100),
	('CHENNAI', '2022-01-02', 200),
	('CHENNAI', '2022-01-03', 150),

	('BANGALORE', '2022-01-01', 100),
	('BANGALORE', '2022-01-02', 300),
	('BANGALORE', '2022-01-03', 200),
	('BANGALORE', '2022-01-04', 400);

SELECT * FROM covid;

-- approach #1
SELECT city
FROM (
	SELECT 
		city,
		COUNT(CASE WHEN (cases IS NOT NULL AND cases_1_lag IS NULL) OR cases > cases_1_lag THEN 1 END) AS number_of_cases_strictly_increasing,
		COUNT(*) AS number_of_cases
	FROM (
		SELECT
			*,
			LAG(cases, 1, NULL) OVER(PARTITION BY city ORDER BY "days") AS cases_1_lag
		FROM covid
	) AS t1
	GROUP BY city
) AS t2
WHERE number_of_cases = number_of_cases_strictly_increasing;


-- approach #2
SELECT city
FROM (
	SELECT
		city,
		COUNT(CASE WHEN rank_by_cases = rank_by_days THEN 1 END) AS num_times_ranks_match,
		COUNT(*) AS num_cases
	FROM (
		SELECT
			city,
			RANK() OVER(PARTITION BY city ORDER BY "days") AS rank_by_days,
			RANK() OVER(PARTITION BY city ORDER BY cases) AS rank_by_cases
		FROM covid
	) AS t1
	GROUP BY city
) AS t2
WHERE num_cases = num_times_ranks_match;