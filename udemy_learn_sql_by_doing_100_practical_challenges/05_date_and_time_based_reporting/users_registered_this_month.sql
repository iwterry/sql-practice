USE sql_challenges;


DROP TABLE IF EXISTS users;

CREATE TABLE users (
  user_id INT,
  signup_date DATE
);

INSERT INTO users (user_id, signup_date) VALUES
(1, '2023-09-01'),
(2, '2023-09-18'),
(3, '2023-08-22'),
(4, '2023-09-04'),
(5, '2022-09-10');

SELECT * FROM users;

SELECT user_id
FROM users
WHERE DATETRUNC(MONTH, signup_date) = DATETRUNC(MONTH, DATEFROMPARTS(2023, 9, 20)); -- assuming today's date is 2023-09-20