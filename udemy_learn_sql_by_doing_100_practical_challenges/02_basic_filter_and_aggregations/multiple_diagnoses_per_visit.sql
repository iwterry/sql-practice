USE sql_challenges;


DROP TABLE IF EXISTS diagnoses;

CREATE TABLE diagnoses (
  visit_id INT,
  diagnosis_id INT,
  icd_code VARCHAR(10)
);

INSERT INTO diagnoses (visit_id, diagnosis_id, icd_code) VALUES
(1, 201, 'A15.0'),
(1, 202, 'E11.9'),
(2, 203, 'J00'),
(3, 204, 'M54.5'),
(3, 205, 'G47.0'),
(3, 206, 'I10');

SELECT * FROM diagnoses;

SELECT visit_id
FROM diagnoses
GROUP BY visit_id
HAVING COUNT(DISTINCT diagnosis_id) > 1
