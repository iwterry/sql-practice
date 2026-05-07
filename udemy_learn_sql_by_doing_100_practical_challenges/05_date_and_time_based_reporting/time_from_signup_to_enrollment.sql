USE sql_challenges;


DROP TABLE IF EXISTS course_enrollments;
DROP TABLE IF EXISTS learners;

CREATE TABLE learners (
  learner_id INT,
  signup_date DATE
);

CREATE TABLE course_enrollments (
  enroll_id INT,
  learner_id INT,
  enrollment_date DATE,
  course_name VARCHAR(100)
);

INSERT INTO learners (learner_id, signup_date) VALUES
(101, '2023-01-01'),
(102, '2023-01-02'),
(103, '2023-01-03'),
(104, '2023-01-05');

INSERT INTO course_enrollments (enroll_id, learner_id, enrollment_date, course_name) VALUES
(1, 101, '2023-01-03', 'SQL for Beginners'),
(2, 101, '2023-01-10', 'Python Bootcamp'),
(3, 102, '2023-01-05', 'Data Science 101'),
(4, 104, '2023-01-08', 'Web Dev Crash Course');

SELECT * FROM course_enrollments;
SELECT * FROM learners;

-- approach #1

WITH cte1 AS ( -- choosing to use the subquery approach 
	SELECT
		enroll_id,
		learner_id,
		enrollment_date,
		course_name
	FROM course_enrollments AS t1
	WHERE enrollment_date = ( 
		SELECT MIN(enrollment_date)
		FROM course_enrollments AS t2
		WHERE t1.learner_id = t2.learner_id
	)
)
SELECT
	l.learner_id,
	l.signup_date,
	cte1.enrollment_date AS first_enrollment_date,
	DATEDIFF(DAY, l.signup_date, cte1.enrollment_date) AS days_to_enroll
FROM learners AS l
LEFT JOIN cte1
ON l.learner_id = cte1.learner_id;


-- approach #2
WITH cte1 AS (
	SELECT
		learner_id,
		MIN(enrollment_date) AS first_enrollment_date
	FROM course_enrollments
	GROUP BY learner_id
)
SELECT
	l.learner_id,
	l.signup_date,
	cte1.first_enrollment_date,
	DATEDIFF(DAY, l.signup_date, cte1.first_enrollment_date) AS days_to_enroll
FROM learners AS l
LEFT JOIN cte1
ON l.learner_id = cte1.learner_id;