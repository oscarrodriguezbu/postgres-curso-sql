

SELECT
	a.name AS country,
	b.name AS continent
FROM
	country a,
	continent b
WHERE
	a.continent = b.code
ORDER BY
	a.name ASC;
-----------------------------------------

SELECT
	a.name AS country,
	b.name AS continent
FROM
	country a
	INNER JOIN continent b ON a.continent = b.code -- en postgres se puede colocar solo join pero se deja inner join para mantener el estandard sql
ORDER BY
	a.name ASC;





