USE sql_challenges;


DROP TABLE IF EXISTS support_tickets;

CREATE TABLE support_tickets (
  ticket_id INT,
  status    VARCHAR(20)   -- 'raised' or 'resolved'
);

INSERT INTO support_tickets VALUES
(1, 'raised'),
(2, 'resolved'),
(3, 'raised'),
(4, 'raised'),
(5, 'resolved'),
(6, 'resolved');

SELECT * FROM support_tickets;

SELECT
	SUM(CASE status WHEN 'raised' THEN 1 ELSE 0 END) AS total_raised,
	SUM(CASE status WHEN 'resolved' THEN 1 ELSE 0 END) AS total_resolved,
	COALESCE( -- choosing to show 'N/A' when no tickets are raised 
		FORMAT(
			SUM(CASE status WHEN 'resolved' THEN 1.0 ELSE 0.0 END) / NULLIF(SUM(CASE status WHEN 'raised' THEN 1 ELSE 0 END), 0),
			'F2'
		),
		'N/A'
	) AS resolution_ratio
FROM support_tickets;