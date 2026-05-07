USE sql_challenges;


DROP TABLE IF EXISTS employees;

-- Create the employees table
CREATE TABLE employees (
  employee_id INT,
  manager_id INT
);

-- Insert multi-root sample hierarchy
INSERT INTO employees (employee_id, manager_id) VALUES
-- Org A
(1, NULL),
(2, 1),
(3, 2),
(4, 2),

-- Org B
(10, NULL),
(11, 10),
(12, 10),
(13, 11);

SELECT * FROM employees;

WITH cte1 AS (
	SELECT
		employee_id,
		manager_id,
		employee_id AS top_manager
	FROM employees
	WHERE manager_id IS NULL
	UNION ALL
	SELECT
		e.employee_id,
		e.manager_id,
		c1.top_manager
	FROM employees AS e
	INNER JOIN cte1 AS c1
	ON e.manager_id = c1.employee_id
)
SELECT
	employee_id,
	manager_id,
	top_manager
FROM cte1
WHERE manager_id IS NOT NULL
ORDER BY employee_id
OPTION(MAXRECURSION 100);