USE sql_challenges;

DROP TABLE IF EXISTS billings;
DROP TABLE IF EXISTS HoursWorked;


CREATE TABLE billings (
	emp_name VARCHAR(10),
	bill_date DATE,
	bill_rate INT
);

CREATE TABLE HoursWorked (
	emp_name VARCHAR(20),
	work_date DATE,
	bill_hrs INT
);


INSERT INTO billings(emp_name, bill_date, bill_rate)
VALUES
	('Sachin','01-JAN-1990',25),
	('Sehwag' ,'01-JAN-1989', 15),
	('Dhoni' ,'01-JAN-1989', 20),
	('Sachin' ,'05-Feb-1991', 30);

INSERT INTO HoursWorked(emp_name, work_date, bill_hrs)
VALUES
	('Sachin', '01-JUL-1990' ,3),
	('Sachin', '01-AUG-1990', 5),
	('Sehwag','01-JUL-1990', 2),
	('Sachin','01-JUL-1991', 4);

SELECT * FROM billings;
SELECT * FROM HoursWorked;

-- approach #1
SELECT
	emp_name,
	SUM(bill_rate * bill_hrs) AS total_amount
FROM (
	SELECT
		b.emp_name,
		b.bill_rate,
		hw.bill_hrs,
		b.bill_date,
		hw.work_date,
		ROW_NUMBER() OVER(PARTITION BY b.emp_name, hw.work_date ORDER BY DATEDIFF(DAY, b.bill_date, hw.work_date) ASC) AS rank_by_closeness_of_work_date_with_bill_date
	FROM billings AS b
	INNER JOIN HoursWorked AS hw
	ON b.emp_name = hw.emp_name AND b.bill_date <= hw.work_date
) AS t1
WHERE rank_by_closeness_of_work_date_with_bill_date = 1
GROUP BY emp_name;


-- approach #2
SELECT
	t1.emp_name,
	SUM(t1.bill_rate * t2.bill_hrs) AS total_amount 
FROM (
	SELECT
		emp_name,
		bill_date,
		bill_rate,
		LEAD(DATEADD(DAY, -1, bill_date), 1, NULL) OVER(PARTITION BY emp_name ORDER BY bill_date) AS bill_end_date
	FROM billings
) AS t1
INNER JOIN HoursWorked AS t2
ON t1.emp_name = t2.emp_name AND
	t2.work_date >= t1.bill_date AND 
	(t2.work_date <= t1.bill_end_date OR t1.bill_end_date IS NULL)
GROUP BY t1.emp_name;


-- approach #3
WITH cte1 AS (
	SELECT
		b.emp_name,
		b.bill_rate,
		hw.bill_hrs,
		b.bill_date,
		hw.work_date
	FROM billings AS b
	INNER JOIN HoursWorked AS hw
	ON b.emp_name = hw.emp_name AND b.bill_date <= hw.work_date
)
SELECT
	emp_name,
	SUM(bill_rate * bill_hrs) AS total_amount
FROM cte1 AS c1
WHERE bill_date = (
	SELECT MAX(bill_date) FROM cte1 WHERE emp_name = c1.emp_name AND work_date = c1.work_date
)
GROUP BY emp_name;


-- approach #4
WITH cte1 AS (
	SELECT
		b.emp_name,
		b.bill_rate,
		hw.bill_hrs,
		b.bill_date,
		hw.work_date
	FROM billings AS b
	INNER JOIN HoursWorked AS hw
	ON b.emp_name = hw.emp_name AND b.bill_date <= hw.work_date
)
SELECT
	t1.emp_name,
	SUM(t1.bill_rate * t1.bill_hrs) AS total_amount
FROM cte1 AS t1
INNER JOIN (
	SELECT 
		emp_name,
		work_date,
		MAX(bill_date) AS bill_date_for_hours_worked_for_work_date
	FROM cte1
	GROUP BY emp_name, work_date
) AS t2
ON t1.bill_date = t2.bill_date_for_hours_worked_for_work_date AND
	t1.emp_name = t2.emp_name AND
	t1.work_date = t2.work_date
GROUP BY t1.emp_name;


-- approach #5
WITH cte1 AS (
	SELECT
		t1.emp_name,
		t1.bill_date,
		MIN(t2.one_day_before_bill_date) AS bill_end_date,
		t1.bill_rate
	FROM billings AS t1
	LEFT JOIN (
		SELECT
			emp_name,
			DATEADD(DAY, -1, bill_date) AS one_day_before_bill_date
		FROM billings
	) AS t2
	ON t1.emp_name = t2.emp_name AND t2.one_day_before_bill_date >= t1.bill_date
	GROUP BY t1.emp_name, t1.bill_date, t1.bill_rate
)
SELECT
	c1.emp_name,
	SUM(c1.bill_rate * hw.bill_hrs) AS total_amount
FROM cte1 AS c1
INNER JOIN HoursWorked AS hw
ON c1.emp_name = hw.emp_name AND
	hw.work_date >= c1.bill_date AND
	(hw.work_date <= c1.bill_end_date OR c1.bill_end_date IS NULL)
GROUP BY c1.emp_name;
