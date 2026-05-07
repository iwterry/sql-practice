USE sql_challenges;


DROP TABLE IF EXISTS employee_salaries;

CREATE TABLE employee_salaries (
  employee_id INT,
  team_id INT,
  salary INT,
  update_date DATE
);

INSERT INTO employee_salaries (employee_id, team_id, salary, update_date) VALUES
(101, 10, 50000, '2023-01-01'),
(101, 10, 52000, '2023-06-01'),
(101, 10, 54000, '2023-12-01'),
(102, 10, 40000, '2023-03-01'),
(102, 10, 45000, '2023-09-01'),
(103, 11, 60000, '2023-05-01'),
(103, 11, 61000, '2023-11-01');

SELECT * FROM employee_salaries;

SELECT 
	employee_id,
	team_id,
	update_date,
	salary,
	salary - prev_salary AS diff_from_previous
FROM (
	SELECT
		employee_id,
		team_id,
		update_date,
		salary,
		LAG(salary, 1, NULL) OVER(PARTITION BY employee_id ORDER BY update_date) AS prev_salary
		-- NOTE: LAG(salary, 1, NULL) is the same as just using LAG(salary), but I wanted to be more explicit so I put them there
	FROM employee_salaries
) AS t1;