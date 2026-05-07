USE sql_challenges;

-- problem scenario retrieved from https://www.youtube.com/watch?v=_AGdg85ENBE

DROP TABLE IF EXISTS Users;
CREATE TABLE Users(
	user_id INT,
	email VARCHAR(255)
);

INSERT INTO Users(user_id, email)
VALUES
	(1, 'alice@example.com'),
	(2, 'bob@example.net'),
	(2, 'bob@differentdomain.com'),
	(3, 'charlie@example.com'),
	(4, 'dave@anotherdomain.com'),
	(5, 'eve@example.com'),
	(6, 'frank@example.org'),
	(7, 'grace@anotherdomain.com'),
	(8, 'heidi@anotherdomain.com'),
	(9, 'ivan@example.com'),
	(10, 'judy@example.net'),
	(11, 'lisa@example.com'),
	(11, 'lisa@randomdomain.com'),
	(12, 'mike@example.net'),
	(13, 'nina@randomdomain.com'),
	(14, 'oliver@anotherdomain.com'),
	(15, 'paul@example.com');

SELECT * FROM Users;

-- Extract the domain from the email addresses
--  - Count the number of unique domains
--  - Find the top 3 most common domains
SELECT COUNT(*) AS number_of_unique_domains
FROM (
	SELECT
		RIGHT(email, LEN(email) - CHARINDEX('@', email)) AS email_domain,
		COUNT(*) AS total_users
	FROM Users
	GROUP BY RIGHT(email, LEN(email) - CHARINDEX('@', email))
) AS t1;

SELECT TOP(3)
	email_domain AS top_3_email_domains
FROM (
	SELECT
		RIGHT(email, LEN(email) - CHARINDEX('@', email)) AS email_domain,
		COUNT(*) AS total_users
	FROM Users
	GROUP BY RIGHT(email, LEN(email) - CHARINDEX('@', email))
) AS t1
ORDER BY total_users DESC;


-- Identity users who are using multiple email addresses with different domains
SELECT
	user_id,
	JSON_ARRAYAGG(email_domain) AS email_domains
FROM (
	SELECT DISTINCT
		user_id,
		RIGHT(email, LEN(email) - CHARINDEX('@', email)) AS email_domain
	FROM Users
) AS t1
GROUP BY user_id
HAVING COUNT(*) > 1;

