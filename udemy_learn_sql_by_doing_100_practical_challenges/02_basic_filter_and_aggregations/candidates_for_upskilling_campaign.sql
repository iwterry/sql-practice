USE sql_challenges;


DROP TABLE IF EXISTS users;

CREATE TABLE users (
  user_id INT,
  industry VARCHAR(50),
  is_active BIT,
  experience_yrs INT,
  is_deleted BIT
);

INSERT INTO users (user_id, industry, is_active, experience_yrs, is_deleted) VALUES
(1, 'Tech', 'TRUE', 3, 'FALSE'),
(2, 'Retail', 'TRUE', 2, 'FALSE'),
(3, 'Finance', 'FALSE', 0, 'FALSE'),
(4, 'Tech', 'TRUE', 0, 'FALSE'),
(5, 'Finance', 'FALSE', 1, 'FALSE'),
(6, 'Tech', 'TRUE', 4, 'TRUE'),
(7, 'Legal', 'FALSE', 1, 'FALSE');

SELECT * FROM users;

WITH cte1 AS (
	SELECT *
	FROM users
	WHERE 
		(is_active = 'TRUE' AND industry IN ('Tech', 'Finance')) OR
		experience_yrs <= 1
),
	cte2 AS (
	SELECT *
	FROM users
	WHERE is_deleted <>  'TRUE'
)
SELECT
	user_id,
	industry
FROM (
	SELECT * FROM cte1 INTERSECT SELECT * FROM cte2
) AS t1;