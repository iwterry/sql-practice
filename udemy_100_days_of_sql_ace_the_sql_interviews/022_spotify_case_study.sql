USE sql_challenges;

DROP TABLE IF EXISTS activity;

CREATE TABLE activity (
	"user_id" VARCHAR(20),
	event_name VARCHAR(20),
	event_date DATE,
	country VARCHAR(20)
);


INSERT INTO activity("user_id", event_name, event_date, country)
VALUES
	(1,'app-installed','2022-01-01','India'),
	(1,'app-purchase','2022-01-02','India'),
	(2,'app-installed','2022-01-01','USA'),
	(3,'app-installed','2022-01-01','USA'),
	(3,'app-purchase','2022-01-03','USA'),
	(4,'app-installed','2022-01-03','India'),
	(4,'app-purchase','2022-01-03','India'),
	(5,'app-installed','2022-01-03','SL'),
	(5,'app-purchase','2022-01-03','SL'),
	(6,'app-installed','2022-01-04','Pakistan'),
	(6,'app-purchase','2022-01-04','Pakistan');

SELECT * FROM activity;

-- find total active user for each day
SELECT
	event_date,
	COUNT(DISTINCT "user_id") AS total_active_users
FROM activity
GROUP BY event_date;

-- find total active users for each week
SELECT
	DATEPART(WEEK, event_date) AS week_number,
	COUNT(DISTINCT "user_id") AS total_active_users
FROM activity
GROUP BY DATEPART(WEEK, event_date);

-- for each date, find the total number of users who made the purchase same day they installed the app

-- approach #1
SELECT
	COALESCE(ai.event_date, ap.event_date) AS event_date,
	COUNT(DISTINCT CASE ai."user_id" WHEN ap."user_id" THEN ai."user_id" END) AS num_of_users_installing_app_on_purchase_day
	-- distinct is not needed if a user cannot purchase or install app multiple times in a day
FROM (
	SELECT
		"user_id",
		event_date
	FROM activity
	WHERE event_name = 'app-installed'
) AS ai
FULL JOIN (
	SELECT
		"user_id",
		event_date
	FROM activity
	WHERE event_name = 'app-purchase'
) AS ap
ON ap."user_id" = ai."user_id" AND ap.event_date = ai.event_date
GROUP BY COALESCE(ai.event_date, ap.event_date);

-- approach #2
SELECT
	event_date,
	COUNT(DISTINCT CASE num_of_events_installing_and_purchasing_app WHEN 2 THEN "user_id" END) AS num_of_users_installing_app_on_purchase_day
	-- distinct is not needed if a user cannot purchase or install app multiple times in a day
FROM (
	SELECT
		event_date,
		"user_id",
		COUNT(DISTINCT CASE WHEN event_name IN ('app-installed', 'app-purchase') THEN event_name END) AS num_of_events_installing_and_purchasing_app 
		-- distinct is not needed if a user cannot purchase or install app multiple times in a day
		-- using the CASE statement with IN clause is only needed if there are other event names besides 'app-installed' and 'app-purchase'; otherwise COUNT(event_name) or COUNT(DISTINCT event_name) will work
	FROM activity
	GROUP BY event_date, "user_id"
) AS t1
GROUP BY event_date;

-- find the percentage of paid users in India, USA, and others (for any other country not USA and India)

-- approach #1
SELECT
	CASE 
		WHEN country IN ('USA', 'India') THEN country
		WHEN country IS NOT NULL THEN 'others'
	END AS country,
	FORMAT((COUNT(DISTINCT "user_id") * 100.0) / (SELECT COUNT(DISTINCT "user_id") FROM activity WHERE event_name = 'app-purchase'), 'F2') AS percentage_users
FROM activity
WHERE event_name = 'app-purchase'
GROUP BY (
	CASE 
		WHEN country IN ('USA', 'India') THEN country
		WHEN country IS NOT NULL THEN 'others'
	END
);


-- approach #2
WITH cte1 AS (
	SELECT
		CASE 
			WHEN country IN ('USA', 'India') THEN country
			WHEN country IS NOT NULL THEN 'others'
		END AS country,
		COUNT(DISTINCT "user_id") total_users
	FROM activity
	WHERE event_name = 'app-purchase'
	GROUP BY (
		CASE 
			WHEN country IN ('USA', 'India') THEN country
			WHEN country IS NOT NULL THEN 'others'
		END
	)
),
	cte2 AS (
	SELECT SUM(total_users) AS total_users_for_all_countries
	FROM cte1
)
SELECT
	country,
	FORMAT((total_users * 100.0) / total_users_for_all_countries, 'F2') AS percentage_users
FROM cte1
CROSS JOIN cte2;


-- for each date, find the number of users that installed the app on that day and then purchased the app the very next day
SELECT
	COALESCE(ap.event_date, ai.event_date) AS event_date,
	COUNT(DISTINCT CASE ai."user_id" WHEN ap."user_id" THEN ai."user_id" END) AS num_of_users_installing_app_one_day_before_purchase_day
	-- distinct is not needed if a user cannot install app on a given day multiple times and make a purchase the next day multiple times
FROM (
	SELECT
		"user_id",
		event_date
	FROM activity
	WHERE event_name = 'app-installed'
) AS ai
FULL JOIN (
	SELECT
		"user_id",
		event_date
	FROM activity
	WHERE event_name = 'app-purchase'
) AS ap
ON ap."user_id" = ai."user_id" AND ap.event_date = DATEADD(DAY, 1, ai.event_date)
GROUP BY COALESCE(ap.event_date, ai.event_date);

-- approach #2
SELECT 
	event_date,
	COUNT(DISTINCT CASE WHEN event_name = 'app-purchase' AND event_date = one_day_after_latest_rolling_app_installation THEN "user_id" END) AS num_of_users_installing_app_one_day_before_purchase_day
		-- distinct is not needed if a user cannot install app on a given day multiple times and make a purchase the next day multiple times
FROM (
	SELECT
		*,
		MAX(CASE event_name WHEN 'app-installed' THEN DATEADD(DAY, 1, event_date) END) OVER(PARTITION BY "user_id" ORDER BY event_date, event_name) AS one_day_after_latest_rolling_app_installation
	FROM activity
) AS t1
GROUP BY event_date;