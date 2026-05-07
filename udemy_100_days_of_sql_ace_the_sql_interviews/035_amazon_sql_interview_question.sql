USE sql_challenges;

DROP TABLE IF EXISTS emp;

CREATE TABLE emp (
	emp_id INT,
	emp_name VARCHAR(50),
	salary INT,
	manager_id INT,
	emp_age INT,
	dep_id INT,
	dep_name VARCHAR(20),
	gender VARCHAR(10)
);

INSERT INTO emp(emp_id, emp_name, salary, manager_id, emp_age, dep_id, dep_name, gender)
VALUES
	(1, 'Ankit', 14300, 4, 39, 100, 'Analytics', 'Female'),
	(2, 'Mohit', 14000, 5, 48, 200, 'IT', 'Male'),
	(3, 'Vikas', 12100, 4, 37, 100, 'Analytics', 'Female'),
	(4, 'Rohit', 7260, 2, 16, 100, 'Analytics', 'Female'),
	(5, 'Mudit', 15000, 6, 55, 200, 'IT', 'Male'),
	(6, 'Agam', 15600, 2, 14, 200, 'IT', 'Male'),
	(7, 'Sanjay', 12000, 2,13, 200, 'IT', 'Male'),
	(8, 'Ashish', 7200, 2, 12, 200, 'IT', 'Male'),
	(9, 'Mukesh', 7000, 6, 51, 300, 'HR', 'Male'),
	(10, 'Rakesh', 8000, 6, 50, 300, 'HR', 'Male'),
	(11, 'Akhil', 4000, 1, 31, 500, 'Ops', 'Male');

SELECT * FROM emp;

SELECT
	emp_id,
	emp_name,
	salary,
	dep_id,
	dep_name,
	rank_by_salary_in_dept,
	num_employees_in_dept_with_a_salary
FROM (
	SELECT
		*,
		DENSE_RANK() OVER(PARTITION BY dep_id ORDER BY salary DESC) rank_by_salary_in_dept,
		COUNT(*) OVER(PARTITION BY dep_id) AS num_employees_in_dept_with_a_salary 
	FROM emp
	WHERE salary IS NOT NULL
) AS t1
WHERE rank_by_salary_in_dept = LEAST(3, num_employees_in_dept_with_a_salary);