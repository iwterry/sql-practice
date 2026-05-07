USE sql_challenges;

DROP TABLE IF EXISTS candidates;

CREATE TABLE candidates (
	id INT,
	positions VARCHAR(10),
	salary INT
);

-- execute each test at a time

-- test case 1:
TRUNCATE TABLE candidates;
INSERT INTO candidates(id, positions, salary)
VALUES
	(1, 'junior', 5000),
	(2, 'junior', 7000),
	(3, 'junior', 7000),
	(4, 'senior', 10000),
	(5, 'senior', 30000),
	(6, 'senior', 20000);

-- test case 2:
TRUNCATE TABLE candidates;
INSERT INTO candidates(id, positions, salary)
VALUES
	(20, 'junior', 10000),
	(30, 'senior', 15000),
	(40, 'senior', 30000);

-- test case 3:
TRUNCATE TABLE candidates;
INSERT INTO candidates(id, positions, salary)
VALUES
	(1, 'junior', 15000),
	(2, 'junior', 15000),
	(3, 'junior', 20000),
	(4, 'senior', 60000);

-- test case 4:
TRUNCATE TABLE candidates;
INSERT INTO candidates(id, positions, salary)
VALUES
	(10, 'junior', 10000),
	(40, 'junior', 10000),
	(20, 'senior', 15000),
	(30, 'senior', 30000),
	(50, 'senior', 15000);


-- solving the challenge

SELECT * FROM candidates;

WITH cte1 AS (
	SELECT
		*,
		SUM(salary) OVER(PARTITION BY positions ORDER BY salary ASC ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS rolling_salary
	FROM candidates
),
cte2 AS (
	SELECT *
	FROM cte1
	WHERE rolling_salary <= 50000 AND positions = 'senior'
)
SELECT *
FROM (
	SELECT COUNT(*) AS juniors
	FROM cte1
	WHERE rolling_salary <= 50000 - COALESCE((SELECT MAX(rolling_salary) FROM cte2), 0)
		AND positions = 'junior'
) AS j
CROSS JOIN (
	SELECT COUNT(*) AS seniors
	FROM cte2
) AS s;