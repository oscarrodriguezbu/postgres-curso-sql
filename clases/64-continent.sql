

select DISTINCT continent from country order by continent asc; 

-- antes hay que crear la tabla de continente tipo por defecto y llave primaria en code y name tipo text

INSERT INTO continent (name)
	SELECT DISTINCT
		continent
	FROM
		country
	ORDER BY
		continent ASC;

select * from continent;

