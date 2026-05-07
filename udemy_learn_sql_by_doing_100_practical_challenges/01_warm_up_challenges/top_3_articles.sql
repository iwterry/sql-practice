USE sql_challenges;


DROP TABLE IF EXISTS article_views;

-- Create article_views table
CREATE TABLE article_views (
  user_id INT,
  article_id INT,
  article_title VARCHAR(100),
  view_date DATE
);

-- Insert sample data
INSERT INTO article_views (user_id, article_id, article_title, view_date) VALUES
(1, 101, 'SQL Basics', '2025-06-01'),
(1, 102, 'Window Functions', '2025-06-02'),
(1, 101, 'SQL Basics', '2025-06-03'),
(1, 101, 'SQL Basics', '2025-06-04'),
(1, 102, 'Window Functions', '2025-06-05'),
(1, 103, 'Indexing 101', '2025-06-06'),
(1, 104, 'Transactions', '2025-06-07'),
(2, 105, 'Joins Demystified', '2025-06-01'),
(2, 106, 'Subqueries Explained', '2025-06-02'),
(2, 105, 'Joins Demystified', '2025-06-03'),
(2, 107, 'SQL Optimization', '2025-06-04'),
(2, 105, 'Joins Demystified', '2025-06-05');

SELECT * FROM article_views;


WITH cte1 AS (
	SELECT
		user_id,
		article_id,
		article_title,
		COUNT(*) AS "views",
		ROW_NUMBER() OVER(PARTITION BY user_id ORDER BY COUNT(*) DESC) AS "rank"
	FROM article_views
	GROUP BY user_id, article_id, article_title
)
SELECT
	user_id,
	article_title,
	"views"
FROM cte1
WHERE "rank" <= 3;