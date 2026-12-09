-- Subqueries

SELECT 
	movie_name,
	movie_length
FROM movies
WHERE movie_length > (SELECT
							AVG(movie_length) 
					  FROM movies
					  WHERE movie_lang = 'Chinese'
					  ) -- 121.800



SELECT 
	first_name,
	last_name,
	date_of_birth
FROM actors
WHERE date_of_birth < (SELECT 
							date_of_birth
						FROM actors
						WHERE 
							first_name = 'Douglas')
ORDER BY date_of_birth





-- Subquery with IN operator

SELECT 
	movie_id,
	movie_name,
	movie_lang
FROM movies
WHERE 
	movie_id IN (SELECT 
					movie_id
				FROM 
					movies_revenues
				WHERE 
					revenues_domestic > 200)
ORDER BY movie_id






SELECT 
	movie_id,
	movie_name
FROM movies
WHERE 
	movie_id IN
(
	SELECT 
		movie_id
	FROM 
		movies_revenues
	WHERE 
		revenues_domestic > revenues_international
)








-- subquery with joins

SELECT 
	d.first_name,
	d.last_name,

	m.movie_name
FROM 
	directors d 
INNER JOIN movies m ON m.director_id = d.director_id
INNER JOIN movies_revenues r ON r.movie_id = m.movie_id
WHERE 
	(r.revenues_domestic + r.revenues_international) > 
(SELECT 
	AVG(r.revenues_domestic + r.revenues_international) AS "total_avg_revenues"
FROM movies_revenues r
INNER JOIN movies m ON m.movie_id = r.movie_id
WHERE 
	m.movie_lang ='English')
-- total revenues -> avg 433
