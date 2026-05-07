USE sql_challenges;

DROP TABLE IF EXISTS trade_tbl;

CREATE TABLE trade_tbl(
	trade_id VARCHAR(20),
	trade_timestamp TIME,
	trade_stock VARCHAR(20),
	quantity INT,
	price FLOAT
)

INSERT INTO trade_tbl(trade_id, trade_timestamp, trade_stock, quantity, price)
VALUES
	('TRADE1', '10:01:05', 'ITJunction4All', 100, 20),
	('TRADE2', '10:01:06', 'ITJunction4All', 20, 15),
	('TRADE3', '10:01:08', 'ITJunction4All', 150, 30),
	('TRADE4', '10:01:09', 'ITJunction4All', 300, 32),
	('TRADE5', '10:10:00','ITJunction4All', -100, 19),
	('TRADE6', '10:10:01','ITJunction4All', -300, 19);

SELECT * FROM trade_tbl;

SELECT
	tt1.trade_id,
	tt2.trade_id
FROM trade_tbl AS tt1
INNER JOIN trade_tbl AS tt2
ON	tt1.trade_stock = tt2.trade_stock -- trade same stock
	AND (tt1.trade_timestamp <= tt2.trade_timestamp AND tt1.trade_id <> tt2.trade_id) -- helps to avoid counting the same pair twice and a trade should not be paired with itself
	AND DATEDIFF(SECOND, tt1.trade_timestamp, tt2.trade_timestamp) <= 10 -- two trades within 10 seconds of each other
	AND ( ABS(tt2.price - tt1.price) / NULLIF(tt1.price, 0) ) * 100.0 > 10 -- absolue percentage change greater than 10%
ORDER BY tt1.trade_timestamp ASC, tt2.trade_timestamp ASC;