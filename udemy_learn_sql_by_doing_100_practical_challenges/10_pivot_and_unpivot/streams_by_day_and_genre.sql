USE sql_challenges;


DROP TABLE IF EXISTS streams;

CREATE TABLE streams (
  stream_id INT,
  stream_date DATE,
  genre VARCHAR(20)
);

INSERT INTO streams (stream_id, stream_date, genre) VALUES
(201, '2024-07-01', 'Comedy'),
(202, '2024-07-01', 'Thriller'),
(203, '2024-07-02', 'Comedy'),
(204, '2024-07-02', 'Comedy'),
(205, '2024-07-03', 'Drama'),
(206, '2024-07-04', 'Drama'),
(207, '2024-07-05', 'Thriller'),
(208, '2024-07-06', 'Thriller'),
(209, '2024-07-06', 'Comedy'),
(210, '2024-07-07', 'Comedy');

SELECT * FROM streams;

-- approach #1
SELECT
	DATENAME(WEEKDAY, stream_date) AS "weekday",
	Thriller,
	Comedy,
	Drama
FROM streams
PIVOT (
	COUNT(stream_id) FOR genre IN (Thriller, Comedy, Drama)
) AS p1;


-- approach #2
SELECT
	DATENAME(WEEKDAY, stream_date) AS "weekday",
	COUNT(CASE genre WHEN 'Thriller' THEN stream_id END) AS Thriller,
	COUNT(CASE genre WHEN 'Comedy' THEN stream_id END) AS Comedy,
	COUNT(CASE genre WHEN 'Drama' THEN stream_id END) AS Drama
FROM streams
GROUP BY DATENAME(WEEKDAY, stream_date)
ORDER BY (
	CASE DATENAME(WEEKDAY, stream_date)
		WHEN 'Monday' THEN 1
		WHEN 'Tuesday' THEN 2
		WHEN 'Wednesday' THEN 3
		WHEN 'Thursday' THEN 4
		WHEN 'Friday' THEN 5
		WHEN 'Saturday' THEN 6
		WHEN 'Sunday' THEN 7
		ELSE 8
	END
);