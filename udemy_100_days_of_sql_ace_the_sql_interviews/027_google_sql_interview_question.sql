USE sql_challenges;

DROP TABLE IF EXISTS company_users;

CREATE TABLE company_users (
	company_id INT,
	"user_id" INT,
	"language" VARCHAR(20)
);

INSERT INTO company_users(company_id, "user_id", "language")
VALUES
	(1, 1, 'English'),
	(1, 1, 'German'),
	(1, 2, 'English'),
	(1, 3, 'German'),
	(1, 3, 'English'),
	(1, 4, 'English'),
	(2, 5, 'English'),
	(2, 5, 'German'),
	(2, 5, 'Spanish'),
	(2, 6, 'German'),
	(2, 6, 'Spanish'),
	(2, 7, 'English');

SELECT * FROM company_users;

-- approach #1
SELECT
	company_id,
	COUNT(*) AS num_of_users_speaking_english_and_german
FROM (
	SELECT
		company_id,
		"user_id"
	FROM company_users
	WHERE "language" IN ('English', 'German')
	GROUP BY company_id, "user_id"
	HAVING COUNT(DISTINCT "language") = 2
) AS t1
GROUP BY company_id
HAVING COUNT(*) > 1;


-- approach #2
SELECT
	company_id,
	COUNT(*) AS num_of_users_speaking_english_and_german
FROM (
	SELECT
		company_id,
		"user_id",
		COUNT(DISTINCT CASE WHEN "language" IN ('English', 'German') THEN "language" END) AS number_of_languages
	FROM company_users
	GROUP BY company_id, "user_id"
	HAVING COUNT(DISTINCT CASE WHEN "language" IN ('English', 'German') THEN "language" END) = 2
) AS t1
GROUP BY company_id
HAVING COUNT(*) > 1;


-- approach #3
SELECT
	company_id,
	COUNT(*) AS num_of_users_speaking_english_and_german
FROM (
	SELECT
		company_id,
		"user_id",
		MAX(CASE WHEN "language" IN ('English', 'German') THEN "language" END) AS german,
		MIN(CASE WHEN "language" IN ('English', 'German') THEN "language" END) AS english
	FROM company_users
	GROUP BY company_id, "user_id"
	HAVING MAX(CASE WHEN "language" IN ('English', 'German') THEN "language" END) = 'German' AND
			MIN(CASE WHEN "language" IN ('English', 'German') THEN "language" END) = 'English'
) AS t1
GROUP BY company_id
HAVING COUNT(*) > 1;


-- approach #4
SELECT
	company_id,
	COUNT(*) AS num_of_users_speaking_english_and_german
FROM (
	SELECT
		company_id,
		"user_id"
	FROM company_users
	WHERE "language" = 'English'

	INTERSECT

	SELECT
		company_id,
		"user_id"
	FROM company_users
	WHERE "language" = 'German'
) AS t1
GROUP BY company_id
HAVING COUNT(*) > 1;


-- approach #5
SELECT
	company_id,
	COUNT(*) AS num_of_users_speaking_english_and_german
FROM (
	SELECT
		t1.company_id,
		t1."user_id"
	FROM (
		SELECT
			company_id,
			"user_id"
		FROM company_users
		WHERE "language" = 'English'
	) AS t1
	INNER JOIN (
		SELECT
			company_id,
			"user_id"
		FROM company_users
		WHERE "language" = 'German'
	) AS t2
	ON t1.company_id = t2.company_id AND t1."user_id" = t2."user_id"
) AS t3
GROUP BY company_id
HAVING COUNT(*) > 1;