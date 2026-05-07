USE sql_challenges;

DROP TABLE IF EXISTS exams;

CREATE TABLE exams (
	student_id INT,
	"subject" VARCHAR(20),
	marks INT
);

INSERT INTO exams(student_id, "subject", marks)
VALUES
	(1, 'Chemistry', 91),
	(1, 'Physics', 91),
	(2, 'Chemistry', 80),
	(2, 'Physics', 90),
	(3, 'Chemistry', 80),
	(4, 'Chemistry', 71),
	(4, 'Physics', 54);

SELECT * FROM exams;


-- approach #1
SELECT student_id
FROM (
	SELECT
		student_id,
		MAX(CASE "subject" WHEN 'Chemistry' THEN marks END) AS chemistry_mark,
		MAX(CASE "subject" WHEN 'Physics' THEN marks END) AS physics_mark
	FROM exams
	GROUP BY student_id 
) AS t1
WHERE chemistry_mark = physics_mark;


-- approach #2
SELECT student_id
FROM (
	SELECT student_id, marks
	FROM exams
	WHERE "subject" = 'Chemistry'

	INTERSECT

	SELECT student_id, marks
	FROM exams
	WHERE "subject" = 'Physics'
) AS t1;


-- approach #3
SELECT t1.student_id
FROM (
	SELECT student_id, marks
	FROM exams
	WHERE "subject" = 'Chemistry'
) AS t1
INNER JOIN (
	SELECT student_id, marks
	FROM exams
	WHERE "subject" = 'Physics'
) AS t2
ON t1.student_id = t2.student_id AND t1.marks = t2.marks;



-- approach #4
SELECT student_id
FROM exams AS e
WHERE "subject" = 'Chemistry' AND EXISTS (
	SELECT 1
	FROM exams
	WHERE "subject" = 'Physics' AND marks = e.marks
);

-- approach #5
SELECT student_id
FROM (
	SELECT
		student_id,
		COUNT(DISTINCT "subject") AS num_of_distinct_relevant_subjects,
		COUNT(DISTINCT marks) AS num_of_distinct_marks
	FROM exams
	WHERE "subject" IN ('Physics', 'Chemistry') AND marks IS NOT NULL
	GROUP BY student_id
) AS t1
WHERE num_of_distinct_relevant_subjects = 2 AND num_of_distinct_marks = 1
