SELECT
    districts.name,
    districts.city,
    staff_evaluations.unsatisfactory
FROM districts
JOIN staff_evaluations
    ON districts.id = staff_evaluations.district_id
WHERE districts.type = 'Public School District'
ORDER BY staff_evaluations.unsatisfactory DESC,
         districts.name ASC
LIMIT 10;