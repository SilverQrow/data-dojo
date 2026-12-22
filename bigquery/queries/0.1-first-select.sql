-- Quest 0.1: first select
-- Practice data: Google's public dataset (no customer data)

-- (a) Only name and year, 5 rows.
-- Bytes estimate: 95.56 MB (LIMIT did not reduce it)
SELECT name, year
FROM `bigquery-public-data.usa_names.usa_1910_current`
LIMIT 5;

-- (b) All columns, 3 rows.
-- Bytes estimate: 185.85 MB (about 2x, not 2.5x, for 5 columns instead of 2)
SELECT *
FROM `bigquery-public-data.usa_names.usa_1910_current`
LIMIT 3;

-- (c) Schema
--   STRING: state, gender, name
--   INT64:  year, number

-- (d) Grain (what one row means)
--   One row = the number of babies of a given gender, given a given name,
--   born in a given state in a given year.

-- Tweak 5: errors I caused on purpose
--   1. Missing backtick -> "Syntax error: Unclosed identifier literal at [2:6]"
--   2. Misspelled name as nam -> "Unrecognized name: nam; Did you mean name? at [1:8]"
--   3. Missing comma (SELECT name number) -> NO error. BigQuery treated `number`
--      as an alias for `name`, so I got one column of names labeled "number".
--      A silent bug. Use AS to make aliases deliberate.
