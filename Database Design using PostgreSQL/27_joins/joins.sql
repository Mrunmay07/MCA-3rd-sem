-- INNER JOINS 

SELECT 
	m.*,
	d.first_name

FROM movies m
INNER JOIN directors d ON d.director_id = m.director_id
WHERE 
	m.movie_lang = 'English'

	

-- Join movies , directors 
SELECT * FROM movies 
INNER JOIN directors USING (director_id)




SELECT 
	m.movie_name,

	d.first_name,
	d.last_name,

	r.revenues_domestic
FROM movies m
INNER JOIN directors d ON d.director_id = m.director_id
INNER JOIN movies_revenues r ON r.movie_id = m.movie_id
WHERE 
	m.movie_lang IN ('English' , 'Chinese' , 'Japanese')
	AND
	r.revenues_domestic > 100




