USE sql_challenges;


DROP TABLE IF EXISTS doctor_visits;

CREATE TABLE doctor_visits (
  patient_id INT,
  visit_date DATE
);

INSERT INTO doctor_visits (patient_id, visit_date) VALUES
(1, '2023-01-01'),
(1, '2023-05-01'),
(1, '2024-01-01'),
(2, '2023-03-10'),
(2, '2023-04-15'),
(3, '2022-01-01'),
(3, '2023-01-01');

SELECT * FROM doctor_visits;

-- approach #1

WITH cte1 AS (
	SELECT
		patient_id,
		visit_date,
		ROW_NUMBER() OVER(PARTITION BY patient_id ORDER BY visit_date) AS rank_by_date
	FROM doctor_visits
)
SELECT
	t1.patient_id,
	t2.visit_date AS previous_visit,
	t1.visit_date AS current_visit,
	DATEDIFF(DAY, t2.visit_date,  t1.visit_date) AS gap_in_days
FROM cte1 AS t1
LEFT JOIN cte1 AS t2
ON t1.patient_id = t2.patient_id AND t2.rank_by_date = t1.rank_by_date - 1 -- t2 will represent the visit prior t1; t1 will be for the current and t2 will be for the pas
WHERE DATEDIFF(DAY, t2.visit_date,  t1.visit_date) > 180;


-- approach #2
WITH cte1 AS (
	SELECT
		patient_id,
		visit_date AS current_visit,
		LAG(visit_date, 1, NULL) OVER(PARTITION BY patient_id ORDER BY visit_date) AS previous_visit
	FROM doctor_visits
)
SELECT
	patient_id,
	previous_visit,
	current_visit,
	DATEDIFF(DAY, previous_visit, current_visit) AS gap_in_days
FROM cte1
WHERE DATEDIFF(DAY, previous_visit, current_visit) > 180;