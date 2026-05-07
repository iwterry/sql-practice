USE sql_challenges;

DROP TABLE IF EXISTS candidates;

CREATE TABLE candidates (
	emp_id INT,
	experience VARCHAR(20),
	salary INT
);


INSERT INTO candidates(emp_id, experience, salary)
VALUES 
	(1, 'Junior', 10000),
	(2, 'Junior', 15000),
	(3, 'Junior', 40000),
	(4, 'Senior', 16000),
	(5, 'Senior', 20000),
	(6, 'Senior', 50000);

SELECT * FROM candidates;

-- approach #1
SELECT
	emp_id,
	experience,
	salary,
	running_salary_total_by_experience AS running_salary
FROM (
	SELECT
		*,
		SUM(salary) OVER(ORDER BY experience DESC, salary ASC, emp_id ASC) AS running_salary_total
	FROM (
		SELECT 
			*,
			SUM(salary) OVER(PARTITION BY experience ORDER BY salary ASC, emp_id ASC) AS running_salary_total_by_experience
		FROM candidates
	) AS t1
	WHERE (experience = 'Senior' AND running_salary_total_by_experience <= 70000) OR experience = 'Junior'
) AS t2
WHERE running_salary_total <= 70000;

-- approach #2
WITH cte1 AS (
	SELECT *
	FROM (
		SELECT 
			*,
			SUM(salary) OVER(ORDER BY experience DESC, salary ASC, emp_id ASC) AS running_salary_total
		FROM candidates
		WHERE experience = 'Senior'
	) AS t1
	WHERE running_salary_total <= 70000
),
cte2 AS (
	SELECT
		*
	FROM (
		SELECT 
			*,
			SUM(salary) OVER(ORDER BY experience DESC, salary ASC, emp_id ASC) AS running_salary_total
		FROM candidates
		WHERE experience = 'Junior' 
	) AS j
	WHERE running_salary_total <= 70000 - COALESCE((SELECT MAX(running_salary_total) AS remaining_budget_for_juniors FROM cte1), 0)
)
SELECT * FROM cte1
UNION ALL
SELECT * FROM cte2;


-- approach #3
WITH cte1 AS (
	SELECT 
		*,
		SUM(salary) OVER(PARTITION BY experience ORDER BY salary ASC, emp_id ASC) AS running_salary_total
	FROM candidates
),
cte2 AS (
	SELECT
		s.max_senior_running_salary_total,
		MAX(j.running_salary_total) AS max_allowed_junior_running_salary_total
	FROM (
		SELECT MAX(running_salary_total) AS max_senior_running_salary_total
		FROM cte1
		WHERE experience = 'Senior' AND running_salary_total <= 70000
	) AS s
	INNER JOIN (
		SELECT *
		FROM cte1
		WHERE experience = 'Junior'
	) AS j
	ON j.running_salary_total <= 70000 - COALESCE(s.max_senior_running_salary_total, 0)
	GROUP BY s.max_senior_running_salary_total
)
SELECT cte1.*
FROM cte1
INNER JOIN cte2
ON (cte2.max_senior_running_salary_total >= cte1.running_salary_total AND cte1.experience = 'Senior') OR
	(cte2.max_allowed_junior_running_salary_total >= cte1.running_salary_total AND cte1.experience = 'Junior');