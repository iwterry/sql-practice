USE sql_challenges;


DROP TABLE IF EXISTS appointments;
DROP TABLE IF EXISTS doctors;

CREATE TABLE appointments (
  appointment_id INT,
  patient_id INT,
  doctor_id INT,
  booking_date DATE,
  visit_date DATE
);

CREATE TABLE doctors (
  doctor_id INT,
  specialty VARCHAR(50)
);

INSERT INTO appointments VALUES
(1, 101, 10, '2024-01-01', '2024-01-05'),
(2, 102, 11, '2024-01-02', '2024-01-02'),
(3, 103, 10, '2024-01-03', '2024-01-10');

INSERT INTO doctors VALUES
(10, 'Pediatrics'),
(11, 'Orthopedics');

SELECT * FROM doctors;
SELECT * FROM appointments;

SELECT
	d.specialty,
	AVG(
		CAST(DATEDIFF(DAY, a.booking_date, a.visit_date) AS FLOAT)
	) AS avg_days_to_visit 
FROM doctors AS d
INNER JOIN appointments AS a
ON d.doctor_id = a.doctor_id
WHERE 
	(a.visit_date IS NOT NULL) AND 
	(a.booking_date IS NOT NULL)
GROUP BY d.specialty;