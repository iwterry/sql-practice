USE sql_challenges;


DROP TABLE IF EXISTS student_attendance_summary;

CREATE TABLE student_attendance_summary (
  student_id INT,
  Jan INT,
  Feb INT,
  Mar INT
);

INSERT INTO student_attendance_summary (student_id, Jan, Feb, Mar) VALUES
(1, 20, 18, 21),
(2, 22, 19, 20),
(3, 19, 17, 22);

SELECT * FROM student_attendance_summary;

-- approach #1
SELECT student_id, 'Jan' AS "month", Jan AS days_present
FROM student_attendance_summary
UNION ALL
SELECT student_id, 'Feb' AS "month", Feb
FROM student_attendance_summary
UNION ALL
SELECT student_id, 'Mar' AS "month", Mar
FROM student_attendance_summary
ORDER BY student_id;


-- approach #2
SELECT
	student_attendance_summary.student_id,
	t1."month",
	CASE t1."month"
		WHEN 'Jan' THEN Jan
		WHEN 'Feb' THEN Feb
		WHEN 'Mar' THEN Mar
		ELSE 'ERROR'
	END AS days_present
FROM student_attendance_summary
CROSS JOIN (VALUES ('Jan'), ('Feb'), ('Mar')) AS t1("month");


-- approach #3
SELECT
	student_id,
	"month",
	days_present
FROM student_attendance_summary
UNPIVOT (
	days_present FOR "month" IN (Jan, Feb, Mar)
) AS u1;