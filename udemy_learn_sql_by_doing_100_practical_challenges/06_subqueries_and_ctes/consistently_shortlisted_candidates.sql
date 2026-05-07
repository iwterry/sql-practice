USE sql_challenges;


DROP TABLE IF EXISTS applications;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
  user_id INT,
  user_name VARCHAR(100)
);

CREATE TABLE applications (
  application_id INT,
  user_id INT,
  job_id INT,
  application_status VARCHAR(50),
  application_date DATE
);

INSERT INTO users VALUES
(1, 'Aisha'),
(2, 'Ravi'),
(3, 'Clara'),
(4, 'Om');

INSERT INTO applications VALUES
(101, 1, 201, 'Shortlisted', '2024-01-10'),
(102, 1, 202, 'Shortlisted', '2024-01-12'),
(103, 1, 203, 'Shortlisted', '2024-01-13'),
(104, 2, 201, 'Applied',     '2024-01-11'),
(105, 2, 204, 'Shortlisted', '2024-01-15'),
(106, 2, 205, 'Rejected',    '2024-01-17'),
(107, 3, 206, 'Shortlisted', '2024-01-10'),
(108, 3, 207, 'Shortlisted', '2024-01-12'),
(109, 4, 208, 'Shortlisted', '2024-01-18'),
(110, 4, 209, 'Shortlisted', '2024-01-19'),
(111, 4, 210, 'Shortlisted', '2024-01-20');

SELECT * FROM users;
SELECT * FROM applications;

WITH cte1 AS (
	SELECT
		user_id,
		COUNT(*) AS total_applied,
		COUNT(CASE application_status WHEN 'Shortlisted' THEN 1 END) AS total_shortlisted
	FROM applications
	GROUP BY user_id
),
cte2 AS (
	SELECT
		user_id,
		total_applied,
		total_shortlisted,
		CASE total_applied WHEN total_shortlisted THEN 'Y' ELSE 'N' END AS shortlisted_all
	FROM cte1
)
SELECT 
	u.user_id,
	u.user_name,
	cte2.total_applied,
	cte2.total_shortlisted,
	cte2.shortlisted_all
FROM cte2
INNER JOIN users AS u
ON cte2.user_id = u.user_id
WHERE total_applied >= 3 AND total_applied = total_shortlisted;