USE sql_challenges;

DROP TABLE IF EXISTS matches;
DROP TABLE IF EXISTS players;

CREATE TABLE players(
	player_id INT,
	group_id INT
);

CREATE TABLE matches(
	match_id INT,
	first_player INT,
	second_player INT,
	first_score INT,
	second_score INT
);

INSERT INTO players(player_id, group_id)
VALUES
	(15,1),
	(25,1),
	(30,1),
	(45,1),
	(10,2),
	(35,2),
	(50,2),
	(20,3),
	(40,3);



INSERT INTO matches(match_id, first_player, second_player, first_score, second_score)
VALUES
	(1,15,45,3,0),
	(2,30,25,1,2),
	(3,30,15,2,0),
	(4,40,20,5,2),
	(5,35,50,1,1);

SELECT * FROM players;
SELECT * FROM matches;

WITH cte1 AS (
	SELECT
		p.group_id,
		p.player_id,
		t2.total_player_score,
		ROW_NUMBER() OVER(PARTITION BY p.group_id ORDER BY t2.total_player_score DESC, p.player_id) AS row_num
	FROM players AS p
	INNER JOIN (
		SELECT
			player_id,
			SUM(player_score) AS total_player_score
		FROM (
			SELECT first_player AS player_id, first_score AS player_score FROM matches
			UNION ALL
			SELECT second_player,second_score FROM matches
		) AS t1
		GROUP BY player_id
	) AS t2
	ON p.player_id = t2.player_id
)
SELECT
	group_id,
	player_id,
	total_player_score AS score
FROM cte1
WHERE row_num = 1;

