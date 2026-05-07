USE sql_challenges;


DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS orders;

-- Orders placed by customers
CREATE TABLE orders (
  order_id INT,
  region VARCHAR(20),
  order_date DATE
);

-- Shipments dispatched by warehouse
CREATE TABLE shipments (
  order_id INT,
  shipment_date DATE
);

-- Sample orders
INSERT INTO orders (order_id, region, order_date) VALUES
(1, 'East', '2023-06-01'),
(2, 'East', '2023-06-10'),
(3, 'West', '2023-06-05'),
(4, 'South', '2023-06-08'),
(5, 'South', '2023-06-10');

-- Corresponding shipment dates
INSERT INTO shipments (order_id, shipment_date) VALUES
(1, '2023-06-02'),
(2, '2023-06-12'),
(3, '2023-06-08'),
(4, '2023-06-12'),
(5, '2023-06-11');

SELECT * FROM orders;
SELECT * FROM shipments;

WITH cte1 AS (
	SELECT
		o.order_id,
		o.region,
		DATEDIFF(DAY, o.order_date, s.shipment_date) AS num_days
	FROM orders AS o
	INNER JOIN shipments AS s
	ON o.order_id = s.order_id
)
SELECT
	region,
	AVG(CAST(num_days AS FLOAT)) AS avg_delay_days
FROM cte1
GROUP BY region;
