-- solucion mejor de la pregunta 11 de pg-curso-sql-fin-seccion-16\tareas\121-tarea-medium.sql

CREATE OR REPLACE FUNCTION comment_replies( id integer )
RETURNS json
AS
$$ -- Es el cuerpo de la funcion como si fuera las llaves en javascript
DECLARE result json; -- declarar las variables que van a retornar

BEGIN -- toca definir donde empieza y donde termina la funcion
	
	select 
		json_agg( json_build_object(
		  'user', comments.user_id,
		  'comment', comments.content
		)) into result -- inserta en result
	from comments where comment_parent_id = id;


	return result;
END; -- toca definir donde empieza y donde termina la funcion
$$ -- Es el cuerpo de la funcion como si fuera las llaves en javascript
LANGUAGE plpgsql;



select comment_replies(4); -- llamar a la funcion

-- Solucion pregunta 11 de pg-curso-sql-fin-seccion-16\tareas\121-tarea-medium.sql
select 
	a.*,
	comment_replies(a.post_id) as replies
from comments a
where comment_parent_id is null;


