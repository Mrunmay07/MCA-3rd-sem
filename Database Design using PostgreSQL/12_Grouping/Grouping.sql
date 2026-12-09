-- GROUPING 

-- GROUP BY 

SELECT movie_lang,COUNT(*) FROM movies
GROUP BY 
		movie_lang


-- English -> 5
-- Japanese -> 3
-- Chinese -> 7


SELECT movie_lang,AVG(movie_length) FROM movies
GROUP BY 
		movie_lang




SELECT SUM(revenues_domestic) FROM movies_revenues




SELECT movie_lang,SUM(r.revenues_domestic) FROM movies_revenues r
INNER JOIN movies m ON m.movie_id = r.movie_id
GROUP BY 
		movie_lang



