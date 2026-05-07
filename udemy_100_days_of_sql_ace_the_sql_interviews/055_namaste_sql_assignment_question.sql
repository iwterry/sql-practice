USE sql_challenges;

DROP TABLE IF EXISTS namaste_returns;
DROP TABLE IF EXISTS namaste_orders;


CREATE TABLE namaste_orders (
	order_id INT,
	city VARCHAR(10),
	sales INT
)

CREATE TABLE namaste_returns (
	order_id INT,
	return_reason VARCHAR(20),
)


INSERT INTO namaste_orders(order_id, city, sales)
VALUES
	(1, 'Mysore', 100),
	(2, 'Mysore', 200),
	(3, 'Bangalore', 250),
	(4, 'Bangalore', 150),
	(5, 'Mumbai', 300),
	(6, 'Mumbai', 500),
	(7, 'Mumbai', 800);

INSERT INTO namaste_returns(order_id, return_reason)
VALUES
	(3, 'wrong item'),
	(6, 'bad quality'),
	(7, 'wrong item');


SELECT * FROM namaste_orders;
SELECT * FROM namaste_returns;

SELECT n_orders.city
FROM namaste_orders AS n_orders
LEFT JOIN namaste_returns AS n_returns
ON n_orders.order_id = n_returns.order_id
GROUP BY n_orders.city
HAVING COUNT(n_returns.order_id) = 0