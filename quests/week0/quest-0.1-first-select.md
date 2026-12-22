# Quest 0.1: Your first SELECT

**Time:** about 45 minutes | **XP:** 100

**You'll learn:** `SELECT`, `FROM`, `LIMIT`, aliases (`AS`), and how to read an error message.

We practice on Google's **free public data**, not Chekhub's. You can't break anything.

---

## Setup (5 minutes)

1. Open the BigQuery console in your browser.
2. Click the **+** to open a new SQL query tab.
3. In the top right of the editor, you'll see a note like "This query will process X when run." You'll learn to read it.

---

## 1. See it

The table `usa_1910_current` has one row for every combination of name, state, gender and year (US baby names, 1910 to now). Paste this and click **Run**:

```sql
SELECT name, number
FROM `bigquery-public-data.usa_names.usa_1910_current`
LIMIT 10;
```

What each part does:

| Part | Meaning |
|---|---|
| `SELECT name, number` | Which **columns** I want |
| `FROM ...` | Which **table** to read |
| `` `...` `` (backticks) | Needed around the table name because it contains a hyphen |
| `LIMIT 10` | Only give me 10 rows |
| `;` | End of the statement |

The full table name has three parts: `project.dataset.table`. Here, the project is `bigquery-public-data`, the dataset is `usa_names`, and the table is `usa_1910_current`. Chekhub's names follow the same pattern.

Before you click Run next time, look at the **bytes estimate** in the top right.

---

## 2. Tweak it

Change one thing at a time. **Predict the result before each run**, then check.

1. Add more columns: `SELECT name, number, state, gender, year`.
2. Change `LIMIT 10` to `LIMIT 3`. Then to `LIMIT 1000`.
3. Rename a column on output: `number AS babies`.
4. Replace the column list with `*` (which means "all columns"). Compare the bytes estimate with the 2-column version. Why might it be bigger?
5. **Break it on purpose.** Do each of these and read the error message carefully:
   - delete one backtick
   - misspell `name` as `nam`
   - remove the comma between two columns

Reading errors is a real skill. The message usually tells you exactly where the problem is.

<details>
<summary>Answer for tweak 4 (try it first)</summary>

BigQuery stores data **by column** and bills for the columns you read. `SELECT *` reads every column, so it scans more data and costs more. On a big Chekhub table, that difference is real money.
</details>

---

## 3. Build it

Write these yourself. No examples this time. Use `cheatsheets/sql-syntax-reference.md` if you need to.

- **a)** Show only `name` and `year`, 5 rows.
- **b)** Show all columns, 3 rows. Write down how many bytes it estimated.
- **c)** Click the table in the left sidebar and open the **Schema** tab. List each column with its type. Which are text (`STRING`) and which are numbers (`INT64`)?
- **d)** What does *one row* of this table mean? Write it in one sentence. (This is called the table's **grain**. It's the most important question to ask about any table.)

---

## Done when

- [x] Ran the See example
- [x] Did all 5 tweaks (including the 3 deliberate errors)
- [x] Saved your Build queries in `bigquery/queries/0.1-first-select.sql`
- [ ] Journal entry written (copy `journal/TEMPLATE.md` to `journal/0.1.md`)
- [x] Reviewed with Claude
- [x] `PROGRESS.md` updated
- [ ] Committed: `quest-0.1: first select`
