SELECT
	now(), -- es la cominacion de CURRENT_DATE y CURRENT_TIME
	CURRENT_DATE,
	CURRENT_TIME,
	date_part('hours', now()) AS hours,
	date_part('minutes', now()) AS minutes,
	date_part('seconds', now()) AS seconds,
	date_part('days', now()) AS days,
	date_part('months', now()) AS months,
	date_part('years', now()) AS years;