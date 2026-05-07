USE sql_challenges;


DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS bundle_products;

CREATE TABLE orders (
  order_id INT,
  user_id INT,
  product_id INT,
  order_date DATE
);

CREATE TABLE bundle_products (
  bundle_id INT,
  product_id INT
);

INSERT INTO orders (order_id, user_id, product_id, order_date) VALUES
(1, 101, 201, '2024-06-01'),
(2, 101, 202, '2024-06-05'),
(3, 102, 201, '2024-06-02'),
(4, 102, 202, '2024-06-03'),
(5, 102, 203, '2024-06-06'),
(6, 103, 201, '2024-06-04'),
(7, 103, 202, '2024-06-07');

INSERT INTO bundle_products (bundle_id, product_id) VALUES
(1, 201),
(1, 202);

SELECT * FROM orders;
SELECT * FROM bundle_products;

WITH cte1 AS ( -- getting the number of distinct products that each user bought from each bundle
	SELECT 
		o.user_id,
		bp.bundle_id,
		COUNT(DISTINCT bp.product_id) AS product_count -- the number of distict products the user bought from that bundle;
														-- does not count multiple purchases of the same product
	FROM orders AS o
	INNER JOIN bundle_products AS bp 
	ON o.product_id = bp.product_id
	GROUP BY o.user_id, bp.bundle_id
),
	cte2 AS ( -- getting the total number of products for each bundle
	SELECT
		bundle_id,
		COUNT(product_id) AS product_count
	FROM bundle_products
	GROUP BY bundle_id
),
	cte3 AS ( -- getting only users that bought every product that a bundle has (and the user could have done this for multiple bundles) 
	SELECT cte1.user_id
	FROM cte1 INNER JOIN cte2 ON cte1.bundle_id = cte2.bundle_id
	WHERE cte1.product_count = cte2.product_count -- user bought all of a bundle's products
), 
	cte4 AS ( -- getting only users that bought from only one bundle and none outside of it
	SELECT o.user_id
	FROM orders AS o
	LEFT JOIN bundle_products AS bp 
	ON o.product_id = bp.product_id
	GROUP BY o.user_id
	HAVING COUNT(DISTINCT bp.bundle_id) = 1 -- user bought products from only one of the available bundles
		AND COUNT(CASE WHEN bp.bundle_id IS NULL THEN 1 END) = 0 -- user did not buy a product that was in no bundle
)
SELECT user_id FROM cte3 -- users that bought all of a bundle's products
INTERSECT
SELECT user_id FROM cte4 -- users that bought only from one bundle and none outside of that