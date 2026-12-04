SELECT COUNT(*)
FROM players
WHERE (bats = 'R' AND throws = 'L')
OR (bats = 'L' and throws = 'R');