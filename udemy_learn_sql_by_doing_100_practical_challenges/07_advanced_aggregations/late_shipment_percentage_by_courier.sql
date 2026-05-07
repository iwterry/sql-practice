USE sql_challenges;


DROP TABLE IF EXISTS shipments;

CREATE TABLE shipments (
  shipment_id INT,
  courier     VARCHAR(100),
  expected_at DATE,
  delivered_at DATE
);

INSERT INTO shipments VALUES
(1, 'DHL', '2024-01-01', '2024-01-02'),
(2, 'DHL', '2024-01-02', '2024-01-01'),
(3, 'FedEx', '2024-01-03', '2024-01-04'),
(4, 'FedEx', '2024-01-03', '2024-01-02'),
(5, 'FedEx', '2024-01-04', '2024-01-05'),
(6, 'UPS', '2024-01-05', '2024-01-06'),
(7, 'UPS', '2024-01-05', '2024-01-05');

SELECT * FROM shipments;

SELECT
	courier,
	FORMAT(
		(SUM(CASE WHEN delivered_at > expected_at THEN 1 ELSE 0 END) * 100.0) / COUNT(*),
		'F2'
	) AS late_pct
FROM shipments
GROUP BY courier;