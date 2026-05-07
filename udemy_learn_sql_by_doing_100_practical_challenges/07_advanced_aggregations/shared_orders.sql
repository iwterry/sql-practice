USE sql_challenges;


DROP TABLE IF EXISTS orders_partners;
DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
  order_id INT,
  order_date DATE
);

CREATE TABLE orders_partners (
  order_id INT,
  partner_name VARCHAR(50)
);

INSERT INTO orders VALUES
(101, '2024-07-01'),
(102, '2024-07-02'),
(103, '2024-07-04'),
(104, '2024-06-25');

INSERT INTO orders_partners VALUES
(101, 'Ekart'),
(101, 'Delhivery'),
(102, 'Delhivery'),
(103, 'Ekart'),
(103, 'Xpressbees'),
(103, 'BlueDart'),
(104, 'Ekart');

SELECT * FROM orders;
SELECT * FROM orders_partners;

WITH cte1 AS (
	SELECT
		order_id,
		order_date
	FROM orders
	WHERE DATEDIFF(DAY, order_date, DATEFROMPARTS(2024, 7, 7)) <= 7
), cte2 AS (
	SELECT
		order_id,
		STRING_AGG(partner_name, ',') WITHIN GROUP (ORDER by partner_name) AS delivery_partners
	FROM orders_partners
	GROUP BY order_id
	HAVING COUNT(*) > 1
)
SELECT 
	cte1.order_id,
	cte1.order_date,
	cte2.delivery_partners
FROM cte1
INNER JOIN cte2
ON cte1.order_id = cte2.order_id;