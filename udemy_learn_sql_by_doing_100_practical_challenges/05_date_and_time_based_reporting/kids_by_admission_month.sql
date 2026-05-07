USE sql_challenges;


DROP TABLE IF EXISTS admissions;

CREATE TABLE admissions (
  kid_id INT,
  admission_date DATE,
  kid_name VARCHAR(100)
);

INSERT INTO admissions (kid_id, admission_date, kid_name) VALUES
(1, '2023-01-04', 'Aanya'),
(2, '2023-01-17', 'Bharat'),
(3, '2023-02-05', 'Chintu'),
(4, '2023-02-16', 'Diya'),
(5, '2023-02-25', 'Eshaan'),
(6, '2023-03-01', 'Fatima');

SELECT * FROM admissions;

SELECT
	FORMAT(DATETRUNC(MONTH, admission_date), 'yyyy-MM') AS admission_month,
	COUNT(*) AS kid_count
FROM admissions
GROUP BY DATETRUNC(MONTH, admission_date)
ORDER BY 1;