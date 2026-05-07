USE sql_challenges;

DROP TABLE IF EXISTS exams;
DROP TABLE IF EXISTS students;

CREATE TABLE students (
	student_id INT,
	student_name VARCHAR(20)
);

CREATE TABLE exams (
	exam_id INT,
	student_id INT,
	score INT
);


INSERT INTO students(student_id, student_name)
VALUES
	(1, 'Daniel'),
	(2, 'Jade'),
	(3, 'Stella'),
	(4, 'Jonathan'),
	(5, 'Will');

INSERT INTO exams(exam_id, student_id, score)
VALUES
	(10, 1, 70),
	(10, 2, 80),
	(10, 3, 90),
	(20, 1, 80),
	(30, 1, 70),
	(30, 3, 80),
	(30, 4, 90),
	(40, 1, 60),
	(40, 2, 70),
	(40, 4, 80);


SELECT * FROM students;
SELECT * FROM exams;

-- approach #1
SELECT DISTINCT student_id
FROM exams

EXCEPT

SELECT DISTINCT student_id	
FROM (
	SELECT
		*,
		DENSE_RANK() OVER(PARTITION BY exam_id ORDER BY score DESC) AS rank_by_highest_score_on_exam,
		DENSE_RANK() OVER(PARTITION BY exam_id ORDER BY score ASC) AS rank_by_lowest_score_on_exam
	FROM exams
) AS t1
WHERE rank_by_highest_score_on_exam = 1 OR rank_by_lowest_score_on_exam = 1;


-- approach #2
WITH cte1 AS (
	SELECT
		exam_id,
		MAX(score) AS max_exam_score,
		MIN(score) AS min_exam_score
	FROM exams
	GROUP BY exam_id
)
SELECT DISTINCT e.student_id
FROM exams AS e
INNER JOIN cte1
ON e.exam_id = cte1.exam_id
GROUP BY student_id
HAVING COUNT(CASE WHEN e.score BETWEEN cte1.min_exam_score + 1 AND cte1.max_exam_score - 1 THEN 1 END) = COUNT(*);


-- approach #3
WITH cte1 AS (
	SELECT
		exam_id,
		MAX(score) AS max_exam_score,
		MIN(score) AS min_exam_score
	FROM exams
	GROUP BY exam_id
)
SELECT e.student_id
FROM exams AS e
INNER JOIN cte1
ON e.exam_id = cte1.exam_id
GROUP BY e.student_id
HAVING COUNT(CASE WHEN e.score IN (cte1.max_exam_score, cte1.min_exam_score) THEN 1 END) = 0;