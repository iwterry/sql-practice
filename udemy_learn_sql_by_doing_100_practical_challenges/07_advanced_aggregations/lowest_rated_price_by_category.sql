USE sql_challenges;


DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS products;

CREATE TABLE products (
  product_id INT,
  category   VARCHAR(100),
  price      INT
);

CREATE TABLE reviews (
  review_id  INT,
  product_id INT,
  rating     INT
);

INSERT INTO products (product_id, category, price) VALUES
(101, 'Electronics', 1500),
(102, 'Electronics', 1200),
(103, 'Apparel', 800),
(104, 'Apparel', 950),
(105, 'Grocery', 200);

INSERT INTO reviews (review_id, product_id, rating) VALUES
(1, 101, 5),
(2, 102, 2),
(3, 103, 3),
(4, 104, 1),
(5, 105, 5);

SELECT * FROM products;
SELECT * FROM reviews;

WITH cte1 AS (
	SELECT DISTINCT product_id -- the same product can be given a low rating multiple times, so this helps to eliminate duplicates
	FROM reviews
	WHERE rating <= 2 -- low rating
)
SELECT
	p.category,
	COALESCE(
		MIN(CASE WHEN cte1.product_id IS NOT NULL THEN p.price END), -- where cte1.product_id IS NOT NULL is where the product had a low rating
		0
	) AS min_low_rating_price
FROM products AS p
LEFT JOIN cte1
ON p.product_id = cte1.product_id
GROUP BY p.category;