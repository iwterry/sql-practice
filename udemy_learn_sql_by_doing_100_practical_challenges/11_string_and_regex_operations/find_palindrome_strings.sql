USE sql_challenges;


DROP TABLE IF EXISTS blog_tags;

CREATE TABLE blog_tags (
  tag_id INT,
  tag_name VARCHAR(100)
);

INSERT INTO blog_tags (tag_id, tag_name) VALUES
(1, 'madam'),
(2, 'python'),
(3, 'noon'),
(4, 'datascience'),
(5, 'level'),
(6, 'analytics'),
(7, 'racecar');

SELECT * FROM blog_tags;

-- approach #1 - when comparisons are case insensitive due to the system and collation being used
SELECT
	tag_id,
	tag_name
FROM (
	SELECT
		tag_id,
		tag_name,
		CASE tag_name WHEN REVERSE(tag_name) THEN 'true' ELSE 'false' END AS is_palindrome
	FROM blog_tags
) AS t1
WHERE is_palindrome = 'true';

-- approach #2 - when comparisons are case sensitive due to the system and collation being used
-- this approach is more robust
SELECT
	tag_id,
	tag_name
FROM (
	SELECT
		tag_id,
		tag_name,
		CASE LOWER(tag_name) WHEN LOWER(REVERSE(tag_name)) THEN 'true' ELSE 'false' END AS is_palindrome
	FROM blog_tags
) AS t1
WHERE is_palindrome = 'true';