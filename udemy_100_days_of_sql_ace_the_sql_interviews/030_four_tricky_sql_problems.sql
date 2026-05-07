USE sql_challenges;

DROP TABLE IF EXISTS students;

CREATE TABLE students (
	student_id INT,
	student_name VARCHAR(255),
	"subject" VARCHAR(255),
	marks INT,
	test_id INT,
	test_date DATE
);


INSERT INTO students(student_id, student_name, "subject", marks, test_id, test_date)
VALUES 
	(2, 'Max Ruin', 'Subject1', 63, 1, '2022-01-02'),
	(3, 'Arnold', 'Subject1', 95, 1, '2022-01-02'),
	(4, 'Krish Star', 'Subject1', 61, 1, '2022-01-02'),
	(5, 'John Mike', 'Subject1', 91, 1, '2022-01-02'),
	(4, 'Krish Star', 'Subject2', 71, 1, '2022-01-02'),
	(3, 'Arnold', 'Subject2', 32, 1, '2022-01-02'),
	(5, 'John Mike', 'Subject2', 61, 2, '2022-11-02'),
	(1, 'John Deo', 'Subject2', 60, 1, '2022-01-02'),
	(2, 'Max Ruin', 'Subject2', 84, 1, '2022-01-02'),
	(2, 'Max Ruin', 'Subject3', 29, 3, '2022-01-03'),
	(5, 'John Mike', 'Subject3', 98, 2, '2022-11-02');

SELECT * FROM students;


-- Return the list of students who scored above the average marks in their respective subject

-- approach #1
SELECT
	s.*,
	t.avg_mark
FROM students AS s
INNER JOIN (
	SELECT
		"subject",
		AVG(marks) AS avg_mark
	FROM students
	GROUP BY "subject"
) AS t
ON s."subject" = t."subject" AND s.marks > t.avg_mark;


-- approach #2
SELECT *
FROM (
	SELECT
		*,
		AVG(marks) OVER(PARTITION BY "subject") AS avg_mark
	FROM students
) AS t1
WHERE marks > avg_mark;


-- Find the percentage of students who scored more than 90 marks in at least one subject.
-- approach #1
SELECT
	(COUNT(t2.student_id) * 100.0) / COUNT(*) AS "percentage"
FROM (
	SELECT DISTINCT student_id
	FROM students
) AS t1
LEFT JOIN (
	SELECT DISTINCT student_id
	FROM students
	WHERE marks > 90
) t2
ON t1.student_id = t2.student_id;

-- approach #2
SELECT
	(COUNT(DISTINCT CASE WHEN marks > 90 THEN student_id END) * 100.0) / COUNT(DISTINCT student_id) AS "percentage"
FROM students;


-- For each subject, display the second highest and second lowest marks.

-- approach #1
SELECT
	"subject",
	MAX(CASE rank_by_marks_asc WHEN 2 THEN marks END) AS second_lowest,
	MAX(CASE rank_by_marks_desc WHEN 2 THEN marks END) AS second_highest
FROM (
	SELECT
		*,
		DENSE_RANK() OVER(PARTITION BY "subject" ORDER BY marks ASC) AS rank_by_marks_asc,
		DENSE_RANK() OVER(PARTITION BY "subject" ORDER BY marks DESC) AS rank_by_marks_desc
	FROM students
) AS t1
GROUP BY "subject";


-- approach #2
WITH cte1 AS (
	SELECT
		s1."subject",
		MAX(s1.marks) AS second_highest_mark
	FROM students AS s1
	INNER JOIN (
		SELECT 
		"subject",
		MAX(marks) AS highest_mark
		FROM students
		GROUP BY "subject"
	) AS s2
	ON s1."subject" = s2."subject" AND s1.marks < s2.highest_mark
	GROUP BY s1."subject"
), 
	cte2 AS (
	SELECT
		s1."subject",
		MIN(s1.marks) AS second_lowest_mark
	FROM students AS s1
	WHERE marks > (
		SELECT MIN(marks) AS lowest_mark
		FROM students
		WHERE s1."subject" = "subject"
	)
	GROUP BY s1."subject"
)
SELECT
	s."subject",
	c1.second_highest_mark,
	c2.second_lowest_mark
FROM (
	SELECT DISTINCT "subject" FROM students
)AS s
LEFT JOIN cte1 AS c1
ON s."subject" = c1."subject"
LEFT JOIN cte2 AS c2
ON s."subject" = c2."subject";



-- For each student and test, determine whether their marks increased or decreased compared to the previous test.
SELECT
	*,
	CASE
		WHEN marks > previous_mark_by_student THEN 'inc'
		WHEN marks < previous_mark_by_student THEN 'dec'
		WHEN marks = previous_mark_by_student THEN 'same'
	END AS comparison_with_previous_mark
FROM (
	SELECT
		*,
		LAG(marks, 1, NULL) OVER(PARTITION BY student_id ORDER BY test_date ASC, "subject" ASC) previous_mark_by_student
		-- NOTE: "subject" is used in the ORDER BY clause in the window function to break ties so that it is consistent with the course solution's output image
	FROM students
) AS t1;

