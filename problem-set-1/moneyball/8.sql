SELECT salaries.salary
FROM salaries
JOIN performances
    ON salaries.player_id = performances.player_id
    AND salaries.team_id = performances.team_id
    AND salaries.year = performances.year
WHERE performances.year = 2001
AND performances.HR = (
    SELECT MAX(HR)
    FROM performances
    WHERE year = 2001
);