# Quest 01: Discover

**Time:** about 45 minutes | **XP:** 100
**Prerequisite:** Week 0 (Quests 0.1 to 0.5)

## Why this matters

You can't query what you can't find. Every Chekhub customer has their own BigQuery dataset, and guessing names wastes time. By the end, you'll find your way around any BigQuery project without help.

BigQuery names things in three levels: `project.dataset.table`. A "dataset" is also called a "schema", which is why the metadata views are named `INFORMATION_SCHEMA`.

---

## Step 0: Predict (BEFORE running anything)

Write your guesses and commit them first:

- How many customer datasets do I think exist? **___**
- Will my smallest customer have more or fewer than 10,000 rows in `tasks_tickets_v2`? **___**
- How many tables do I think one customer dataset has? **___**

---

## 1. See it (on public data)

BigQuery describes itself through special views. Try these on Google's public dataset:

```sql
-- What tables are in this dataset?
SELECT table_name
FROM `bigquery-public-data.usa_names.INFORMATION_SCHEMA.TABLES`;
```

```sql
-- What columns does one table have?
SELECT column_name, data_type
FROM `bigquery-public-data.usa_names.INFORMATION_SCHEMA.COLUMNS`
WHERE table_name = 'usa_1910_current';
```

The pattern is `` `project.dataset.INFORMATION_SCHEMA.VIEW_NAME` ``. A **dataset-level** view tells you about that dataset's tables and columns.

---

## 2. Tweak it

1. Run the TABLES query again and add `ORDER BY table_name`.
2. In the COLUMNS query, remove the `WHERE` line. What happens? Why are there more rows?
3. Select `table_name, column_name, data_type` together in the COLUMNS query.
4. Compare the bytes estimate of these metadata queries with a `SELECT *` on a real table. Why are they so cheap?

---

## 3. Build it (on Chekhub's project)

First, confirm your project name in the BigQuery sidebar. It's the top-level entry. Use `{project}` below for whatever you see.

- **a)** List **every dataset** in the project. Save it as `bigquery/queries/01-list-datasets.sql`.

  <details>
  <summary>Hint 1 (80% XP)</summary>

  Datasets are called "schemata" in `INFORMATION_SCHEMA`. The view is a **project-level** one, so it sits one level up from the dataset-level views you just used.
  </details>

  <details>
  <summary>Hint 2 (60% XP)</summary>

  The name follows the same pattern: `` `{project}.INFORMATION_SCHEMA.SCHEMATA` ``. Look for the column `schema_name`.
  </details>

- **b)** Pick one dataset and list its tables. Use `{dataset}` in anything you commit.
- **c)** Count the rows in `tasks_tickets_v2` for at least three customers. Before you click Run, read the bytes estimate. Write down how it compares to Quest 0.1's `SELECT *`.
- **d)** Chekhub's docs say one row in `tasks_tickets_v2` is a **task**, not a ticket. Prove or disprove it with **two numbers from one query**. (You did this on paper in Quests 0.3 and 0.5.)

---

## Done when

- [ ] Predictions committed before running queries
- [ ] Your queries saved in `bigquery/queries/` (use `{dataset}` placeholders)
- [ ] Journal entry (`journal/01.md`)
- [ ] Reviewed with Claude, `PROGRESS.md` updated
- [ ] Committed: `quest-01: discover datasets`

## Stretch

Which of your predictions was the most wrong? Write one sentence about why your mental model was off.
