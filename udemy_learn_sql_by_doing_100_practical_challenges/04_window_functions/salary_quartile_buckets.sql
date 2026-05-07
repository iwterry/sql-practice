USE sql_challenges;


DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
  employee_id INT,
  employee_name VARCHAR(100),
  salary INT
);

INSERT INTO employees (employee_id, employee_name, salary) VALUES
(101, 'Alice', 120000),
(102, 'Bob', 100000),
(103, 'Charlie', 95000),
(104, 'David', 90000),
(105, 'Eva', 85000),
(106, 'Frank', 80000),
(107, 'Grace', 75000),
(108, 'Helen', 70000);

SELECT * FROM employees;

SELECT
	*,
	NTILE(4) OVER(ORDER BY salary DESC) AS salary_quartile
FROM employees;