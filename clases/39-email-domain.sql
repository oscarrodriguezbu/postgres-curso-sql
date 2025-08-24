-- SUBSTRING es para cortar una palabra

SELECT
	count(*),
	SUBSTRING(email, POSITION('@' IN email) + 1) AS DOMAIN -- el +1 es para que se salte el @
FROM
	users
GROUP BY
	SUBSTRING(email, POSITION('@' IN email) + 1) -- se debe colocar exactamente lo mismo que hay en la funcion del select
HAVING
	count(*) > 1 -- saber cuantos correos electronicos hay por cada dominio que tengan mas de una ocurrencia
order by 
	SUBSTRING(email, POSITION('@' IN email) + 1) asc;


