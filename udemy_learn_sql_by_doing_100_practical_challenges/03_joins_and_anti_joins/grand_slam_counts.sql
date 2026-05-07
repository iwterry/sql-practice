USE sql_challenges;


DROP TABLE IF EXISTS grand_slams;
DROP TABLE IF EXISTS players;

CREATE TABLE players (
  player_id INT,
  player_name VARCHAR(100)
);

CREATE TABLE grand_slams (
  slam_id INT,
  player_id INT,
  tournament VARCHAR(50),
  "year" INT
);

INSERT INTO players (player_id, player_name) VALUES
(1, 'Novak Djokovic'),
(2, 'Rafael Nadal'),
(3, 'Roger Federer'),
(4, 'Andy Murray'),
(5, 'Casper Ruud');

INSERT INTO grand_slams (slam_id, player_id, tournament, "year") VALUES
(1001, 1, 'Wimbledon', 2021),
(1002, 2, 'French Open', 2020),
(1003, 1, 'US Open', 2021),
(1004, 3, 'Wimbledon', 2017),
(1005, 1, 'Australian', 2020),
(1006, 2, 'French Open', 2022),
(1007, 4, 'US Open', 2012);

SELECT * FROM players;
SELECT * FROM grand_slams;

SELECT 
	player_name,
	grand_slam_count
FROM (
	SELECT
		p.player_id,
		p.player_name,
		COUNT(gs.player_id) AS grand_slam_count
	FROM players AS p
	LEFT JOIN grand_slams AS gs
	ON p.player_id = gs.player_id
	GROUP BY p.player_id, p.player_name
) AS t1;
