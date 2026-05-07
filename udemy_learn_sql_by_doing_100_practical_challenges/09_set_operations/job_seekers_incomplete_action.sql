USE sql_challenges;


DROP TABLE IF EXISTS job_view;
DROP TABLE IF EXISTS job_apply;

CREATE TABLE job_view (
  user_id INT,
  action_date DATE
);

CREATE TABLE job_apply (
  user_id INT,
  action_date DATE
);

INSERT INTO job_view VALUES
(101, '2024-06-01'),
(102, '2024-06-02'),
(103, '2024-06-05'),
(104, '2024-06-10');

INSERT INTO job_apply VALUES
(102, '2024-06-03'),
(103, '2024-06-06'),
(105, '2024-06-07');

SELECT * FROM job_apply;
SELECT * FROM job_view;

-- approach #1
SELECT 
	user_id,
	MAX(action_date) action_date, -- MIN also works, because only looking for users with one record each, it does not matter between MIN and MAX
	MAX("action") AS action  -- MIN also works; because only looking for users with one record each, it does not matter between MIN and MAX
FROM (
	SELECT user_id, action_date, 'A' AS "action" FROM job_view
	UNION ALL
	SELECT user_id, action_date, 'B' FROM job_apply
) AS t1
GROUP BY user_id
HAVING COUNT(*) = 1


-- approach #2
( -- get info for users that viewed but did not apply
	SELECT
		user_id,
		action_date,
		'A' AS "action"
	FROM job_view
	WHERE user_id IN (SELECT user_id FROM job_view EXCEPT SELECT  user_id FROM job_apply)
)
UNION ALL -- combine the info
( -- get info for users that applied but did not view
	SELECT
		user_id,
		action_date,
		'B' AS "action"
	FROM job_apply
	WHERE user_id IN (SELECT user_id FROM job_apply EXCEPT SELECT user_id FROM job_view)
);


-- approach #3
WITH cte1 AS ( -- users that both applied and viewed
	SELECT user_id FROM job_view INTERSECT SELECT user_id FROM job_apply
)
( -- get info for users that viewed but did not apply
	SELECT
		user_id,
		action_date,
		'A' AS "action"
	FROM job_view
	WHERE user_id NOT IN (SELECT user_id FROM cte1)
)
UNION ALL -- combine the info
( -- get info for users that applied but did not view
	SELECT
		user_id,
		action_date,
		'B' AS "action"
	FROM job_apply
	WHERE user_id NOT IN (SELECT user_id FROM cte1)
);