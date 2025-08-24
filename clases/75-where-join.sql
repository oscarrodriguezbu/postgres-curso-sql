

SELECT  -- AS country y AS continent es para identificar el nombre de las nuevas columnas de la consulta
	a.name AS country, -- a.* si quier todos los demas campos  
	b.name AS continent
FROM
	country a,
	continent b
WHERE  -- Es muy facil cometer errores y es mejor usar otro tipos de uniones
	a.continent = b.code
ORDER BY
	a.name ASC;

