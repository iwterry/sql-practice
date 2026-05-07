USE sql_challenges;


DROP TABLE IF EXISTS subscriptions;

CREATE TABLE subscriptions (
  signup_id INT,
  user_id INT,
  signup_date DATE,
  subscription_fee DECIMAL(10,2)
);

INSERT INTO subscriptions (signup_id, user_id, signup_date, subscription_fee) VALUES
(201, 1, '2023-07-03', 120.00), -- Monday
(202, 2, '2023-07-08', 180.00), -- Saturday
(203, 1, '2023-07-09', 90.00),  -- Sunday
(204, 3, '2023-07-05', 200.00), -- Wednesday
(205, 4, '2023-07-06', 150.00); -- Thursday

SELECT * FROM subscriptions;

SELECT
	CASE
		WHEN DATEPART(WEEKDAY, signup_date) BETWEEN 2 AND 6 THEN 'weekday'
		WHEN DATEPART(WEEKDAY, signup_date) IN (1, 7) THEN 'weekend'
		ELSE 'ERROR'
	END AS day_type,
	COUNT(*) AS total_signups,
	SUM(subscription_fee) AS total_revenue
FROM subscriptions
GROUP BY (
	CASE
		WHEN DATEPART(WEEKDAY, signup_date) BETWEEN 2 AND 6 THEN 'weekday'
		WHEN DATEPART(WEEKDAY, signup_date) IN (1, 7) THEN 'weekend'
		ELSE 'ERROR'
	END 
);