-- country a    - name, continentCode (codigo numérico)
-- continent b  - name as continentName

-- primero agregar unos 3 registros en contienentes para ver los datos null, porque el full outer join trae todo



SELECT
	a.name AS country,
	a.continent AS continentCode,
	b.name AS continentName
FROM
	country a
	FULL OUTER JOIN continent b ON a.continent = b.code
ORDER BY
	a.name DESC;