USE sql_challenges;

DROP TABLE IF EXISTS UserActivity;

CREATE TABLE UserActivity (
	username VARCHAR(20),
	activity VARCHAR(20),
	startDate DATE,
	endDate DATE
);

INSERT INTO UserActivity(username, activity, startDate, endDate)
VALUES
	('Alice','Travel','2020-02-12','2020-02-20'),
	('Alice','Dancing','2020-02-21','2020-02-23'),
	('Alice','Travel','2020-02-24','2020-02-28'),
	('Bob','Travel','2020-02-11','2020-02-18');

SELECT * FROM UserActivity;

WITH cte1 AS (
	SELECT
		*,
		ROW_NUMBER() OVER(PARTITION BY username ORDER BY rank_by_end_date DESC) AS row_num
	FROM (
		SELECT
			username,
			activity,
			startDate,
			endDate,
			COUNT(*) OVER(PARTITION BY username) AS total_num_activities,
			ROW_NUMBER() OVER(PARTITION BY username ORDER BY endDate DESC) AS rank_by_end_date
		FROM UserActivity
	) AS t1
	WHERE rank_by_end_date <= 2
) 
SELECT
	username,
	activity,
	startDate,
	endDate,
	total_num_activities,
	rank_by_end_date
FROM cte1
WHERE row_num = 1;


-- approach #2
SELECT
	*
FROM (
	SELECT
		username,
		activity,
		startDate,
		endDate,
		COUNT(*) OVER(PARTITION BY username) AS total_num_activities,
		ROW_NUMBER() OVER(PARTITION BY username ORDER BY endDate DESC) AS rank_by_end_date
	FROM UserActivity
) AS t1
WHERE total_num_activities = 1 OR rank_by_end_date = 2