USE sql_challenges;


DROP TABLE IF EXISTS user_emails;


CREATE TABLE user_emails (
  user_id INT,
  email VARCHAR(100)
);

INSERT INTO user_emails (user_id, email) VALUES
(1, 'ravi.tcs@gmail.com'),
(2, 'PRAVEEN_K@rediffmail.com'),
(3, 'anita@company.org'),
(4, 'hello.world@yahoo.in'),
(5, 'guest.user123@demo.co.in');

SELECT * FROM user_emails;

SELECT
	user_id,
	LEFT(email, CHARINDEX('@', email) - 1) AS user_name
FROM user_emails;

SELECT
	user_id,
	REGEXP_REPLACE(email, '(.+)@.+', '\1') AS user_name
FROM user_emails;