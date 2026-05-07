USE sql_challenges;


DROP TABLE IF EXISTS campaign_interactions;

CREATE TABLE campaign_interactions (
  user_id INT,
  campaign VARCHAR(20),
  converted  VARCHAR(5)
);

INSERT INTO campaign_interactions (user_id, campaign, converted) VALUES
(1, 'Spring23', 'true'),
(2, 'Spring23', 'false'),
(3, 'Summer23', 'false'),
(4, 'Summer23', 'true'),
(5, 'Summer23', 'true'),
(6, 'Winter23', 'false');

SELECT * FROM campaign_interactions;

SELECT
	campaign,
	FORMAT(
		AVG(
			CASE converted 
				WHEN 'true' THEN 1.0
				WHEN 'false' THEN 0.0
			END
		),
		'F'
	) AS conversion_rate
FROM campaign_interactions
GROUP BY campaign;