-- Union

SELECT first_name , last_name , 'directors' AS "role"  FROM directors
WHERE 
	nationality IN ('American' , 'Chinese' , 'Japanese')
UNION
SELECT first_name , last_name , 'actors' AS "role" FROM actors
WHERE 
	gender = 'F'


SELECT * FROM actors



SELECT * FROM right_products
EXCEPT
SELECT * FROM left_products