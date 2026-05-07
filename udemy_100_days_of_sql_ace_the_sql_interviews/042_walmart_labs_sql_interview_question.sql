USE sql_challenges;

DROP TABLE IF EXISTS phonelog;

CREATE TABLE phonelog (
    caller_id int, 
    recipient_id int,
    date_called datetime
);

INSERT INTO phonelog(caller_id, recipient_id, date_called)
VALUES
    (1, 2, '2019-01-01 09:00:00.000'),
    (1, 3, '2019-01-01 17:00:00.000'),
    (1, 4, '2019-01-01 23:00:00.000'),
    (2, 5, '2019-07-05 09:00:00.000'),
    (2, 3, '2019-07-05 17:00:00.000'),
    (2, 3, '2019-07-05 17:20:00.000'),
    (2, 5, '2019-07-05 23:00:00.000'),
    (2, 3, '2019-08-01 09:00:00.000'),
    (2, 3, '2019-08-01 17:00:00.000'),
    (2, 5, '2019-08-01 19:30:00.000'),
    (2, 4, '2019-08-02 09:00:00.000'),
    (2, 5, '2019-08-02 10:00:00.000'),
    (2, 5, '2019-08-02 10:45:00.000'),
    (2, 4, '2019-08-02 11:00:00.000');

SELECT * FROM phonelog;

-- approach #1
WITH cte1 AS (-- sender first call details for a given day
    SELECT
        caller_id,
        recipient_id,
        date_called AS first_call,
        called_date
    FROM (
        SELECT
            *,
            CAST(date_called AS DATE) AS called_date,
            ROW_NUMBER() OVER(PARTITION BY caller_id, CAST(date_called AS DATE) ORDER BY date_called ASC) AS row_num        FROM phonelog
    ) AS t1
    WHERE row_num = 1
),
cte2 AS ( -- sender's last call details for a given day
    SELECT
        caller_id,
        recipient_id,
        date_called AS last_call,
        called_date
    FROM (
        SELECT
            *,
            CAST(date_called AS DATE) AS called_date,
            ROW_NUMBER() OVER(PARTITION BY caller_id, CAST(date_called AS DATE) ORDER BY date_called DESC) AS row_num
        FROM phonelog
    ) AS t1
    WHERE row_num = 1
)    
SELECT
    cte1.caller_id,
    cte1.called_date,
    cte1.first_call,
    cte2.last_call,
    cte1.recipient_id
FROM cte1
INNER JOIN cte2
ON cte1.caller_id = cte2.caller_id AND
    cte1.called_date = cte2.called_date AND
    cte1.recipient_id = cte2.recipient_id;


-- approach #2    
SELECT
    caller_id,
    called_date,
    MIN(date_called) AS first_call,
    MAX(date_called) AS last_call,
    MIN(recipient_id) AS recepient_id -- since there should only be one recepient_id, either MIN or MAX will work here
FROM (
    SELECT
        *,
        CAST(date_called AS DATE) AS called_date,
        ROW_NUMBER() OVER(PARTITION BY caller_id, CAST(date_called AS DATE) ORDER BY date_called DESC) AS call_num_by_sender_for_the_date,
        COUNT(*) OVER(PARTITION BY caller_id, CAST(date_called AS DATE)) AS total_calls_for_the_date_by_sender
    FROM phonelog
) AS t1
WHERE total_calls_for_the_date_by_sender > 1 /* sender should make more than one call the date */ AND
        (call_num_by_sender_for_the_date = 1 OR call_num_by_sender_for_the_date = total_calls_for_the_date_by_sender)
        -- only care about the first and last call by the sender on the date
GROUP BY caller_id, called_date
HAVING COUNT(DISTINCT recipient_id) = 1; -- only care about first and last call having the same sender


-- approach #3

SELECT
    t1.*,
    pl1.recipient_id
FROM (
    SELECT
        caller_id,
        CAST(date_called AS DATE) AS called_date,
        MIN(date_called) AS first_call,
        MAX(date_called) AS last_call
    FROM phonelog
    GROUP BY caller_id, CAST(date_called AS DATE)
    HAVING COUNT(*) > 1
) AS t1
INNER JOIN phonelog AS pl1
ON t1.caller_id = pl1.caller_id AND t1.first_call = pl1.date_called
INNER JOIN phonelog AS pl2
ON t1.caller_id = pl2.caller_id AND t1.last_call = pl2.date_called
WHERE pl1.recipient_id = pl2.recipient_id;