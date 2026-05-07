USE sql_challenges;

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS items;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
	"user_id" INT,
	join_date DATE,
	favorite_brand VARCHAR(50)
);

CREATE TABLE items(
	item_id INT,
	item_brand VARCHAR(50)
);

CREATE TABLE orders (
	order_id INT,
	order_date DATE,
	item_id INT,
	buyer_id INT,
	seller_id INT
);


INSERT INTO users("user_id", join_date, favorite_brand)
VALUES
	(1,'2019-01-01','Lenovo'),
	(2,'2019-02-09','Samsung'),
	(3,'2019-01-19','LG'),
	(4,'2019-05-21','HP');

INSERT INTO items(item_id, item_brand)
VALUES
	(1,'Samsung'),
	(2,'Lenovo'),
	(3,'LG'),
	(4,'HP');

INSERT INTO orders(order_id, order_date, item_id, buyer_id, seller_id)
VALUES
	(1,'2019-08-01',4,1,2),
	(2,'2019-08-02',2,1,3),
	(3,'2019-08-03',3,2,3),
	(4,'2019-08-04',1,4,2),
	(5,'2019-08-04',1,3,4),
	(6,'2019-08-05',2,2,4);

SELECT * FROM users;
SELECT * FROM items;
SELECT * FROM orders;

WITH cte1 AS (
	SELECT 
		seller_id,
		item_id
	FROM (
		SELECT
			seller_id,
			item_id,
			order_date,
			ROW_NUMBER() OVER(PARTITION BY seller_id ORDER BY order_date) AS row_num -- assume there are no multiple orders per day from a seller
		FROM orders
	) AS t1
	WHERE row_num = 2
)
SELECT
	users.user_id AS seller_id,
	CASE users.favorite_brand WHEN items.item_brand THEN 'yes' ELSE 'no' END AS item_fav_brand 
FROM users 
LEFT JOIN cte1
ON users."user_id" = cte1.seller_id
LEFT JOIN items
ON cte1.item_id = items.item_id;
