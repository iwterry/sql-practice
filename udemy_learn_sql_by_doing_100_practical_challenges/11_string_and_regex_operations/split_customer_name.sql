USE sql_challenges;


DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
  customer_id INT,
  full_name VARCHAR(100)
);

INSERT INTO customers (customer_id, full_name) VALUES
(1, 'Ravi Kumar'),
(2, 'Anita R'),
(3, 'Manoj'),
(4, 'Ravi Teja Reddy'),
(5, 'Ramesh');

SELECT * FROM customers;


SELECT
	customer_id,
	full_name,
	CASE CHARINDEX(' ', full_name) 
		WHEN 0 THEN NULLIF(full_name, '')
		ELSE LEFT(full_name, CHARINDEX(' ', full_name) - 1) -- -1 to remove the space character at the end
	END AS first_name,
	CASE CHARINDEX(' ', full_name)
		WHEN 0 THEN NULL
		ELSE RIGHT(full_name, LEN(full_name) -  CHARINDEX(' ', full_name))
	END AS last_name
FROM (
	SELECT
		customer_id,
		TRIM(full_name) AS full_name -- using TRIM is not needed for this challenge; it is jusst an add on
	FROM customers
) AS t1;
