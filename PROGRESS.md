# Progress

**Current belt:** White
**Total XP:** 320

## XP rules

- A completed quest: **100 XP** (minus hint-ladder penalties, see README)
- Boss fight: **300 XP**
- Streak bonus: **+25 XP** for each day in a row after day 3
- Teach-back bonus: **+50 XP** for explaining a concept to a teammate

## Quest log

| # | Quest | Date | XP | Hint level used | One-line takeaway |
|---|---|---|---|---|---|
| 0.1 | First SELECT | 2026-12-19 | 80 | 1 | LIMIT doesn't cut bytes scanned; one row = babies per name, gender, state, year |
| 0.2 | WHERE and ORDER BY | 2026-12-22 | 60 | 2 | AND is evaluated before OR, so use parentheses; quotes mean text, no quotes means a column |
| 0.3 | COUNT, SUM, GROUP BY | 2026-12-24 | 60 | 2 | COUNT(*) counts rows, SUM(number) counts babies; know the grain before counting; WHERE adds a column to read, it doesn't cut bytes |
| 0.4 | JOINs with fake tables | 2026-12-24 | 60 | 2 | LEFT JOIN keeps every row from FROM; COUNT(column) skips NULLs |
| 0.5 | Same ticket, two shapes | 2026-12-25 | 60 | 2 | One row = one task; status text must match exactly |
| **Boss 0** | Five questions, blank file | | | | |
| 01 | Discover | | | | |
| 02 | Schemas, NULLs, default filters | | | | |
| 03 | Tasks vs tickets | | | | |
| 04 | Bridge-table joins | | | | |
| 05 | Durations and aggregates | | | | |
| 06 | Window functions | | | | |
| 07 | Cost awareness | | | | |
| **Boss 1** | PM compliance from scratch | | | | |
| 08 | Read a real Mongo service | | | | |
| 09 | CRUD in mongosh | | | | |
| 10 | find vs aggregate | | | | |
| 11 | Aggregation pipelines | | | | |
| 12 | Indexes and explain() | | | | |
| 13 | Embed vs reference | | | | |
| **Boss 2** | 10x faster query | | | | |
| 14 | Trace one ticket | | | | |
| 15 | The sync pipeline | | | | |
| 16 | Same question, both systems | | | | |
| 17 | SQL vs NoSQL in my words | | | | |
| **Boss 3** | Both-worlds showdown | | | | |
| **Capstone** | Ship a real fix | | | | |

## Mistakes I never want to make twice

(Add one line every time a query fails or surprises you.)

- `bigquery.jobs.create` permission error: queries must run in a project I have access to (check the project picker and account). Fix: (fill in what worked)
- A missing comma (`SELECT name number`) doesn't error. It silently aliases `name` as `number`. Always use `AS`.
- `AND` binds tighter than `OR`. `A OR B AND C` means `A OR (B AND C)`. Always put parentheses around an `OR` group: `(A OR B) AND C`.
- No quotes means BigQuery looks for a column of that name ("Unrecognized name"). Text needs single quotes.
- `LIMIT` only caps the rows shown. It doesn't tell me how many rows match.
- `COUNT(*)` counts rows, not the thing inside them (babies, tasks). Know the grain first.
- `WHERE` doesn't make BigQuery read less. It adds the filter column to the bytes read.
- If I change a column in `SELECT` and `GROUP BY`, change `ORDER BY` too, or it errors.
- Column names must be exact (`ticket_number`, not `ticket`).
- A plain `JOIN` after a `LEFT JOIN` can silently drop the rows the first one saved.
- `COUNT(*)` counts the `NULL` row too. Count an ID column instead.
- Text filters must match exactly (`IN_PROGRESS`, not `IN PROGRESS`). A wrong value doesn't error.
