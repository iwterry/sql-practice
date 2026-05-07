USE sql_challenges;


DROP TABLE IF EXISTS lead_status_history;

CREATE TABLE lead_status_history (
  lead_id INT,
  status VARCHAR(50),
  status_date DATE
);

INSERT INTO lead_status_history (lead_id, status, status_date) VALUES
(1, 'New Lead', '2024-05-01'),
(1, 'Reviewed', '2024-05-03'),
(1, 'Qualified Candidate', '2024-05-05'),
(2, 'New Lead', '2024-05-10'),
(2, 'Reviewed', '2024-05-15'),
(2, 'Qualified Candidate', '2024-05-25'),
(3, 'New Lead', '2024-06-01'),
(3, 'Qualified Candidate', '2024-06-02');

SELECT * FROM lead_status_history;

-- approach #1
SELECT
	lsh1.lead_id,
	lsh1.status_date AS new_status_date,
	lsh2.status_date AS qualified_status_date,
	DATEDIFF(DAY, lsh1.status_date, lsh2.status_date) AS days_to_convert
FROM lead_status_history AS lsh1
INNER JOIN lead_status_history AS lsh2
ON lsh1.lead_id = lsh2.lead_id
WHERE lsh1.status = 'New Lead' AND 
	lsh2.status = 'Qualified Candidate' AND 
	lsh1.status_date <=  DATEADD(DAY, -1, lsh2.status_date) AND 
	lsh1.status_date > DATEADD(DAY, -7, lsh2.status_date);


-- approach #2
WITH cte1 AS (
	SELECT
		lead_id,
		MIN(CASE status WHEN 'New Lead' THEN status_date END) AS new_status_date,
		MIN(CASE status WHEN 'Qualified Candidate' THEN status_date END) AS qualified_status_date
	FROM lead_status_history
	GROUP BY lead_id
)
SELECT
	lead_id,
	new_status_date,
	qualified_status_date,
	DATEDIFF(DAY, new_status_date, qualified_status_date) AS days_to_convert
FROM cte1
WHERE new_status_date IS NOT NULL AND
	qualified_status_date IS NOT NULL AND
	new_status_date <=  DATEADD(DAY, -1, qualified_status_date) AND 
	new_status_date > DATEADD(DAY, -7, qualified_status_date);