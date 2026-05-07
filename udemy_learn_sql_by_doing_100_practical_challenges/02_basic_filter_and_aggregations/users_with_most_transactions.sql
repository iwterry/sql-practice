USE sql_challenges;


DROP TABLE IF EXISTS transactions;

CREATE TABLE transactions (
  txn_id INT,
  user_id INT,
  txn_date DATE
);

INSERT INTO transactions (txn_id, user_id, txn_date) VALUES
(1, 101, '2024-06-05'),
(2, 102, '2024-07-01'),
(3, 101, '2024-07-03'),
(4, 103, '2024-07-07'),
(5, 101, '2024-07-15'),
(6, 102, '2024-07-18'),
(7, 104, '2024-06-20');

SELECT * FROM transactions;

SELECT
	user_id,
	COUNT(*) AS txn_count
FROM transactions
-- WHERE DATETRUNC(MONTH, txn_date) = DATETRUNC(MONTH, DATEADD(MONTH, -1, DATEFROMPARTS(2024, 8, 15)))
-- another approach
WHERE txn_date BETWEEN  DATETRUNC(MONTH, DATEADD(MONTH, -1, DATEFROMPARTS(2024, 8, 15))) AND EOMONTH(DATEADD(MONTH, -1, DATEFROMPARTS(2024, 8, 15)))
GROUP BY user_id
ORDER BY COUNT(*) DESC;