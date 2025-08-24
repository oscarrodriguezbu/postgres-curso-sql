-- Seccion 13

-- Las vistas son para reutilizar las consultas complejas y no tener que escribir todo de nuevo
create or replace view comments_per_week as 
select date_trunc('week', posts.created_at) as weeks, 
	sum( claps.counter ) as total_claps,
	count( distinct posts.post_id ) as number_of_posts,
	count(*) as number_of_claps
from posts
INNER join claps on claps.post_id = posts.post_id
GROUP by weeks
order by weeks desc;


drop VIEW comments_per_week; -- por si acaso, tambien se puede hacer un alter views pero puede que no sea facil y lo mejor es hacer el drop

-- ------------

create or replace view comme/nts_per_week as 
select date_trunc('week', posts.created_at) as weeks, 
	sum( claps.counter ) as total_claps,
	count( distinct posts.post_id ) as number_of_posts,
	count(*) as number_of_claps
from posts
INNER join claps on claps.post_id = posts.post_id
GROUP by weeks
order by weeks desc;


select * from claps where post_id = 1;

select * FROM comments_per_week;


-- ------------

-- ------------ VISTAS MATERIALIZADAS: ES UNA COPIA DE UNA VISTA EN MEMORIA

create MATERIALIZED view comments_per_week_mat as 
select date_trunc('week', posts.created_at) as weeks, 
	sum( claps.counter ) as total_claps,
	count( distinct posts.post_id ) as number_of_posts,
	count(*) as number_of_claps
from posts
INNER join claps on claps.post_id = posts.post_id
GROUP by weeks
order by weeks desc;


select * from comments_per_week;

select * from comments_per_week_mat;

-- Las vistas materializadas guardan el estado de un punto de la base de datos, se pueden refrescar para actualizar su informacion
REFRESH MATERIALIZED view comments_per_week_mat;

select * from posts where post_id = 1;

