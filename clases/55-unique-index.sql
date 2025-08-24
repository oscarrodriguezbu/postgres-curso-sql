SELECT
	*
FROM
	city
WHERE
	name = 'Jinzhou'
	AND countrycode = 'CHN'
	AND district = 'Liaoning';

CREATE INDEX "unique_country_name" ON country (name);


CREATE INDEX "country_continent" ON country (continent);


CREATE UNIQUE INDEX "unique_name_countrycode_district" ON city (name, countrycode, district);
-- hay un dato que se repite y toca corregirlo para crear el unique_name_countrycode_district

CREATE INDEX "index_district" ON city (district);