USE sql_challenges;


DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
  employee_id INT,
  manager_id INT
);

INSERT INTO employees (employee_id, manager_id) VALUES
(1, NULL),
(2, 1),
(3, 2),
(4, 2),
(5, 3),
(6, 1);

SELECT * FROM employees;

WITH cte1 AS (
	SELECT
		employee_id,
		0 AS hierarchy_depth
	FROM employees
	WHERE manager_id IS NULL
	
	UNION ALL

	SELECT
		e.employee_id,
		hierarchy_depth + 1
	FROM employees AS e
	INNER JOIN cte1 AS c1
	ON e.manager_id = c1.employee_id
)
SELECT
	employee_id,
	hierarchy_depth
FROM cte1
ORDER BY employee_id
OPTION(MAXRECURSION 100);