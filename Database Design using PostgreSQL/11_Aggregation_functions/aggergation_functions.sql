SELECT * FROM movies

SELECT COUNT(revenues_domestic) FROM movies_revenues

-- COUNT(*)
SELECT COUNT(1) FROM movies_revenues

-- COUNT(column_name)
SELECT COUNT(movie_id) AS movie_count FROM movies



-- SUM
SELECT SUM(revenues_domestic) AS total_revenues FROM movies_revenues
WHERE 
	revenues_domestic > 200


SELECT SUM(movie_length) FROM movies
WHERE movie_lang = 'English'


SELECT SUM(movie_name) FROM movies


SELECT COALESCE(revenues_domestic , 0 ) FROM movies_revenues



-- Sum  -> revenues_domestic -> english

SELECT SUM(r.revenues_domestic) FROM movies_revenues r
INNER JOIN movies m ON m.movie_id = r.movie_id
WHERE m.movie_lang = 'English'


SELECT SUM(revenues_domestic) FROM movies_revenues





-- MIN , MAX -> aggregation function
SELECT MAX(movie_length) FROM movies
WHERE movie_lang='Japanese'



SELECT * FROM movies_revenues

-- GREATEST () , LEAST() -> scaler function
SELECT GREATEST(revenues_domestic , revenues_international) 
FROM movies_revenues



SELECT AVG(movie_length) FROM movies
