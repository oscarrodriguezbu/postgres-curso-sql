-- trabaja de la mano del group by
-- count cuenta la cantidad de paises

SELECT
	count(*) as total,
	country
FROM
	users
GROUP BY
	country
HAVING
	count(*) between 1 and 5
ORDER BY
	count(*) DESC;