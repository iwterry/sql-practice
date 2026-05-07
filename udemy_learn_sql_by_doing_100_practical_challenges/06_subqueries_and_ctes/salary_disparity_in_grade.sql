USE sql_challenges;


DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
  emp_id INT,
  emp_name VARCHAR(50),
  grade VARCHAR(5),
  salary INT
);

INSERT INTO employees VALUES
(1, 'Alice', 'A', 70000),
(2, 'Bob', 'A', 40000),
(3, 'Charlie', 'A', 60000),
(4, 'David', 'B', 80000),
(5, 'Eve', 'B', 90000),
(6, 'Frank', 'B', 50000),
(7, 'Grace', 'C', 30000);

SELECT * FROM employees;

-- approach #2
WITH cte1 AS (
	SELECT
		grade,
		AVG(CAST(salary AS FLOAT)) AS avg_salary
	FROM employees
	GROUP BY grade
),
cte2 AS (
	SELECT
		e.emp_name,
		e.grade,
		e.salary,
		cte1.avg_salary,
		e.salary / cte1.avg_salary  AS salary_ratio
	FROM employees AS e
	INNER JOIN cte1
	ON e.grade = cte1.grade
)
SELECT
	emp_name,
	grade,
	salary,
	FORMAT(avg_salary, 'F2') AS avg_salary,
	FORMAT(salary_ratio, 'F2') AS salary_ratio
FROM cte2
WHERE salary_ratio < 0.8;


-- approach #2
WITH cte1 AS (
	SELECT
		emp_name,
		grade,
		salary,
		AVG(CAST(salary AS FLOAT)) OVER(PARTITION BY grade) AS avg_salary
		
	FROM employees
),
	cte2 AS (
	SELECT
		emp_name,
		grade,
		salary,
		avg_salary,
		salary / avg_salary AS salary_ratio
	FROM cte1
)
SELECT
	emp_name,
	grade,
	salary,
	FORMAT(avg_salary, 'F2') AS avg_salary,
	FORMAT(salary_ratio, 'F2') AS salary_ratio
FROM cte2
WHERE salary_ratio < 0.8;