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

-- approach #1
SELECT employee_id FROM employees
EXCEPT
SELECT manager_id FROM employees


-- approach #2
SELECT e1.employee_id
FROM employees AS e1
LEFT JOIN employees AS e2
ON e1.employee_id = e2.manager_id
WHERE e2.employee_id IS NULL;
