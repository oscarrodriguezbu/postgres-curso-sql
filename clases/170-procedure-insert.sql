-- procedimientos almacenados

-- no necesariamente deben regresar algo como otras funciones

create or replace PROCEDURE insert_region_proc( int, varchar )
as $$
BEGIN
	insert into regions( region_id, region_name )
	values( $1, $2 );

	raise notice 'Variable 1:  %, %', $1, $2; -- excepcion

-- 	ROLLBACK; -- para revertir algo, detiene el flujo
	COMMIT; -- si quiero que se haga una insercion o un cambio

END;
$$ LANGUAGE plpgsql;


CALL insert_region_proc(5, 'Central America'); -- callback

select * from regions;





