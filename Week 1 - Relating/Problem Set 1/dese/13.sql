-- In 13.sql, write a SQL query to answer a question you have about the data! The query should:
-- Involve at least one JOIN or subquery
SELECT "districts"."name", "staff_evaluations"."needs_improvement"
FROM "districts"
INNER JOIN "staff_evaluations" ON "districts"."id" = "staff_evaluations"."district_id";
