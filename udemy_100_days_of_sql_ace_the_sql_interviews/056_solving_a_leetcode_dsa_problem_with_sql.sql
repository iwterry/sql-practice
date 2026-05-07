USE sql_challenges;

DROP TABLE IF EXISTS travel_data;

CREATE TABLE travel_data (
    customer VARCHAR(10),
    start_loc VARCHAR(50),
    end_loc VARCHAR(50)
);

INSERT INTO travel_data (customer, start_loc, end_loc)
VALUES
    ('c1', 'New York', 'Lima'),
    ('c1', 'London', 'New York'),
    ('c1', 'Lima', 'Sao Paulo'),
    ('c1', 'Sao Paulo', 'New Delhi'),
    ('c2', 'Mumbai', 'Hyderabad'),
    ('c2', 'Surat', 'Pune'),
    ('c2', 'Hyderabad', 'Surat'),
    ('c3', 'Kochi', 'Kurnool'),
    ('c3', 'Lucknow', 'Agra'),
    ('c3', 'Agra', 'Jaipur'),
    ('c3', 'Jaipur', 'Kochi');

SELECT * FROM travel_data;

-- approach #1
SELECT
    COALESCE(t1.customer, t2.customer) AS customer,
    MIN(start_loc) AS starting_location, -- MAX would work too
    MIN(end_loc) AS ending_location -- MAX would work too
FROM (
    SELECT
        customer,
        start_loc
    FROM travel_data
) AS t1
FULL JOIN (
    SELECT
        customer,
        end_loc
    FROM travel_data
) AS t2
ON t1.customer = t2.customer AND t1.start_loc = t2.end_loc
WHERE t1.customer IS NULL OR t2.customer IS NULL
GROUP BY COALESCE(t1.customer, t2.customer);

-- approach #2
SELECT
    t1.customer,
    MIN(CASE WHEN t3.customer IS NULL THEN t1.start_loc END) AS starting_location, -- MAX works here too
    MIN(CASE WHEN t2.customer IS NULL THEN t1.end_loc END) AS ending_location -- MAX works here too
FROM (
    SELECT
        customer,
        start_loc,
        end_loc
    FROM travel_data
) AS t1
LEFT JOIN (
    SELECT
        customer,
        start_loc
    FROM travel_data
) AS t2
ON t1.customer = t2.customer AND t1.end_loc = t2.start_loc
LEFT JOIN (
    SELECT
        customer,
        end_loc
    FROM travel_data
) AS t3
ON t1.customer = t3.customer AND t1.start_loc = t3.end_loc
GROUP BY t1.customer;


-- approach #3
SELECT
    customer,
    MIN(CASE loc_type WHEN 'starting' THEN loc END) AS starting_location, -- MAX would work too
    MIN(CASE loc_type WHEN 'ending' THEN loc END) AS ending_location -- MAX would work too
FROM (
    SELECT
        *,
       COUNT(*) OVER(PARTITION BY loc) AS num_occurrences
    FROM (
        SELECT
            customer,
            start_loc AS loc,
            'starting' AS loc_type
        FROM travel_data

        UNION ALL

        SELECT
            customer,
            end_loc AS loc,
            'ending' AS loc_type
        FROM travel_data
    ) AS t1
) AS t2
WHERE num_occurrences = 1
GROUP BY customer;