# Quest 0.2: Filtering and sorting

**Time:** about 45 minutes | **XP:** 100

**You'll learn:** `WHERE`, `AND` / `OR`, `IN`, `LIKE`, `BETWEEN`, `ORDER BY`, `DESC`.

**Why it matters at Chekhub:** nearly every real query starts with filters like `WHERE ticket_state = 'ACTIVE' AND ticket_canceled = FALSE`. Without them, results include deleted and canceled records and the numbers are wrong.

---

## 1. See it

```sql
SELECT name, year, number
FROM `bigquery-public-data.usa_names.usa_1910_current`
WHERE name = 'Mary' AND state = 'TX'
ORDER BY number DESC
LIMIT 10;
```

| Part | Meaning |
|---|---|
| `WHERE` | Keep only rows that match |
| `name = 'Mary'` | Text goes in **single quotes** |
| `AND` | Both conditions must be true (`OR` means either) |
| `ORDER BY number DESC` | Sort by `number`, biggest first (`ASC` is smallest first, and the default) |

The order matters: `SELECT`, then `FROM`, then `WHERE`, then `ORDER BY`, then `LIMIT`.

---

## 2. Tweak it

Predict first, then run.

1. Swap `'Mary'` for **your own first name**. How many rows come back?
2. Change `state = 'TX'` to another state.
3. Add `AND year >= 2000`. Then try `year BETWEEN 1990 AND 1999`.
4. Replace `state = 'TX'` with `state IN ('CA', 'NY', 'TX')`.
5. Try `WHERE name LIKE 'Ka%'`. (`%` means "anything can follow".) What do you get?
6. Change `DESC` to `ASC`. What's different?
7. **Break it.** Write `WHERE name = Mary` (no quotes). Read the error. What does BigQuery think `Mary` is?

---

## 3. Build it

- **a)** The 5 rows with the highest `number` for girls (`gender = 'F'`) in California in 2015.
- **b)** Every row where the name starts with `Zy` and `number` is greater than 50, sorted by name from A to Z.
- **c)** Rows for either the name `'Emma'` or the name `'Liam'`, in 2020, using `OR`. Then rewrite the same thing using `IN`.
- **d)** Predict, then check: if you put `AND` between two different names (`name = 'Emma' AND name = 'Liam'`), how many rows come back? Why?

---

## Chekhub connection

Boolean columns like `ticket_canceled` take `TRUE` or `FALSE` **without quotes**, unlike text. Write the filter you'd use to exclude canceled tickets. (You don't need to run it.)

---

## Done when

- [ ] All See, Tweak and Build steps done
- [ ] Queries saved in `bigquery/queries/0.2-where-order-by.sql`
- [ ] Journal entry (`journal/0.2.md`)
- [ ] Reviewed with Claude, `PROGRESS.md` updated
- [ ] Committed: `quest-0.2: where and order by`
