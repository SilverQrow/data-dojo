-- Quest 0.3: COUNT, SUM, GROUP BY
-- Practice data: Google's public dataset (no customer data)

-- Tweak 1: when I swap year for state in SELECT and GROUP BY, ORDER BY must change too,
-- or BigQuery errors (year is no longer grouped or aggregated).

-- Tweak 2: COUNT(*) counts ROWS; SUM(number) counts BABIES.
--   SUM(number) = 319,731,698   COUNT(*) = 6,311,504  (about 50 babies per row)

-- Tweak 4: removing WHERE lowered the bytes estimate, because with
-- WHERE name = 'Mary' BigQuery must also read the `name` column.

-- Tweak 6: adding `name` to SELECT without GROUP BY errors:
-- "SELECT list expression references column name which is neither grouped nor aggregated"

-- Build (a): total babies with my first name, all years and states
-- Result: 80,498
SELECT SUM(number) AS babies
FROM `bigquery-public-data.usa_names.usa_1910_current`
WHERE name = 'Kaleb';

-- Build (b): year with the most births overall
-- Result: 1957
SELECT year, SUM(number) AS babies
FROM `bigquery-public-data.usa_names.usa_1910_current`
GROUP BY year
ORDER BY babies DESC
LIMIT 1;

-- Build (c): how many different names exist
-- Result: 32,403
SELECT COUNT(DISTINCT name) AS diffnames
FROM `bigquery-public-data.usa_names.usa_1910_current`;

-- Build (d): rows and babies per gender
-- Result:
--   F: 3,510,324 rows, 153,512,251 babies
--   M: 2,801,180 rows, 166,219,447 babies
SELECT gender, COUNT(*) AS grains, SUM(number) AS babies
FROM `bigquery-public-data.usa_names.usa_1910_current`
GROUP BY gender
ORDER BY gender;

-- Build (e): COUNT(*) vs SUM(number) over the whole table
-- SUM(number) is much bigger (319,731,698 vs 6,311,504) because each row
-- already holds many babies.
SELECT COUNT(*) AS row_count, SUM(number) AS babies
FROM `bigquery-public-data.usa_names.usa_1910_current`;

-- Chekhub connection (not run yet; Quest 03 runs it for real).
-- One row in tasks_tickets_v2 is a TASK:
--   tasks:   COUNT(*)
--   tickets: COUNT(DISTINCT ticket_number)
-- SELECT COUNT(*) AS tasks, COUNT(DISTINCT ticket_number) AS tickets
-- FROM `{project}.{dataset}.tasks_tickets_v2`;
