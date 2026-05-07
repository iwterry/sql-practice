USE sql_challenges;


DROP TABLE IF EXISTS buy_orders;
DROP TABLE IF EXISTS alert_settings;

CREATE TABLE buy_orders (
  order_id INT,
  user_id  INT,
  company  VARCHAR(100),
  buy_date DATE,
  quantity INT
);

CREATE TABLE alert_settings (
  alert_id INT,
  user_id  INT,
  company  VARCHAR(100),
  set_date DATE
);

INSERT INTO buy_orders VALUES
(1, 201, 'Infosys',  '2024-06-01', 10),
(2, 201, 'Reliance', '2024-06-05', 20),
(3, 202, 'TCS',      '2024-06-10', 15),
(4, 203, 'ITC',      '2024-06-15', 25),
(5, 203, 'HDFC',     '2024-06-20', 30);

INSERT INTO alert_settings VALUES
(1, 201, 'Infosys', '2024-06-20'),
(2, 203, 'ITC',     '2024-06-30');

SELECT * FROM buy_orders;
SELECT * FROM alert_settings;

-- approach #1
WITH cte1 AS (
	SELECT 
		user_id,
		company,
		buy_date AS action_date,
		'buy_shares' AS action_type
	FROM buy_orders
	UNION ALL
	SELECT 
		user_id,
		company,
		set_date AS action_date,
		'set_alert' AS action_type
	FROM alert_settings
),
 cte2 AS (
	SELECT
		user_id,
		company,
		MAX(CASE action_type WHEN 'buy_shares' THEN action_date END) AS latest_share_buy_date,
		MAX(CASE action_type WHEN 'set_alert' THEN action_date END) AS latest_alert_set_date
	FROM cte1
	GROUP BY user_id, company
)
SELECT
	user_id,
	COUNT(*) AS total_companies,
	COUNT(CASE WHEN latest_alert_set_date IS NULL THEN 1 END) AS missing_alerts
FROM cte2
WHERE latest_share_buy_date IS NOT NULL -- not interested when user sets alert but buys no shares for a company
GROUP BY user_id
HAVING COUNT(*) > 1 AND COUNT(CASE WHEN latest_alert_set_date IS NULL THEN 1 END) > 0; -- buys shares of at least two different companies and at least 1 missing alert for the companies


-- approach #2
SELECT 
	b.user_id,
	COUNT(b.company) AS total_companies,
	COUNT(b.company) - COUNT(a.company) AS missing_alerts
FROM (SELECT DISTINCT user_id, company FROM buy_orders) AS b
LEFT JOIN (SELECT DISTINCT user_id, company FROM alert_settings) AS a
ON b.user_id = a.user_id AND b.company = a.company
GROUP BY b.user_id
HAVING COUNT(b.company) > 1 AND COUNT(b.company) - COUNT(a.company) > 0;