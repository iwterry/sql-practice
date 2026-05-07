USE sql_challenges;


DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
  customer_id INT,
  customer_name VARCHAR(100)
);

CREATE TABLE orders (
  order_id INT,
  customer_id INT,
  order_date DATE
);

INSERT INTO customers (customer_id, customer_name) VALUES
(101, 'Ananya'),   
(102, 'Ravi'),       
(103, 'Pooja'),     
(104, 'Karthik');   

INSERT INTO orders (order_id, customer_id, order_date) VALUES
(201, 101, '2023-11-10'),
(202, 102, '2023-11-12'),
(203, 104, '2023-11-14'),
(204, 101, '2023-11-15');

SELECT * FROM customers;
SELECT * FROM orders;

SELECT
	o.order_id,
	c.customer_name
FROM orders AS o
INNER JOIN customers AS c
ON c.customer_id = o.customer_id;