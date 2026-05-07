USE sql_challenges;

DROP TABLE IF EXISTS int_orders;

CREATE TABLE int_orders (
	 order_number INT,
	 order_date DATE,
	 cust_id INT,
	 salesperson_id INT,
	 amount FLOAT
);

INSERT INTO int_orders(order_number, order_date, cust_id, salesperson_id, amount)
VALUES 
	(30, '1995-07-14', 9, 1, 460),
	(10, '1996-08-02', 4, 2, 540),
	(40, '1998-01-29', 7, 2, 2400),
	(50, '1998-02-03', 6, 7, 600),
	(60, '1998-03-02', 6, 7, 720),
	(70, '1998-05-06', 9, 7, 150),
	(20, '1999-01-30', 4, 8, 1800);

SELECT * FROM int_orders;

-- approach #1
-- assume salesperson_id and amount cannot be null
SELECT io1.*
FROM int_orders AS io1
LEFT JOIN int_orders AS io2
ON io1.salesperson_id = io2.salesperson_id AND io1.amount < io2.amount
WHERE io2.salesperson_id IS NULL;


-- approach #2
SELECT
	io1.order_number,
	io1.order_date,
	io1.cust_id,
	io1.salesperson_id,
	io1.amount
FROM int_orders AS io1
INNER JOIN int_orders AS io2
ON io1.salesperson_id = io2.salesperson_id
GROUP by io1.order_number, io1.order_date, io1.cust_id, io1.salesperson_id, io1.amount
HAVING io1.amount = MAX(io2.amount);
