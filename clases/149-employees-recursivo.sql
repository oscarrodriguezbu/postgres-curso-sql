-- crear una tabla employees antes de usar este codigo con cambos id, name y report_to y llenarlas, todos tienen id del 1 al 10, reports_to
-- tiene null solo el jefe, el resto colocan un id de forma gerarquica y se colocan los ids de la misma tabla

select * from employees;

WITH RECURSIVE bosses as (
	-- Init
		select id, name, reports_to from employees where id = 5
	UNION
	-- Recursive
	select employees.id, employees.name, employees.reports_to from employees
		INNER JOIN bosses on bosses.id = employees.reports_to
)
select * from bosses;

