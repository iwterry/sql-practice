USE sql_challenges;


DROP TABLE IF EXISTS user_posts;

CREATE TABLE user_posts (
  user_id INT,
  post_date DATE
);

INSERT INTO user_posts (user_id, post_date) VALUES
(1, '2024-06-01'),
(1, '2024-06-02'),
(1, '2024-06-03'),
(1, '2024-06-05'),
(1, '2024-06-06'),
(1, '2024-06-07'),
(1, '2024-06-08'),
(1, '2024-06-10'),
(2, '2024-06-10'),
(2, '2024-06-11'),
(2, '2024-06-12'),
(2, '2024-06-13'),
(2, '2024-06-14'),
(2, '2024-06-20'),
(2, '2024-06-21'),
(2, '2024-06-22'),
(3, '2024-06-15'),
(3, '2024-06-16'),
(3, '2024-06-17'),
(3, '2024-06-18'),
(3, '2024-06-21'),
(3, '2024-06-22'),
(3, '2024-06-23'),
(3, '2024-06-24'),
(3, '2024-06-25'),
(4, '2024-06-01'),
(4, '2024-06-03'),
(4, '2024-06-04');

SELECT * FROM user_posts;

-- approach #1
WITH cte1 AS (
	SELECT
		user_id,
		post_date,
		LAG(DATEADD(DAY, 1, post_date)) OVER(ORDER BY user_id, post_date) AS prev_calendar_date
	FROM user_posts
),
	cte2 AS (
	SELECT
		*,
		CASE post_date WHEN prev_calendar_date THEN 1 ELSE 0 END AS has_streak
	FROM cte1
), cte3 AS (
	SELECT
		*,
		MAX(CASE has_streak WHEN 0 THEN post_date END) OVER (PARTITION BY user_id ORDER BY post_date) AS group_date -- a way to group different streaks into different groups
		-- all the days in a particular streak will belong to the same group
		-- NOTE: this is a rolling max
	FROM cte2
),
cte4 AS (
	SELECT
		user_id,
		group_date,
		MIN(post_date) AS start_of_streak,
		MAX(post_date) AS end_of_streak,
		COUNT(*) AS num_days_in_streak,
		ROW_NUMBER() OVER(PARTITION BY user_id ORDER BY COUNT(*) DESC) AS row_num
	FROM cte3
	GROUP BY user_id, group_date
	HAVING COUNT(*) >= 3
)
SELECT
	user_id,
	start_of_streak,
	end_of_streak,
	num_days_in_streak
FROM cte4
WHERE row_num = 1;


-- approach #2
WITH cte1 AS (
	SELECT
		user_id,
		post_date,
		LAG(DATEADD(DAY, 1, post_date)) OVER(ORDER BY user_id, post_date) AS next_calendar_date
	FROM user_posts
),
	cte2 AS (
	SELECT
		user_id,
		post_date,
		SUM(CASE post_date WHEN next_calendar_date THEN 0 ELSE 1 END) OVER(PARTITION BY user_id ORDER BY post_date) AS user_post_streak_id -- essentially a way to put different streaks into different groups
			-- a new streak begins with next_calendar_date != post_date and a streak continues when next_calendar_date = post_date
			-- NOTE: this is a rolling sum
	FROM cte1
),
	cte3 AS (
	SELECT 
		user_id,
		user_post_streak_id,
		MIN(post_date) AS start_of_streak,
		MAX(post_date) AS end_of_streak,
		COUNT(*) AS num_days_in_streak,
		ROW_NUMBER() OVER(PARTITION BY user_id ORDER BY COUNT(*) DESC) AS row_num -- will be used to help get the user streak consisting of the most days 
	FROM cte2
	GROUP BY user_id, user_post_streak_id
	HAVING COUNT(*) >= 3
)
SELECT
	user_id,
	start_of_streak,
	end_of_streak,
	num_days_in_streak
FROM cte3
WHERE row_num = 1;


-- approach #3 


WITH  cte1 AS (
  SELECT
    user_id,
    post_date,
    ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY post_date) AS row_num1
	-- ordering the row numbers by post_date and having the numbers increment by one will be
	--   useful to help group days belonging to the same steak together and seperating different streaks from each other
  FROM user_posts
),
cte2 AS (
	SELECT
		user_id,
		post_date,
		DATEADD(DAY, -row_num1, post_date) AS streak_group_id -- groups different streaks into different groups
	FROM cte1
		-- how does this work?
		--  - let's assume the following:
		--    - row_a has date_a, row_b has date_b, and row_c has date_c and the rows belong to same streak
		--      with date_a + 2 equals date_c + 1 equals date_c
		--    - the rows are consecutively ordered and that row_a has row_num_a, row_b has row_num_b, and row_c has row_num_c
		--      and row_num_a + 2 equals row_num_b + 1 equals row_num_c
		--  - by subtracting the row numbers from the posting dates, we get
		--    date_a - row_num_a equals date_b - row_num_b equals date_c - row_num_c
		--  - different streaks will have different differences between the dates and the row numbers compared to another streak, 
		--    but the days in the same streak will have the same difference between dates and row numbers as any other day in that same streak
),
	cte3 AS (
	SELECT 
		user_id,
		streak_group_id,
		MIN(post_date) AS start_of_streak,
		MAX(post_date) AS end_of_streak,
		COUNT(*) AS num_days_in_streak,
		ROW_NUMBER() OVER(PARTITION BY user_id ORDER BY COUNT(*) DESC) AS row_num -- will be used to help get the user streak consisting of the most days 
	FROM cte2
	GROUP BY user_id, streak_group_id
	HAVING COUNT(*) >= 3
)
SELECT
	user_id,
	start_of_streak,
	end_of_streak,
	num_days_in_streak
FROM cte3
WHERE row_num = 1;