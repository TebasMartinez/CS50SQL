-- Write a SQL query to explore a question of your choice. This query should:
-- Involve at least one condition, using WHERE with AND or OR
SELECT "season", "title"
FROM "episodes"
WHERE "episode_in_season" = 1 AND "topic" IS NULL;
