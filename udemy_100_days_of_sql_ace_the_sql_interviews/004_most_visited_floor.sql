USE sql_challenges;

DROP TABLE IF EXISTS entries;

CREATE TABLE entries ( 
    name VARCHAR(20),
    address VARCHAR(20),
    email VARCHAR(30),
    floor INT,
    resources VARCHAR(20)
);


insert into entries("name", "address", email, "floor", resources)
values 
    ('A','Bangalore','A@gmail.com',1,'CPU'),
    ('A','Bangalore','A1@gmail.com',1,'CPU'),
    ('A','Bangalore','A2@gmail.com',2,'DESKTOP'),
    ('B','Bangalore','B@gmail.com',2,'DESKTOP'),
    ('B','Bangalore','B1@gmail.com',2,'DESKTOP'),
    ('B','Bangalore','B2@gmail.com',1,'MONITOR');

select * from entries;

WITH cte1 AS (
    SELECT
        "name",
        COUNT(*) AS num_of_total_visits
    FROM entries
    GROUP BY "name"
),
    cte2 AS (
    SELECT
        "name",
        "floor" AS most_visited_floor
    FROM (
        SELECT
            "name",
            "floor",
            COUNT(*) AS num_of_visits,
            DENSE_RANK() OVER(PARTITION BY "name" ORDER BY COUNT(*) DESC) AS rank_by_num_visits
        FROM entries
        GROUP BY "name", "floor"
    ) AS t1
    WHERE rank_by_num_visits = 1
),
    cte3 AS (
    SELECT
        "name",
        JSON_ARRAYAGG(resources) AS distinct_resources
    FROM (SELECT DISTINCT "name", resources FROM entries) AS t1
    GROUP BY "name"
)
SELECT
    cte1."name",
    cte1.num_of_total_visits,
    cte2.most_visited_floor,
    cte3.distinct_resources
FROM cte1
INNER JOIN cte2
ON cte1.name = cte2.name
INNER JOIN cte3
ON cte1.name = cte3.name;