


select code, name,'123' from continent where name like '%America%'
union -- une los dos resultados pero tienen que tener el mismo numero de columnas, los mismos tipos de datos
select 1, 'otra cosa', name from continent where code in (3,5)
ORDER BY
	name ASC;

