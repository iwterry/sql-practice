USE sql_challenges;

DROP TABLE IF EXISTS employee;

CREATE TABLE employee (
	emp_id INT,
	company VARCHAR(10),
	salary INT
);

INSERT INTO employee(emp_id, company, salary)
VALUES
	(1, 'A', 2341),
	(2, 'A', 341),
	(3, 'A', 15),
	(4, 'A', 15314),
	(5, 'A', 451),
	(6, 'A', 513),
	(7, 'B', 15),
	(8, 'B', 13),
	(9, 'B', 1154),
	(10, 'B', 1345),
	(11, 'B', 1221),
	(12, 'B', 234),
	(13, 'C', 2345),
	(14, 'C', 2645),
	(15, 'C', 2645),
	(16, 'C', 2652),
	(17, 'C', 65);

SELECT * FROM employee;

-- approach #1
SELECT
	company,
	AVG(CASE WHEN row_num IN ((num_employees + 1) / 2, (num_employees + 2) / 2) THEN CAST(salary AS FLOAT) END) AS median_salary
FROM (
	SELECT
		company,
		salary,
		ROW_NUMBER() OVER(PARTITION BY company ORDER BY salary ASC, emp_id ASC) AS row_num, -- break ties (if any) with emp_id
		COUNT(*) OVER(PARTITION BY company) AS num_employees
	FROM employee
) AS t1
GROUP BY company;


-- approach #2
SELECT
	company,
	AVG(CAST(salary AS FLOAT)) AS median_salary
FROM (
	SELECT
		company,
		salary,
		ROW_NUMBER() OVER(PARTITION BY company ORDER BY salary ASC, emp_id ASC) AS row_num, -- break ties (if any) with emp_id
		COUNT(*) OVER(PARTITION BY company) AS num_employees
	FROM employee
) AS t1
WHERE row_num IN ((num_employees + 1) / 2, (num_employees + 2) / 2)
GROUP BY company;