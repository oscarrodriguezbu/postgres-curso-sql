SELECT
	*
FROM
	country where code = 'CRI';

ALTER TABLE country
	ADD CHECK (surfacearea >= 0); -- CHECK es para verificar la data que ingresa


select DISTINCT continent from country;

-- multiples validaciones
Alter TABLE country add CHECK(
	( continent = 'Asia'::text) or 
	( continent = 'South America'::text) or 
	( continent = 'North America'::text) or 
	( continent = 'Oceania'::text) or 
	( continent = 'Antarctica'::text) or 
	( continent = 'Africa'::text) or 
	( continent = 'Europe'::text)
);

