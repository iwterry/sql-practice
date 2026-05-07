USE sql_challenges;


DROP TABLE IF EXISTS food_orders;

CREATE TABLE food_orders (
  order_id INT,
  user_id INT,
  order_date DATE,
  item_name VARCHAR(50)
);

INSERT INTO food_orders (order_id, user_id, order_date, item_name) VALUES
(201, 1, '2024-01-01', 'Pizza'),
(202, 2, '2024-01-03', 'Biryani'),
(203, 1, '2024-01-05', 'Burger'),
(204, 3, '2024-01-10', 'Tacos'),
(205, 2, '2024-01-11', 'Fries'),
(206, 1, '2024-01-15', 'Pasta');

SELECT * FROM food_orders;

SELECT
	user_id,
	STRING_AGG(item_name, ',') WITHIN GROUP (ORDER BY order_date) AS ordered_items
FROM food_orders
GROUP BY user_id;