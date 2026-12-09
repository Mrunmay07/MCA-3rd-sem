
WITH num AS 
(
	SELECT generate_series(1, 10) AS id
)
SELECT * FROM num



CREATE VIEW view_num AS 
SELECT generate_series(1, 10) AS id


SELECT * FROM num


SELECT * FROM view_num


SELECT * FROM view_num



WITH cte_directorid_1 AS 
(
	SELECT movie_name FROM movies 
	WHERE
		director_id = 1
)
SELECT * FROM cte_directorid_1