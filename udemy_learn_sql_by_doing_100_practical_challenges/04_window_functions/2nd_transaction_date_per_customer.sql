USE sql_challenges;


DROP TABLE IF EXISTS transactions;

CREATE TABLE transactions (
  txn_id INT,
  customer_id INT,
  txn_date DATE
);

INSERT INTO transactions (txn_id, customer_id, txn_date) VALUES
(201, 1, '2023-01-10'),
(202, 2, '2023-01-15'),
(203, 1, '2023-01-20'),
(204, 2, '2023-01-25'),
(205, 3, '2023-02-01'),
(206, 1, '2023-02-15');

SELECT * FROM transactions;

SELECT
	customer_id,
	txn_date
FROM (
	SELECT
		customer_id,
		txn_date,
		DENSE_RANK() OVER(PARTITION BY customer_id ORDER BY txn_date ASC) AS "rank"
	FROM transactions
) AS t1
WHERE "rank" = 2;