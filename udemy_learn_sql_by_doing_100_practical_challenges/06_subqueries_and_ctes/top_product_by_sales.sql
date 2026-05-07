USE sql_challenges;


DROP TABLE IF EXISTS order_items;

CREATE TABLE order_items (
  order_id INT,
  product_id INT,
  quantity INT,
  price DECIMAL(10,2)
);

INSERT INTO order_items VALUES
(1, 101, 2, 50.00),
(2, 101, 1, 50.00),
(3, 102, 5, 20.00),
(4, 103, 3, 40.00);

SELECT * FROM order_items;

SELECT TOP(1)
	product_id,
	SUM(quantity * price) AS total_revenue
FROM order_items
GROUP BY product_id
ORDER BY total_revenue DESC;