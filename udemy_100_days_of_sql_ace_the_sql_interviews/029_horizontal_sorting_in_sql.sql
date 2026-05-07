USE sql_challenges;

DROP TABLE IF EXISTS subscriber;

CREATE TABLE subscriber (
	 sms_date DATE,
	 sender VARCHAR(20),
	 receiver VARCHAR(20),
	 sms_no INT
);


INSERT INTO subscriber(sms_date, sender, receiver, sms_no)
VALUES
	('2020-4-1', 'Avinash', 'Vibhor', 10),
	('2020-4-1', 'Vibhor', 'Avinash', 20),
	('2020-4-1', 'Avinash', 'Pawan', 30),
	('2020-4-1', 'Pawan', 'Avinash', 20),
	('2020-4-1', 'Vibhor', 'Pawan', 5),
	('2020-4-1', 'Pawan', 'Vibhor', 8),
	('2020-4-1', 'Vibhor', 'Deepak', 50);

SELECT * FROM subscriber;

-- approach #1
SELECT
	sms_date,
	person_1,
	person_2,
	SUM(sms_no) AS total_sms_no
FROM (
	SELECT
		sms_date,
		LEAST(sender, receiver) AS person_1,
		GREATEST(sender, receiver) AS person_2,
		sms_no
	FROM subscriber
) AS t1
GROUP BY sms_date, person_1, person_2;


-- approach #2
SELECT
	sms_date,
	person_1,
	person_2,
	SUM(sms_no) AS total_sms_no
FROM (
	SELECT
		sms_date,
		CASE
			WHEN sender <= receiver THEN sender -- it may be possible that sender and receiver can have the same name
			WHEN sender > receiver THEN receiver
		END AS person_1,
		CASE
			WHEN sender <= receiver THEN receiver -- it may be possible that sender and receiver can have the same name
			WHEN sender > receiver THEN sender
		END AS person_2,
		sms_no
	FROM subscriber
) AS t1
GROUP BY sms_date, person_1, person_2;