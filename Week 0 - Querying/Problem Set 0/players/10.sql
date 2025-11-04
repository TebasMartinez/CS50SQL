-- Write SQL query to answer a question of your choice. This query should:
-- Make use of AS to rename a column
-- Involve at least condition, using WHERE
-- Sort by at least one column using ORDER BY
SELECT DISTINCT "birth_year"
FROM "players"
WHERE "birth_country" != 'USA'
ORDER BY "birth_year" ASC;
