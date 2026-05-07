USE sql_challenges;

DROP TABLE IF EXISTS icc_world_cup;
CREATE TABLE icc_world_cup(
	Team_1 VARCHAR(20),
	Team_2 VARCHAR(20),
	Winner VARCHAR(20)
);

INSERT INTO icc_world_cup(Team_1, Team_2, Winner)
VALUES
	('India', 'SL', 'India'),
	('SL', 'Aus', 'Aus'),
	('SA', 'Eng', 'Eng'),
	('Eng', 'NZ', 'NZ'),
	('Aus', 'India', 'India');

SELECT * FROM icc_world_cup;


-- approach #1
SELECT
	t1.Team_Name,
	COUNT(*) AS Matches_played,
	COUNT(CASE t1.Team_Name WHEN icc.Winner THEN 1 END) AS No_of_wins,
	COUNT(*) - COUNT(CASE t1.Team_Name WHEN icc.Winner THEN 1 END) AS No_of_losses
FROM (
	SELECT Team_1 AS Team_Name FROM icc_world_cup
	UNION
	SELECT Team_2 FROM icc_world_cup
) AS t1
LEFT JOIN icc_world_cup AS icc
ON t1.Team_Name IN (icc.Team_1, icc.Team_2)
GROUP BY t1.Team_Name;

-- approach #2
SELECT
	Team_Name,
	COUNT(*) AS Matches_played,
	COUNT(CASE t1.Team_Name WHEN Winner THEN 1 END) AS No_of_wins,
	COUNT(*) - COUNT(CASE t1.Team_Name WHEN Winner THEN 1 END) AS No_of_losses
FROM (
	SELECT Team_1 AS Team_Name, Winner FROM icc_world_cup
	UNION ALL -- duplicates do not need to be removed (because each time a team name shows up that is another game being played by that team
	SELECT Team_2, Winner FROM icc_world_cup
) AS t1
GROUP BY t1.Team_Name;