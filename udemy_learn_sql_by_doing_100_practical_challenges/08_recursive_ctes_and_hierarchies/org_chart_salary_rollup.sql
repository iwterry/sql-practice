USE sql_challenges;


DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
  employee_id INT,
  manager_id INT,
  salary INT
);

INSERT INTO employees (employee_id, manager_id, salary) VALUES
(1, NULL, 3000),
(2, 1, 2000),
(3, 2, 1500),
(4, 2, 1800),
(5, 3, 1000),
(6, 1, 2500);

SELECT * FROM employees;

WITH cte1 AS (
	SELECT
		employee_id,
		manager_id,
		salary,
		manager_id AS direct_manager
	FROM employees
	WHERE manager_id IS NOT NULL

	UNION ALL

	SELECT
		c1.employee_id,
		e.manager_id,
		c1.salary,
		c1.direct_manager
	FROM employees AS e
	INNER JOIN cte1 AS c1
	ON e.employee_id = c1.manager_id
	WHERE e.manager_id IS NOT NULL
)
SELECT
	manager_id,
	SUM(salary) AS total_reportee_salary
FROM cte1
GROUP BY manager_id
OPTION(MAXRECURSION 100);