SELECT city, COUNT(*) AS "NUMBER of PUblic Schools"
FROM schools
WHERE type = 'Public School'
GROUP BY city 
HAVING COUNT(*) <= 3
ORDER BY COUNT(*) DESC, city ASC;