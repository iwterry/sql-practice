USE sql_challenges;


DROP TABLE IF EXISTS transactions;
CREATE TABLE transactions (
  transaction_id INT,
  user_id INT,
  amount DECIMAL
);

INSERT INTO transactions (transaction_id, user_id, amount) VALUES
(501, 1, 1000),
(502, 2, 500),
(503, 1, 2500),
(504, 3, 700),
(505, 2, 300);

SELECT * FROM transactions;

SELECT
	user_id,
	SUM(amount) AS total_amount
FROM transactions
GROUP BY user_id;