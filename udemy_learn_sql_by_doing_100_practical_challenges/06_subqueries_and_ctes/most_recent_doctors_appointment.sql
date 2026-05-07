USE sql_challenges;


DROP TABLE IF EXISTS appointments;

CREATE TABLE appointments (
  appointment_id INT,
  patient_id INT,
  appointment_date DATE
);

INSERT INTO appointments VALUES
(1001, 201, '2024-01-10'),
(1002, 201, '2024-03-05'),
(1003, 202, '2024-02-12'),
(1004, 202, '2024-01-22'),
(1005, 203, '2024-03-18');

SELECT * FROM appointments;

SELECT
	patient_id,
	appointment_id,
	appointment_date
FROM appointments AS a1
WHERE appointment_date = (
	SELECT MAX(appointment_date)
	FROM appointments
	WHERE a1.patient_id = patient_id
);