USE sql_challenges;

DROP TABLE IF EXISTS business_city;

CREATE TABLE business_city (
	business_date DATE,
	city_id INT
);

INSERT INTO business_city(business_date, city_id)
VALUES
	('2020-01-02', 3),
	('2020-07-01', 7),
	('2021-01-01', 3),
	('2021-02-03', 19),
	('2022-12-01', 3),
	('2022-12-15', 3),
	('2022-02-28', 12);

SELECT * FROM business_city;

-- approach #1
SELECT
	business_year,
	COUNT(*) AS num_of_new_cities_visited
FROM (
	SELECT
		*,
		ROW_NUMBER() OVER(PARTITION BY city_id ORDER BY business_date ASC) AS row_num,
		DATEPART(YEAR, business_date) AS business_year
	FROM business_city
	-- WHERE city_id IS NOT NULL AND business_date IS NOT NULL -- needed if city_id or business_date can be null
) AS t1
WHERE row_num = 1 -- first time visiting some city (and thus it is a new visit)
GROUP BY business_year;


-- approach #2

	SELECT
		DATEPART(YEAR, bc1.business_date) AS business_year,
		COUNT(CASE WHEN bc2.business_date IS NULL THEN 1 END) AS num_of_new_cities_visited
			-- assuming the following:
			--   - there are no rows for multiple visits to the same city on the same day
			--   - there are no null values for bc1.business_date or bc1.city_id
			-- if the assumptions do not hold true, then use COUNT(DISTINCT CASE WHEN bc2.business_date IS NULL AND bc1.business_date IS NOT NULL THEN bc1.city_id END) 
	FROM business_city AS bc1
	LEFT JOIN business_city AS bc2
	ON bc1.city_id = bc2.city_id AND bc1.business_date > bc2.business_date
	-- where bc2.business_date is null is where there is no earlier date where the city was visited than bc1.business_date (assuming no null values for bc1.business_date)
	GROUP BY DATEPART(YEAR, bc1.business_date);