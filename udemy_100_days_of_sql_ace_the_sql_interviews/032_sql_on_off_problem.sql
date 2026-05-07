USE sql_challenges;

DROP TABLE IF EXISTS event_status;

CREATE TABLE event_status (
	event_time VARCHAR(10),
	"status" VARCHAR(10)
);

INSERT INTO event_status(event_time, "status")
VALUES
	('10:01', 'on'),
	('10:02', 'on'),
	('10:03', 'on'),
	('10:04', 'off'),
	('10:07', 'on'),
	('10:08', 'on'),
	('10:09', 'off'),
	('10:11', 'on'),
	('10:12', 'off');

SELECT * FROM event_status;

-- approach #1
SELECT
	MIN(event_time) AS login_time,
	MAX(CASE "status" WHEN 'off' THEN event_time END) AS logout_time,
	COUNT(CASE "status" WHEN 'on' THEN 1 END) AS on_count
FROM (
	SELECT
		event_time,
		"status",
		CASE "status" WHEN 'off' THEN -1 ELSE 0 END + row_number_with_all_events - rolling_count_with_only_on_event AS group_num
		-- adding the minus one is used as a correction factor to bring the 'off' even into the same group as the preceding consecutive'on' events
	FROM (
		SELECT 
			*,
			ROW_NUMBER() OVER(ORDER BY event_time ASC) AS row_number_with_all_events,
			COUNT(CASE "status" WHEN 'on' THEN 1 ELSE NULL END) OVER(ORDER BY event_time ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS rolling_count_with_only_on_event
		FROM event_status
	) AS t1
) AS t2
GROUP BY group_num;


-- approach # 2
SELECT
	MIN(event_time) AS login_time,
	MAX(CASE "status" WHEN 'off' THEN event_time END) AS logout_time,
	COUNT(CASE "status" WHEN 'on' THEN 1 END) AS on_count
FROM (
	SELECT
		*,
		DATEADD(MINUTE, -1 * ROW_NUMBER() OVER(ORDER BY event_time ASC), CAST(event_time AS TIME)) AS group_time
	FROM event_status
) AS t1
GROUP BY group_time;


-- approach #3
SELECT
	MIN(event_time) AS login_time,
	MAX(CASE "status" WHEN 'off' THEN event_time END) AS logout_time,
	COUNT(CASE "status" WHEN 'on' THEN 1 END) AS on_count
FROM (
	SELECT
		*,
		SUM(CASE WHEN "status" = 'on' AND previous_status = 'off' THEN 1 END) OVER(ORDER BY event_time ASC ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS group_num
	FROM (
		SELECT
			*,
			LAG("status", 1, 'off') OVER(ORDER BY event_time) AS previous_status
			-- using 'off' here makes it more convenient for me
		FROM event_status
	) AS t1
) AS t2
GROUP BY group_num;


-- approach #4
SELECT
	MIN(event_time) AS login_time,
	MAX(CASE "status" WHEN 'off' THEN event_time END) AS logout_time,
	COUNT(CASE "status" WHEN 'on' THEN 1 END) AS on_count
FROM (
	SELECT
		*,
		MAX(CASE WHEN previous_status = 'off' THEN event_time END) OVER(ORDER BY event_time ASC ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS group_time
	FROM (
		SELECT
			*,
			LAG("status", 1, 'off') OVER(ORDER BY event_time) AS previous_status
			-- using 'off' here makes it more convenient for me
		FROM event_status
	) AS t1
) AS t2
GROUP BY group_time;

