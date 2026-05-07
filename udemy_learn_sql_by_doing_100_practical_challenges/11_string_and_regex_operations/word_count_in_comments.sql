USE sql_challenges;


DROP TABLE IF EXISTS user_comments;

CREATE TABLE user_comments (
  comment_id INT,
  user_id INT,
  comment_text VARCHAR(255)
);

INSERT INTO user_comments (comment_id, user_id, comment_text) VALUES
(1, 101, 'Great product!'),
(2, 102, '    Excellent service and packaging.   '),
(3, 103, 'Ok'),
(4, 104, ''),
(5, 105, '    ');

SELECT * FROM user_comments;


SELECT 
	comment_id,
	REGEXP_COUNT(comment_text, '\w+') AS word_count
FROM user_comments;

SELECT 
	comment_id,
	REGEXP_COUNT(
		comment_text,
		'[^ ]+'
	) AS word_count
FROM user_comments;