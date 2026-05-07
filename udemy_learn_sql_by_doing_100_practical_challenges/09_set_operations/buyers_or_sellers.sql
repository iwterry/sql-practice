USE sql_challenges;


DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;

CREATE TABLE orders (
  order_id INT,
  buyer_id INT,
  order_date DATE,
  amount INT
);

CREATE TABLE products (
  product_id INT,
  seller_id INT,
  listed_date DATE,
  price INT
);

INSERT INTO orders VALUES
(1, 101, '2024-07-01', 100),
(2, 102, '2024-06-25', 250),
(3, 103, '2024-06-01', 300),
(4, 104, '2024-06-28', 180);

INSERT INTO products VALUES
(11, 105, '2024-07-02', 150),
(12, 106, '2024-06-15', 300),
(13, 102, '2024-06-30', 200),
(14, 107, '2024-05-01', 100);

SELECT * FROM products;
SELECT * FROM orders;

SELECT seller_id AS user_id
FROM products
WHERE listed_date BETWEEN DATEADD(DAY, -30, DATEFROMPARTS(2024, 7, 7)) AND DATEFROMPARTS(2024, 7, 7)

UNION

SELECT buyer_id
FROM orders
WHERE order_date BETWEEN DATEADD(DAY, -30, DATEFROMPARTS(2024, 7, 7)) AND DATEFROMPARTS(2024, 7, 7);
