USE sql_challenges;

DROP TABLE IF EXISTS support_tickets;

CREATE TABLE support_tickets (
  ticket_id INT,
  user_id INT,
  created_at DATETIME,
  responded_at DATETIME
);

INSERT INTO support_tickets (ticket_id, user_id, created_at, responded_at) VALUES
(101, 1, '2023-07-01 09:00:00', '2023-07-01 12:00:00'),
(102, 2, '2023-07-01 10:00:00', '2023-07-03 11:00:00'),
(103, 1, '2023-07-02 08:00:00', '2023-07-02 08:30:00'),
(104, 3, '2023-07-04 14:00:00', '2023-07-06 15:00:00');

SELECT * FROM support_tickets;

SELECT
	ticket_id,
	user_id,
	created_at,
	responded_at,
	DATEDIFF(HOUR, created_at, responded_at) AS delay_hours
FROM support_tickets
WHERE DATEDIFF(HOUR, created_at, responded_at) > 24