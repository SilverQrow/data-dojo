# Quest 0.3: Summarizing data

**Time:** about 60 minutes | **XP:** 100

**You'll learn:** `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `GROUP BY`, `COUNT(DISTINCT ...)`.

**Why it matters at Chekhub:** every dashboard number (PM on-time rate, tickets per team) is a summary. And the most common Chekhub mistake is confusing `COUNT(*)` with `COUNT(DISTINCT ticket_number)`. You'll see why in this quest.

---

## 1. See it

```sql
SELECT year, SUM(number) AS babies
FROM `bigquery-public-data.usa_names.usa_1910_current`
WHERE name = 'Mary'
GROUP BY year
ORDER BY year;
```

| Part | Meaning |
|---|---|
| `SUM(number)` | Add up `number` across a group of rows |
| `GROUP BY year` | Make one group per year |
| `AS babies` | Name the result column |

**The rule:** every column in `SELECT` must either be inside an aggregate (like `SUM`) or listed in `GROUP BY`. Here, `year` is grouped and `number` is summed.

---

## 2. Tweak it

Predict first, then run.

1. Replace `year` with `state` in both the `SELECT` and the `GROUP BY`. What changes?
2. Add `COUNT(*) AS row_count` next to the `SUM`. Why are the two numbers so different?
3. Try `MAX(number)`, `MIN(number)` and `AVG(number)` in place of the `SUM`.
4. Remove the `WHERE` line. How does the result change? What happened to the bytes estimate?
5. Add `ORDER BY babies DESC LIMIT 5` instead of ordering by year.
6. **Break it.** Add `name` to the `SELECT` but not to the `GROUP BY`. Read the error.

---

## 3. Build it

- **a)** The total number of babies born with your first name, across all years and states.
- **b)** Which single year had the most births overall? (Sum by year, sort, limit.)
- **c)** How many *different* names exist in the table? (Look up `COUNT(DISTINCT ...)`.)
- **d)** For each gender, how many rows are there, and how many babies in total?
- **e)** **Predict, then check:** `COUNT(*)` and `SUM(number)` over the whole table. Which is bigger? Why?

---

## Chekhub connection

In Chekhub's `tasks_tickets_v2`, one row is a **task**, not a ticket. A PM ticket with 5 assets makes 5 rows.

Using what you just learned about `COUNT(*)` vs `COUNT(DISTINCT ...)`, how would you count **tasks** versus **tickets**? Write both expressions in your journal. (You'll run them for real in Quest 03.)

---

## Done when

- [ ] All See, Tweak and Build steps done
- [ ] Queries saved in `bigquery/queries/0.3-group-by.sql`
- [ ] Journal entry (`journal/0.3.md`)
- [ ] Reviewed with Claude, `PROGRESS.md` updated
- [ ] Committed: `quest-0.3: group by`
