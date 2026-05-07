USE sql_challenges;

DROP TABLE IF EXISTS call_details;

CREATE TABLE call_details  (
	call_type VARCHAR(10),
	call_number VARCHAR(12),
	call_duration INT
);

INSERT INTO call_details(call_type, call_number, call_duration)
VALUES
	('OUT', '181868', 13),
	('OUT', '2159010', 8),
	('OUT', '2159010', 178),
	('SMS', '4153810', 1),
	('OUT', '2159010', 152),
	('OUT', '9140152', 18),
	('SMS', '4162672', 1),
	('SMS', '9168204', 1),
	('OUT', '9168204', 576),
	('INC', '2159010', 5),
	('INC', '2159010', 4),
	('SMS', '2159010', 1),
	('SMS', '4535614', 1),
	('OUT', '181868', 20),
	('INC', '181868', 54),
	('INC', '218748', 20),
	('INC', '2159010', 9),
	('INC', '197432', 66),
	('SMS', '2159010', 1),
	('SMS', '4535614', 1);

SELECT * FROM call_details;

SELECT call_number
FROM call_details
GROUP BY call_number
HAVING SUM(CASE call_type WHEN 'OUT' THEN call_duration END) > SUM(CASE call_type WHEN 'INC' THEN call_duration END);