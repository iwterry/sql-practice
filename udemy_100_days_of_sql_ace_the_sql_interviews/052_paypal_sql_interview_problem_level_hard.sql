USE sql_challenges;

DROP TABLE IF EXISTS emp;

CREATE TABLE emp (
	emp_id INT,
	emp_name VARCHAR(20),
	department_id INT,
	salary INT,
	manager_id INT,
	emp_age INT
);

INSERT INTO emp(emp_id, emp_name, department_id, salary, manager_id, emp_age)
VALUES
	(1, 'Ankit', 100,10000, 4, 39),
	(2, 'Mohit', 100, 15000, 5, 48),
	(3, 'Vikas', 100, 10000,4,37),
	(4, 'Rohit', 100, 5000, 2, 16),
	(5, 'Mudit', 200, 12000, 6, 55),
	(6, 'Agam', 200, 12000,2, 14),
	(7, 'Sanjay', 200, 9000, 2, 13),
	(8, 'Ashish', 200, 5000, 2, 12),
	(9, 'Mukesh',300, 6000, 6, 51),
	(10, 'Rakesh', 300, 7000, 6, 50);

SELECT * FROM emp;


-- approach #1
WITH cte1 AS (
	SELECT 
		t1.department_id,
		t1.total_salary_in_department * 1.0 / t1.total_employees_in_department_with_salary AS average_salary_in_department,
		t2.total_salary - t1.total_salary_in_department AS total_salary_for_all_other_departments,
		t2.total_employees_with_salary - t1.total_employees_in_department_with_salary AS total_employees_with_salary_in_all_other_departments,
		(t2.total_salary - t1.total_salary_in_department) * 1.0 / (t2.total_employees_with_salary - t1.total_employees_in_department_with_salary) AS average_salary_for_all_other_departments
	FROM (
		SELECT
			department_id,
			COUNT(salary) total_employees_in_department_with_salary,
			SUM(salary) AS total_salary_in_department
		FROM emp
		GROUP BY department_id
	) AS t1
	CROSS JOIN (
		SELECT
			COUNT(salary) total_employees_with_salary,
			SUM(salary) AS total_salary
		FROM emp
	) AS t2
)
SELECT *
FROM cte1
WHERE average_salary_in_department < average_salary_for_all_other_departments;

-- approach #2
WITH cte1 AS (
	SELECT
		department_id,
		AVG(CAST(salary AS FLOAT)) AS average_salary_in_department
	FROM emp
	GROUP BY department_id
)
SELECT *
FROM (
	SELECT
		t1.department_id,
		t1.average_salary_in_department,
		SUM(t2.salary) AS total_salary_for_all_other_departments,
		COUNT(t2.salary) AS total_employees_with_salary_for_all_other_departments,
		AVG(CAST(t2.salary AS FLOAT)) AS average_salary_for_all_other_departments
	FROM cte1 AS t1
	INNER JOIN emp AS t2
	ON t1.department_id <> t2.department_id
	GROUP BY t1.department_id, t1.average_salary_in_department
) AS t3
WHERE average_salary_in_department < average_salary_for_all_other_departments;


-- approach #3
WITH cte1 AS (
	SELECT
		department_id,
		COUNT(salary) total_employees_in_department_with_salary,
		SUM(salary) AS total_salary_in_department,
		AVG(CAST(salary AS FLOAT)) AS average_salary_in_department
	FROM emp
	GROUP BY department_id
)
SELECT *
FROM (
	SELECT
		t1.department_id,
		t1.average_salary_in_department,
		SUM(t2.total_salary_in_department) AS total_salary_in_all_other_departments,
		SUM(t2.total_employees_in_department_with_salary) AS total_employees_with_salary_in_all_other_deparments,
		CAST(SUM(t2.total_salary_in_department) AS FLOAT) / SUM(t2.total_employees_in_department_with_salary) AS average_salary_for_all_other_departments
	FROM cte1 AS t1
	INNER JOIN cte1 AS t2
	ON t1.department_id <> t2.department_id
	GROUP BY t1.department_id, t1.average_salary_in_department
) AS t3
WHERE average_salary_in_department < average_salary_for_all_other_departments;

