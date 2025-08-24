-- basicamente los join unidos con union
-- primero resolver problemas de forma pequeña y luego unirlos
-- colocar () para ver mejor las uniones


(
  SELECT count(*) as count, b.name FROM country a
    INNER JOIN continent b ON a.continent = b.code
    GROUP by b.name
)
union
(
    SELECT 0 as count, b.name FROM country a
      RIGHT JOIN continent b ON a.continent = b.code
      WHERE a.continent IS NULL
      GROUP by b.name
)
ORDER BY count; -- count porque es una columna que aparece en ambas tablas


(
	SELECT
		count(*) AS count,
		b.name
	FROM
		country a
		INNER JOIN continent b ON a.continent = b.code
	GROUP BY
		b.name)
UNION (
	SELECT
		0 AS count,
		b.name
	FROM
		country a
	RIGHT JOIN continent b ON a.continent = b.code
WHERE
	a.continent IS NULL
GROUP BY
	b.name)
ORDER BY
	count;

-- order by count(*) asc;