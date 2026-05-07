USE sql_challenges;


DROP TABLE IF EXISTS employee_salaries;

CREATE TABLE employee_salaries (
	employee_id INT,
	salary INT,
	effective_date DATE
);

INSERT INTO employee_salaries VALUES
(101, 50000, '2023-01-01'),
(101, 55000, '2023-04-01'),
(102, 60000, '2023-06-01'),
(103, 47000, '2023-03-01'),
(103, 47000, '2023-07-01');

SELECT * FROM employee_salaries;


-- approach #1
WITH cte1 AS (
	SELECT
		*,
		salary - LAG(salary, 1, NULL) OVER(PARTITION BY employee_id ORDER BY effective_date) AS salary_change_from_prev 
	FROM employee_salaries
),
	cte2 AS (
	SELECT 
		*,
		CASE WHEN salary_change_from_prev > 0 THEN effective_date END AS salary_increase_date  -- helps to detect whether a salary increase happened or not and what date it happened on
	FROM cte1
),
cte3 AS (
	SELECT
		*,
		COUNT(salary_increase_date) OVER(PARTITION BY employee_id ORDER BY effective_date) AS num_salary_inc_up_to_eff_date,
		MAX(salary_increase_date) OVER(PARTITION BY employee_id ORDER BY effective_date) AS last_date_for_salary_inc_up_to_eff_date,
		ROW_NUMBER() OVER(PARTITION BY employee_id ORDER BY effective_date DESC) AS row_num -- helps detect which record holds the latest salary amount
	FROM cte2
)
SELECT
	employee_id,
	salary AS current_salary,  -- latest salary
	num_salary_inc_up_to_eff_date AS raise_count,
	DATEDIFF(DAY, last_date_for_salary_inc_up_to_eff_date, DATEFROMPARTS(2024, 7, 13)) AS days_since_last_raise   -- assuming today's date is 2024-07-13
FROM cte3
WHERE row_num = 1;


-- approach #2
WITH cte1 AS (
	SELECT
		*,
		CASE
			WHEN ( salary - LAG(salary, 1, NULL) OVER(PARTITION BY employee_id ORDER BY effective_date) ) > 0 THEN 'yes'
			ELSE 'no'
		END AS has_salary_increased, -- helps to detect whether a salary increase happened or not
		ROW_NUMBER() OVER(PARTITION BY employee_id ORDER BY effective_date DESC) AS row_num -- helps detect which record holds the latest salary amount
	FROM employee_salaries
)
SELECT
	employee_id,
	MAX(CASE row_num WHEN 1 THEN salary END) AS current_salary, -- latest salary
	COUNT(CASE has_salary_increased WHEN 'yes' THEN 1 END) AS raise_count,
	DATEDIFF(
		DAY,
		MAX(CASE has_salary_increased WHEN 'yes' THEN effective_date END),
		DATEFROMPARTS(2024, 7, 13)
	) AS days_since_last_raise -- assuming today's date is 2024-07-13
FROM cte1
GROUP BY employee_id;
