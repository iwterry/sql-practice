USE sql_challenges;


DROP TABLE IF EXISTS phonebook;

CREATE TABLE phonebook (
  user_id INT,
  raw_phone VARCHAR(50)
);

INSERT INTO phonebook (user_id, raw_phone) VALUES
(1, '+91-9876543210'),
(2, '98765 43210'),
(3, '91 9876543210'),
(4, '09876543210'),
(5, '98765-43210');

SELECT * FROM phonebook;

SELECT
	user_id,
	RIGHT(
		REGEXP_REPLACE(raw_phone, '[^0-9]', ''), -- remove all non-digits
		10  -- take the last 10 digits
	) AS clean_phone
FROM phonebook;