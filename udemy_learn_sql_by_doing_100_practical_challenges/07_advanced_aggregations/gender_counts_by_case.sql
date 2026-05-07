USE sql_challenges;


DROP TABLE IF EXISTS users;

CREATE TABLE users (
  user_id INT,
  name    VARCHAR(100),
  gender  VARCHAR(50)
);

INSERT INTO users (user_id, name, gender) VALUES
(1, 'Alice', 'Female'),
(2, 'Bob', 'Male'),
(3, 'Charlie', ''),
(4, 'Daya', NULL),
(5, 'Eve', 'Female'),
(6, 'Frank', 'Male'),
(7, 'Gaurav', 'Other'),
(8, 'Hema', 'Prefer not to say');

SELECT * FROM users;

-- approach #1
SELECT
	COALESCE(NULLIF(TRIM(gender), ''), 'Unspecified') AS gender_group,
	COUNT(*) AS user_count
FROM users
GROUP BY COALESCE(NULLIF(TRIM(gender), ''), 'Unspecified');

-- approach #2
SELECT
	CASE WHEN gender IS NULL OR TRIM(gender) = '' THEN 'Unspecified' ELSE gender END AS gender_group ,
	COUNT(*) AS user_count
FROM users
GROUP BY CASE WHEN gender IS NULL OR TRIM(gender) = '' THEN 'Unspecified' ELSE gender END;


-- approach #3: deals with more scenarios than needed for this exercise challenge
WITH cte1 AS ( -- deals with NULLs, empty/blank spaces, trailing/preceding spaces, and casing differences (by lowercasing all letters)
	SELECT
		LOWER(COALESCE(
			NULLIF(TRIM(gender), ''), 
			'Unspecified'
		)) AS gender_fixed1
	FROM users
),
	cte2 AS ( 
	SELECT 
	
	CASE
		WHEN gender_fixed1 NOT IN ('male', 'female', 'other', 'prefer not to say', 'unspecified') -- deals with unexpected values
			THEN CONCAT('ERROR - Unknown gender value: ', gender_fixed1)
		ELSE -- capitalizes only the first letter
			CONCAT(
				UPPER(LEFT(gender_fixed1, 1)),
				SUBSTRING(gender_fixed1, 2, LEN(gender_fixed1))
			) 
	END AS gender_fixed2
	FROM cte1
)
SELECT
	gender_fixed2 AS gender_group,
	COUNT(*) AS user_count
FROM cte2
GROUP BY gender_fixed2;
