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
		manager_id
	FROM employees
	WHERE manager_id IS NOT NULL
	UNION ALL
	SELECT
		c1.employee_id,
		e.manager_id
	FROM employees AS e
	INNER JOIN cte1 AS c1
	ON c1.manager_id = e.employee_id
	WHERE e.manager_id IS NOT NULL
)
SELECT *
FROM cte1
ORDER BY employee_id, manager_id DESC
OPTION(MAXRECURSION 100);
