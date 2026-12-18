# BigQuery

My queries and notes. Keep this folder clean and useful, since I'll reuse it at work.

## Structure

```
bigquery/
├── queries/    <- .sql files, numbered by quest (01-list-datasets.sql)
└── notes.md    <- gotchas, in my own words
```

## Conventions

- Use `{dataset}` placeholders. Never save a real customer name in a committed file.
- Start every file with a comment: what question does this answer?
- Fully qualify tables: `` `project.dataset.table` ``.
- Prefer explicit column lists over `SELECT *`. It's cheaper and clearer.

## Habits to build

1. Check the "bytes processed" estimate before every run.
2. Inspect `INFORMATION_SCHEMA.COLUMNS` before querying an unfamiliar table.
3. Check that a table has data before writing a complex query.
4. Know the grain of the table (what does one row mean?).
