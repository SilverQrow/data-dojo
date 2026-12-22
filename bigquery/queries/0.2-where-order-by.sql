-- Quest 0.2: filtering and sorting
-- Practice data: Google's public dataset (no customer data)

-- Build (a): top 5 rows for girls in California in 2015
SELECT name, year, number, gender
FROM `bigquery-public-data.usa_names.usa_1910_current`
WHERE state = 'CA' AND year = 2015 AND gender = 'F'
ORDER BY number DESC
LIMIT 5;

-- Build (b): every row where name starts with Zy and number > 50, A to Z
-- NOTE: the question asked for EVERY row. Remove the LIMIT and see how many come back.
SELECT *
FROM `bigquery-public-data.usa_names.usa_1910_current`
WHERE name LIKE 'Zy%' AND number > 50
ORDER BY name ASC
LIMIT 5;

-- Build (c), version 1 using OR: THIS ONE HAS A BUG.
-- AND is evaluated before OR, so this means: Emma (any year) OR (Liam AND 2020).
-- Emma rows from other years leak in.
SELECT name, year, number, gender
FROM `bigquery-public-data.usa_names.usa_1910_current`
WHERE name = 'Emma' OR name = 'Liam' AND year = 2020
ORDER BY number DESC
LIMIT 5;

-- Build (c), version 1 FIXED: write it here with parentheses.
-- Check: every row returned should have year = 2020.
-- TODO (mine to write):


-- Build (c), version 2 using IN: correct
SELECT name, year, number, gender
FROM `bigquery-public-data.usa_names.usa_1910_current`
WHERE name IN ('Emma', 'Liam') AND year = 2020
ORDER BY number DESC
LIMIT 5;

-- Build (d): name = 'Emma' AND name = 'Liam' returns 0 rows.
-- One row holds one name, so it can't equal both at once.

-- Chekhub connection: exclude canceled tickets
--   WHERE ticket_canceled = FALSE
