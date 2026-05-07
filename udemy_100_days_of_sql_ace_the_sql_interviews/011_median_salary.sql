USE sql_challenges;

DROP TABLE IF EXISTS emp;

CREATE TABLE emp(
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
	(5, 'Mudit', 200, 12000, 6,55),
	(6, 'Agam', 200, 12000,2, 14),
	(7, 'Sanjay', 200, 9000, 2,13),
	(8, 'Ashish', 200,5000,2,12),
	(9, 'Mukesh',300,6000,6,51),
	(10, 'Rakesh',300,7000,6,50),
	(11, 'John', 300, 8000, 6, 52); -- <--- I added this one to test for odd numbers when calculating the median salary

SELECT * FROM emp;

-- approach #1
SELECT DISTINCT
	department_id,
	PERCENTILE_CONT(0.5) WITHIN GROUP(ORDER BY salary) OVER(PARTITION BY department_id) AS median_salary
FROM emp
WHERE salary IS NOT NULL;


-- approach #2
SELECT
	department_id,
	AVG(
		CASE
			WHEN row_num IN (CEILING(num_of_salaries / 2.0), CEILING((num_of_salaries + 1) / 2.0)) THEN salary
		END
	) AS median_salary
FROM (
	SELECT
		department_id,
		salary,
		ROW_NUMBER() OVER(PARTITION BY department_id ORDER BY salary) AS row_num,
		COUNT(*) OVER(PARTITION BY department_id) AS num_of_salaries
	FROM emp
	WHERE SALARY IS NOT NULL
) AS t1
GROUP BY department_id;