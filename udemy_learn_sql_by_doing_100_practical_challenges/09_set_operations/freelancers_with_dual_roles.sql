USE sql_challenges;


DROP TABLE IF EXISTS clients;
DROP TABLE IF EXISTS freelancers;

CREATE TABLE clients (
  user_id INT,
  name VARCHAR(50)
);

CREATE TABLE freelancers (
  user_id INT,
  name VARCHAR(50)
);

INSERT INTO clients VALUES
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie'),
(4, 'David');

INSERT INTO freelancers VALUES
(3, 'Charlie'),
(4, 'David'),
(5, 'Eva');

SELECT * FROM clients;
SELECT * FROM freelancers;

-- approach #1
WITH cte1 AS (
	SELECT
		user_id,
		"name",
		CASE "role" WHEN 'client' THEN 1 ELSE 0 END AS is_client,
		CASE "role" WHEN 'freelancer' THEN 1 ELSE 0 END AS is_freelancer
	FROM (
		SELECT user_id, "name", 'client' AS "role"
		FROM clients
		UNION ALL
		SELECT user_id, "name", 'freelancer' AS "role"
		FROM freelancers
	) AS t1
),
	cte2 AS (
	SELECT
		user_id,
		"name",
		MAX(is_client) AS is_client,
		MAX(is_freelancer) AS is_freelancer
	FROM cte1
	GROUp BY user_id, "name"
)
SELECT
	user_id,
	"name",
	CASE
		WHEN is_client = 1 AND is_freelancer = 1
			THEN 'Both'
		WHEN is_client = 1
			THEN 'Client'
		WHEN is_freelancer = 1
			THEN 'Freelancer'
		ELSE 'ERROR' -- not needed but just felt that it is good practice
	END AS "role"
FROM cte2;


-- approach #2
WITH cte1 AS (
	SELECT
		user_id,
		"name",
		MAX("role") AS role_1,
		MIN("role") AS role_2
	FROM (
		SELECT user_id, "name", 'client' AS "role"
		FROM clients
		UNION ALL
		SELECT user_id, "name", 'freelancer' AS "role"
		FROM freelancers
	) AS t1
	GROUP BY user_id, "name"
)
SELECT
	user_id,
	"name",
	CASE
		WHEN role_1 = role_2 AND role_1 = 'freelancer'
			THEN 'Freelancer'
		WHEN role_1 = role_2 AND role_2 = 'client'
			THEN 'Client'
		WHEN role_1 = 'freelancer' AND role_2 = 'client'
			THEN 'Both'
		ELSE 'ERROR' -- not needed but just felt that it is good practice
	END AS "role"
FROM cte1;

-- approach #3
WITH cte1 AS (
	SELECT
		user_id,
		"name",
		STRING_AGG("role", ',') WITHIN GROUP(ORDER BY "role" ASC) AS roles
	FROM (
		SELECT user_id, "name", 'client' AS "role"
		FROM clients
		UNION ALL
		SELECT user_id, "name", 'freelancer' AS "role"
		FROM freelancers
	) AS t1
	GROUP BY user_id, "name"
)
SELECT
	user_id,
	"name",
	CASE roles
		WHEN 'client,freelancer'
			THEN 'Both'
		WHEN 'client'
			THEN 'Client'
		WHEN 'freelancer'
			THEN 'Freelancer'
		ELSE 'ERROR' -- not needed but just felt that it is good practice
	END AS "role"
FROM cte1;

-- approach #4
SELECT
	COALESCE(c.user_id, f.user_id) AS user_id,
	COALESCE(c."name", f."name") AS "name",
	CASE
		WHEN c.role = 'client' AND f.role = 'freelancer'
			THEN 'Both'
		WHEN c.role = 'client'
			THEN 'Client'
		WHEN f.role = 'freelancer'
			THEN 'Freelancer'
		ELSE 'ERROR' -- not needed but just felt that it is good practice
	END AS "role"
FROM (
	SELECT user_id, "name", 'client' AS "role"
	FROM clients
) AS c
FULL JOIN (
	SELECT user_id, "name", 'freelancer' AS "role"
	FROM freelancers
) AS f
ON c.user_id = f.user_id;

		


