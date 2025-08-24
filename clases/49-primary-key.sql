-- trabajar con world db menos el punto 4 por ahora 

SELECT
	*
FROM
	country;

-- aagregar primary key de forma manual

ALTER TABLE country
	ADD PRIMARY KEY (code);

SELECT
	*
FROM
	country
WHERE
	code = 'NLD';

-- Hay una llave primaria duplicada y toca eliminarla para el ejercicio
DELETE FROM country
WHERE code = 'NLD'
	AND code2 = 'NA';