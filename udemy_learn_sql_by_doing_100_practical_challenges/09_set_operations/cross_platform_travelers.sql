USE sql_challenges;


DROP TABLE IF EXISTS website_activity;
DROP TABLE IF EXISTS app_activity;

CREATE TABLE website_activity (
  user_id INT,
  login_date DATE
);

CREATE TABLE app_activity (
  user_id INT,
  login_date DATE
);

INSERT INTO website_activity VALUES
(101, '2024-07-01'),
(102, '2024-06-15'),
(103, '2024-07-05'),
(104, '2024-05-20');

INSERT INTO app_activity VALUES
(101, '2024-06-28'),
(102, '2024-05-10'),
(103, '2024-07-02'),
(105, '2024-06-25');

SELECT * FROM website_activity;
SELECT * FROM app_activity;

WITH cte1 AS (
	SELECT
		user_id,
		MAX(CASE login_type WHEN 'website_login' THEN login_date END) AS last_website_login, -- most recent website login (if NULL, user never did not make a website login within the 60 days)
		MAX(CASE login_type WHEN 'app_login' THEN login_date END) AS last_app_login, -- most recent app login (if NULL, user never did not make an app login within the 60 days)
		COUNT(*) AS total_logins_last_60_days
	FROM (
		SELECT user_id, login_date, 'website_login' AS login_type FROM website_activity
		UNION ALL
		SELECT user_id, login_date, 'app_login' AS login_type FROM app_activity
	) AS t1
	WHERE login_date BETWEEN DATEADD(DAY, -60, DATEFROMPARTS(2024, 8, 4)) AND DATEFROMPARTS(2024, 8, 4) -- only care about logins that occurred within past 60 days of 2024-08-04
	GROUP BY user_id
)
SELECT
	user_id,
	last_website_login,
	last_app_login,
	total_logins_last_60_days
FROM cte1
WHERE last_website_login IS NOT NULL AND last_app_login IS NOT NULL -- user has made a login to both website and app within those 60 days