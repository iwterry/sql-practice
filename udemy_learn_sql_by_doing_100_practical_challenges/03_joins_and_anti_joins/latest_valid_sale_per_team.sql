USE sql_challenges;


DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS team_membership;
DROP TABLE IF EXISTS teams;
DROP TABLE IF EXISTS employees;

CREATE TABLE teams (
  team_id VARCHAR(10),
  team_name VARCHAR(50),
  is_active CHAR(1)
);

CREATE TABLE employees (
  emp_id INT,
  emp_name VARCHAR(50),
  is_active CHAR(1)
);

CREATE TABLE team_membership (
  team_id VARCHAR(10),
  emp_id INT
);

CREATE TABLE sales (
  sales_id INT,
  emp_id INT,
  team_id VARCHAR(10),
  sale_amount INT,
  sale_status VARCHAR(20),
  sale_date DATE
);

INSERT INTO teams VALUES
('T1', 'Alpha', 'Y'),
('T2', 'Beta', 'Y'),
('T3', 'Gamma', 'N'),
('T4', 'Delta', 'Y');

INSERT INTO employees VALUES
(101, 'Rakesh', 'Y'),
(102, 'Sneha', 'Y'),
(103, 'Aamir', 'N'),
(104, 'Divya', 'Y');

INSERT INTO team_membership VALUES
('T1', 101),
('T1', 103),
('T2', 102),
('T3', 103),
('T4', 104);

INSERT INTO sales VALUES
(1, 101, 'T1', 500, 'Completed', '2024-07-01'),
(2, 102, 'T2', 400, 'Completed', '2024-07-03'),
(3, 103, 'T1', 700, 'Cancelled', '2024-07-05'),
(4, 101, 'T1', 400, 'Completed', '2024-07-08'),
(5, 104, 'T4', 800, 'Completed', '2024-07-06'),
(6, 104, 'T4', 300, 'Failed', '2024-07-07');

SELECT * FROM sales;
SELECT * FROM team_membership;
SELECT * FROM teams;
SELECT * FROM employees;

WITH cte1 AS (
	SELECT
		s.team_id,
		e.emp_name,
		s.sale_date,
		DENSE_RANK()  OVER(PARTITION BY s.team_id ORDER BY s.sale_date DESC) AS "rank" -- will be used to help get the most recent sale for each team
	FROM sales AS s
	INNER JOIN team_membership AS tm
	ON s.team_id = tm.team_id AND s.emp_id = tm.emp_id -- sale must be made by an employee officially part of the team
	INNER JOIN employees AS e
	ON s.emp_id = e.emp_id
	WHERE s.sale_amount >= 500 AND s.sale_status = 'Completed' AND e.is_active = 'Y'
	-- sale must be 'Completed' and is worth 500 or more.
	-- employee making the sale must be active
),
	cte2 AS (
	SELECT
		team_id,
		emp_name,
		sale_date
	FROM cte1
	WHERE "rank" = 1 -- get most recent sale for each team
)

SELECT
	t.team_id,
	t.team_name,
	cte2.emp_name,
	cte2.sale_date
FROM teams AS t
LEFT JOIN cte2
ON t.team_id = cte2.team_id
WHERE t.is_active = 'Y'  -- team must be active