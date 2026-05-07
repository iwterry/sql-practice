USE sql_challenges;

DROP TABLE IF EXISTS employee_checkin_details;
DROP TABLE IF EXISTS employee_details;


CREATE TABLE employee_details (
    employeeid INT,
    phone_number INT,
    isdefault VARCHAR(512)
);

CREATE TABLE employee_checkin_details (
    employeeid INT,
    entry_details VARCHAR(50),
    timestamp_details DATETIME
);


INSERT INTO employee_details (employeeid, phone_number, isdefault)
VALUES
    (1001, 9999, 'FALSE'),
    (1001, 1111,'FALSE'),
    (1001, 2222, 'TRUE'),
    (1003, 3333, 'FALSE');

INSERT INTO employee_checkin_details (employeeid, entry_details, timestamp_details)
VALUES
    (1000, 'login', '2023-06-16 01:00:15.340'),
    (1000, 'login', '2023-06-16 02:00:15.340'),
    (1000, 'login', '2023-06-16 03:00:15.340'),
    (1000, 'logout', '2023-06-16 12:00:15.340'),
    (1001, 'login', '2023-06-16 01:00:15.340'),
    (1001, 'login', '2023-06-16 02:00:15.340'),
    (1001, 'login', '2023-06-16 03:00:15.340'),
    (1001, 'logout', '2023-06-16 12:00:15.340');


SELECT * FROM employee_details;
SELECT * FROM employee_checkin_details;


SELECT
    t1.*,
    t2.phone_number,
    t2.isdefault
FROM (
    SELECT
        employeeid,
        COUNT(CASE WHEN entry_details = 'login' THEN 1 END) AS total_login,
        MAX(CASE WHEN entry_details = 'login' THEN timestamp_details END) AS last_login,
        COUNT(CASE WHEN entry_details = 'logout' THEN 1 END) AS total_logout,
        MAX(CASE WHEN entry_details = 'logout' THEN timestamp_details END) AS last_logout,
        COUNT(entry_details) AS total_entries
    FROM employee_checkin_details
    GROUP BY employeeid
) AS t1
LEFT JOIN (
    SELECT * FROM employee_details WHERE isdefault = 'TRUE'
) AS t2
ON t1.employeeid = t2.employeeid;