USE sql_challenges;


DROP TABLE IF EXISTS users;

CREATE TABLE users (
  user_id INT,
  email_raw VARCHAR(100)
);

INSERT INTO users (user_id, email_raw) VALUES
(1, ' Alice@GMAIL.com  '),
(2, 'BOB@YAHOO.COM'),
(3, '   charan@outlook.com'),
(4, 'Deepak@Zoho.com  ');

SELECT * FROM users;

SELECT
	user_id,
	LOWER(TRIM(email_raw)) AS clean_email
FROM users;