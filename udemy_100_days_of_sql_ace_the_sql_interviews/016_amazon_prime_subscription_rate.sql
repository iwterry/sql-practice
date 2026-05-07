USE sql_challenges;

DROP TABLE IF EXISTS "events";
DROP TABLE IF EXISTS users;

CREATE TABLE users (
	"user_id" INT,
	"name" VARCHAR(20),
	join_date DATE
);

CREATE TABLE "events"(
	"user_id" INT,
	"type"  VARCHAR(10),
	access_date DATE
);

INSERT INTO users("user_id", "name", join_date)
VALUES
	(1, 'Jon', CAST('2-14-20' AS DATE)), 
	(2, 'Jane', CAST('2-14-20' AS DATE)), 
	(3, 'Jill', CAST('2-15-20' AS DATE)), 
	(4, 'Josh', CAST('2-15-20' AS DATE)), 
	(5, 'Jean', CAST('2-16-20' AS DATE)), 
	(6, 'Justin', CAST('2-17-20' AS DATE)),
	(7, 'Jeremy', CAST('2-18-20' AS DATE));

INSERT INTO "events"("user_id", "type", access_date)
VALUES
	(1, 'Pay', CAST('3-1-20' AS DATE)), 
	(2, 'Music', CAST('3-2-20' AS DATE)), 
	(2, 'P', CAST('3-12-20' AS DATE)),
	(3, 'Music', CAST('3-15-20' AS DATE)), 
	(4, 'Music', CAST('3-15-20' AS DATE)), 
	(1, 'P', CAST('3-16-20' AS DATE)), 
	(3, 'P', CAST('3-22-20' AS DATE));

SELECT * FROM users;
SELECT * FROM "events";

-- NOTE: I defined the total group of users based on who accessed Amazon Music, but the course defined the total group of users as all users within the "users" table
SELECT -- NOTE: DISTINCT is only needed if users are able to get prime memberships repeatedly within 30 days of joining
	COUNT(DISTINCT users_who_access_amazon_music."user_id") AS total_users_accessing_amazon_music, 
	COUNT(DISTINCT users."user_id") AS total_users_amazon_music_and_prime_membership_within_30_days_joining,
	(COUNT(DISTINCT users."user_id") * 100.0) / COUNT(DISTINCT users_who_access_amazon_music."user_id") AS conversion_rate
FROM (
	SELECT "user_id" FROM "events" WHERE "type" = 'Music'
) AS users_who_access_amazon_music
LEFT JOIN (
	SELECT "user_id", access_date FROM "events" WHERE "type" = 'P'
) AS users_with_prime_membership
ON users_who_access_amazon_music."user_id" = users_with_prime_membership."user_id"
LEFT JOIN users
ON users."user_id" = users_who_access_amazon_music."user_id" AND
	users_with_prime_membership.access_date BETWEEN users.join_date AND DATEADD(DAY, 30, users.join_date);  