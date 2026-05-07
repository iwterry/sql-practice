USE sql_challenges;


DROP TABLE IF EXISTS transactions;
CREATE TABLE transactions (
  transaction_id INT,
  user_id INT,
  payment_method VARCHAR(50),
  transaction_date DATE
);

INSERT INTO transactions (transaction_id, user_id, payment_method, transaction_date) VALUES
(1, 101, 'UPI', '2024-06-01'),
(2, 102, 'Card', '2024-06-02'),
(3, 103, 'UPI', '2024-06-03'),
(4, 104, 'Wallet', '2024-06-04'),
(5, 105, 'UPI', '2024-06-05');

SELECT * FROM transactions;

SELECT
	payment_method,
	COUNT(*) AS transaction_count
FROM transactions
GROUP BY payment_method;
