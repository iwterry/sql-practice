USE sql_challenges;


DROP TABLE IF EXISTS subscription_failures;
DROP TABLE IF EXISTS manual_renewals;


CREATE TABLE subscription_failures (
  user_id INT,
  fail_date DATE,
  reason VARCHAR(50)
);

CREATE TABLE manual_renewals (
  user_id INT,
  renewal_date DATE,
  method VARCHAR(50)
);

INSERT INTO subscription_failures (user_id, fail_date, reason) VALUES
(101, '2024-04-01', 'card_expired'),
(101, '2024-06-01', 'bank_declined'),
(102, '2024-05-05', 'bank_declined'),
(103, '2024-06-10', 'payment_failed');

INSERT INTO manual_renewals (user_id, renewal_date, method) VALUES
(101, '2024-04-05', 'web_manual'),
(102, '2024-05-20', 'mobile'),
(103, '2024-06-10', 'web_manual');

SELECT * FROM manual_renewals;
SELECT * FROM subscription_failures;

SELECT
	sf.user_id,
	sf.fail_date,
	mr.renewal_date
FROM subscription_failures AS sf
INNER JOIN manual_renewals AS mr
ON sf.user_id = mr.user_id
WHERE DATEDIFF(DAY, sf.fail_date, mr.renewal_date) BETWEEN 1 AND 7;