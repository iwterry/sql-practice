USE sql_challenges;


DROP TABLE IF EXISTS users;
CREATE TABLE users (
  user_id INT,
  full_name VARCHAR(100),
  status VARCHAR(20),
  user_role VARCHAR(50)
);

INSERT INTO users (user_id, full_name, status, user_role) VALUES
(1, 'Alice Johnson', 'active', 'admin'),
(2, 'Bob Smith', 'active', 'customer'),
(3, 'Charlie Green', 'inactive', 'admin'),
(4, 'Daisy Thomas', 'active', 'moderator'),
(5, 'Eva Stone', 'active', 'admin');

SELECT * FROM users;

SELECT
	user_id,
	full_name
FROM users
WHERE user_role = 'admin' AND "status" = 'active';