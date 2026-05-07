USE sql_challenges;


DROP TABLE IF EXISTS subscriptions;

CREATE TABLE subscriptions (
  sub_id INT,
  user_id INT,
  "start_date" DATE,
  end_date DATE
);

INSERT INTO subscriptions (sub_id, user_id, "start_date", end_date) VALUES
(1, 101, '2024-01-01', '2024-03-01'),
(2, 101, '2024-02-20', '2024-04-20'),
(3, 101, '2024-04-10', '2024-06-25'), 
(4, 102, '2024-03-01', '2024-04-01'),
(5, 102, '2024-03-20', '2024-06-01'), 
(6, 102, '2024-03-15', '2024-03-25');

SELECT * FROM subscriptions;

WITH cte1 AS (
	SELECT
		s1.user_id,
		s1.sub_id AS sub_id_1,
		s2.sub_id AS sub_id_2,
		s2.start_date AS overlap_start,
		ROW_NUMBER() OVER(PARTITION BY s1.user_id ORDER BY s1.start_date, s2.start_date) AS row_num
	FROM subscriptions AS s1
	INNER JOIN subscriptions AS s2
	ON s1.user_id = s2.user_id
	WHERE s1.sub_id <> s2.sub_id AND
		(s2.start_date > s1.start_date AND s2.start_date < s1.end_date)
)
SELECT
	user_id,
	sub_id_1,
	sub_id_2,
	overlap_start
FROM cte1
WHERE row_num = 1;
