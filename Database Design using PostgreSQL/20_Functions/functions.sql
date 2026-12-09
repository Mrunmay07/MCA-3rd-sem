
-- 1. Create a function to calculate the movie_length of all movies 
CREATE FUNCTION fn_movie_len_all()
RETURNS INTEGER 
LANGUAGE SQL 
AS $$
	-- SQL statements
	SELECT SUM(movie_length) FROM movies;
$$

-- Function call 
SELECT fn_movie_len_all();


SELECT fn_movie_len_all();

SELECT fn_movie_len_all();



-- $$  $$ -> Delimiter   -> $$ $$ = ' '

SELECT * FROM movies 
WHERE movie_lang = $$Japanese$$











-- Functions with parameters
-- Create a function to get the movie length on the basis of movie_id
CREATE FUNCTION fn_get_movie_length(p_movie_id INTEGER)
RETURNS INTEGER
LANGUAGE SQL 
AS $$
	-- SQL statement
	SELECT movie_length FROM movies
	WHERE movie_id = p_movie_id
$$

-- function call
SELECT fn_get_movie_length(3)








-- Function returning  Composite (row -> multiple columns)
CREATE FUNCTION fn_comp_get_movies(p_movie_id INT)
RETURNS movies
LANGUAGE SQL 
AS $$
	SELECT * FROM movies 
	WHERE movie_id = p_movie_id;
$$

-- function call
SELECT (fn_comp_get_movies(2)).*;





CREATE FUNCTION get_movies_by_director(p_director_id INT)
RETURNS SETOF movies
LANGUAGE SQL 
AS $$
	SELECT m.* FROM movies m
	WHERE m.director_id = p_director_id;
$$

SELECT (get_movies_by_director(3)).*;







-- (multiple rows ,(3); multiple columns -> Table)
-- Function returning Table







CREATE FUNCTION fn_get_movie_director_info(p_movie_id INT)
RETURNS TABLE(
	movie_id INT,
	movie_name VARCHAR,
	movie_length INT,
	first_name VARCHAR,
	last_name VARCHAR
)
LANGUAGE SQL 
AS $$
	SELECT 
		m.movie_id,
		m.movie_name,
		m.movie_length,

		d.first_name,
		d.last_name
	FROM movies m
	INNER JOIN directors d ON d.director_id = m.director_id
	WHERE m.movie_id = p_movie_id

$$

SELECT (fn_get_movie_director_info(3)).*;