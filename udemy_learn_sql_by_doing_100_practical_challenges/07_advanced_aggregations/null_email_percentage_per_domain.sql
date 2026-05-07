USE sql_challenges;


DROP TABLE IF EXISTS users;

CREATE TABLE users (
  user_id INT,
  name    VARCHAR(100),
  email   VARCHAR(255)
);

INSERT INTO users (user_id, name, email) VALUES
(1, 'Alice', 'alice@gmail.com'),
(2, 'Bob', 'bob@gmail.com'),
(3, 'Charlie', NULL),
(4, 'David', 'david@yahoo.com'),
(5, 'Eve', ''),
(6, 'Frank', 'frank@yahoo.com'),
(7, 'Grace', 'grace@gmail.com'),
(8, 'Hari', NULL),
(9, 'Ivy', 'ivy@gmail.com'),
(10, 'Jaya', NULL),
(11, 'Kiran', 'kiran@yahoo.com');

SELECT * FROM users;


WITH cte1 AS (
	SELECT
		email_cleaned,
		CASE
			WHEN NULLIF(TRIM(email_cleaned), '') IS NULL THEN 'unknown'
			ELSE RIGHT(email_cleaned, LEN(email_cleaned) - CHARINDEX('@', email_cleaned))
		END AS email_domain
	-- different approach
	-- CASE
	--		WHEN NULLIF(TRIM(email_cleaned), '') IS NULL THEN 'unknown'
	--		ELSE RIGHT(email_cleaned, CHARINDEX('@', REVERSE(email_cleaned)) - 1)
	--	END AS email_domain2
	FROM (
		SELECT LOWER(NULLIF(TRIM(email), '')) AS email_cleaned FROM users
	) AS t1
),
	cte2 AS (
	SELECT
		email_domain,
		COUNT(*) AS total_users,
		COUNT(CASE email_domain WHEN 'unknown' THEN 1 END) AS null_email_users
	FROM cte1
	GROUP BY email_domain
	HAVING email_domain = 'unknown' OR COUNT(*) >= 3 -- show only email domains with counts at least 3 as well as the unknown email domain (regardless of its counts)
)
SELECT
	*,
	FORMAT((null_email_users * 100.0) / total_users, 'F2') null_email_percent
FROM cte2;