-- Write a SQL query to answer a question of your choice about the prints. The query should:
-- Make use of AS to rename a column
-- Involve at least one condition, using WHERE
-- Sort by at least one column, using ORDER BY

SELECT "english_title" AS "title",
        "artist"
FROM "views"
WHERE "brightness" > 0.4
ORDER BY "brightness" ASC;
