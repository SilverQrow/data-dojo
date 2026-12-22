# SQL syntax reference (BigQuery)

A quick-look card for when you're stuck on syntax. **Use it freely.** Syntax sticks through repetition, not memorization. Once it does, write your own cheatsheet in `sql-vs-nosql.md` and your own notes in `bigquery/notes.md`.

## Order of a query

```sql
SELECT   columns
FROM     table
WHERE    row filters
GROUP BY grouping columns
ORDER BY sort columns
LIMIT    row count;
```

You must write the parts in this order, and you can leave out the ones you don't need.

## Basics

```sql
SELECT name, year FROM `project.dataset.table` LIMIT 10;
SELECT * FROM `project.dataset.table` LIMIT 10;          -- all columns (costs more)
SELECT number AS babies FROM `project.dataset.table`;    -- rename a column
-- this is a comment
```

## Filtering (`WHERE`)

```sql
WHERE name = 'Mary'                    -- text: single quotes
WHERE year >= 2000                     -- numbers: no quotes
WHERE ticket_canceled = FALSE          -- booleans: TRUE / FALSE, no quotes
WHERE a = 1 AND b = 2                  -- both
WHERE a = 1 OR b = 2                   -- either
WHERE state IN ('CA', 'NY')            -- one of a list
WHERE year BETWEEN 1990 AND 1999       -- inclusive range
WHERE name LIKE 'Ka%'                  -- starts with "Ka"
WHERE completed_at IS NULL             -- NULL needs IS, never =
WHERE completed_at IS NOT NULL
```

## Sorting

```sql
ORDER BY number DESC      -- biggest first
ORDER BY name ASC         -- A to Z (default)
```

## Summarizing

```sql
COUNT(*)                  -- count rows
COUNT(DISTINCT col)       -- count unique values
SUM(col)  AVG(col)  MIN(col)  MAX(col)
```

```sql
SELECT state, SUM(number) AS babies
FROM `project.dataset.table`
GROUP BY state;
```

Every non-aggregated column in `SELECT` must appear in `GROUP BY`.

## Joins

```sql
SELECT t.title, m.name
FROM tickets AS t
JOIN members AS m ON t.owner_id = m.member_id;       -- only matches

FROM tickets AS t
LEFT JOIN members AS m ON t.owner_id = m.member_id;  -- keep all tickets; NULL if no match
```

## Temporary tables (CTEs)

```sql
WITH my_table AS (
  SELECT 1 AS id, 'a' AS label UNION ALL
  SELECT 2, 'b'
)
SELECT * FROM my_table;
```

## Look around (metadata)

```sql
SELECT schema_name FROM `project.INFORMATION_SCHEMA.SCHEMATA`;            -- datasets
SELECT table_name  FROM `project.dataset.INFORMATION_SCHEMA.TABLES`;      -- tables
SELECT column_name, data_type
FROM `project.dataset.INFORMATION_SCHEMA.COLUMNS`
WHERE table_name = 'my_table';                                            -- columns
```

## Reading errors

1. Look at the **line and column number**. BigQuery points at the problem.
2. Common causes: missing comma, missing quote or backtick, misspelled column, a column missing from `GROUP BY`.
3. Fix one thing, then rerun. Don't change five things at once.
