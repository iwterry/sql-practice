USE sql_challenges;


DROP TABLE IF EXISTS ticket_status;

CREATE TABLE ticket_status (
  ticket_id INT,
  status VARCHAR(20),
  status_date DATE
);

INSERT INTO ticket_status (ticket_id, status, status_date) VALUES
(1, 'open', '2025-06-01'),
(2, 'resolved', '2025-06-01'),
(3, 'escalated', '2025-06-01'),
(4, 'resolved', '2025-06-02'),
(5, 'resolved', '2025-06-02'),
(6, 'open', '2025-06-02');

SELECT * FROM ticket_status;

SELECT
	status_date,
	COUNT(CASE status WHEN 'open' THEN 1 END) AS "open",
	COUNT(CASE status WHEN 'resolved' THEN 1 END) AS resolved,
	COUNT(CASE status WHEN 'escalated'THEN 1 END) AS escalated
FROM ticket_status
GROUP BY status_date;