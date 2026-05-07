USE sql_challenges;


DROP TABLE IF EXISTS daily_readings;

CREATE TABLE daily_readings (
  patient_id INT,
  reading_date DATE,
  sugar_level INT
);

INSERT INTO daily_readings VALUES
(1, '2025-07-01', 140),
(1, '2025-07-02', 160),
(1, '2025-07-03', 155),
(1, '2025-07-04', 165),
(1, '2025-07-05', 150);

SELECT * FROM daily_readings;

WITH cte1 AS (
	SELECT
		patient_id,
		reading_date,
		sugar_level,
		AVG(sugar_level * 1.0) OVER(PARTITION BY patient_id ORDER BY reading_date ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_avg,
		LEAD(sugar_level, 1, NULL) OVER(PARTITION BY patient_id ORDER BY reading_date) AS next_reading
	FROM daily_readings
)
SELECT
	patient_id,
	reading_date,
	sugar_level,
	FORMAT(running_avg, 'F2') AS running_avg,
	FORMAT(sugar_level - running_avg, 'F2') AS drift,
	next_reading,
	CASE
		WHEN next_reading - running_avg > sugar_level - running_avg THEN 'Worsening'
		WHEN next_reading - running_avg < sugar_level - running_avg THEN 'Improving'
		ELSE 'Stable'
	END AS outlook
FROM cte1;