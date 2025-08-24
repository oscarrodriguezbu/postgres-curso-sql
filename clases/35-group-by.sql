

SELECT
	count(*) AS total_users,
	MIN( followers ) as min_followers,
	MAX( followers ) as max_followers,
	ROUND(  AVG( followers ) ) as avg_followers,
	SUM(followers) / count(*) as avg_manual --forma manual
FROM
	users;


select first_name, last_name, followers 
from users
where followers = 4 or followers = 4999;


SELECT
	count(*), -- No se pueden dejar estos campos sin el group by
	followers  -- No se pueden dejar estos campos sin el group by
FROM
	users
WHERE
	followers = 4
	OR followers = 4999
GROUP BY
	followers;

SELECT
	count(*),
	followers
FROM
	users
WHERE
	followers BETWEEN 4500 AND 4999
GROUP BY
	followers
ORDER BY
	followers DESC;


