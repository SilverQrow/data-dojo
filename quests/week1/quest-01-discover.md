# Quest 01: Discover

**Belt:** White to Yellow | **Time:** about 30 minutes | **XP:** 100

## Why this matters

You can't query what you can't find. Every Chekhub customer has their own BigQuery dataset, and guessing names wastes time. By the end, you'll find your way around any BigQuery project without help.

## Concepts

BigQuery names things in three levels: `project.dataset.table`. A "dataset" is also called a "schema", which is why the metadata views are named `INFORMATION_SCHEMA`.

---

## Step 1: Predict (do this BEFORE running anything)

Write your guesses here, then commit them before you look anything up:

- How many customer datasets do I think exist? **___**
- Will my smallest customer have more or fewer than 10,000 rows in `tasks_tickets_v2`? **___**
- How many tables do I think one customer dataset has? **___**

## Step 2: Find the datasets

Write a query that lists every dataset in the project. Save it in `bigquery/queries/01-list-datasets.sql`.

<details>
<summary>Hint 1 (80% XP)</summary>

BigQuery keeps metadata about itself in special views called `INFORMATION_SCHEMA`. Datasets are called "schemata" there.
</details>

<details>
<summary>Hint 2 (60% XP)</summary>

The view lives at project level, so the name is `` `your-project.INFORMATION_SCHEMA.SCHEMATA` ``. Look for the `schema_name` column.
</details>

## Step 3: List one dataset's tables

Pick one dataset and list its tables. Save it as `bigquery/queries/01-list-tables.sql`. Use `{dataset}` as a placeholder in anything you commit.

<details>
<summary>Hint 1 (80% XP)</summary>

There's an `INFORMATION_SCHEMA` view for tables, but this one lives inside the dataset, not the project.
</details>

## Step 4: Count rows, and read the cost estimate

Count the rows in `tasks_tickets_v2` for at least three customers. Before you click Run, look at the **"This query will process X when run"** note in the BigQuery console.

Answer in your journal:
- How many bytes did a `COUNT(*)` say it would process?
- How about `SELECT *` on the same table?
- Why do you think they're different?

## Step 5: Tasks vs tickets

Chekhub's notes say one row in `tasks_tickets_v2` is a **task**, not a ticket. Prove it (or disprove it) with two numbers from the same table. Save it as `bigquery/queries/01-tasks-vs-tickets.sql`.

<details>
<summary>Hint 2 (60% XP)</summary>

You need two aggregates in one query: one that counts every row, and one that counts unique ticket numbers.
</details>

---

## Done when

- [ ] Predictions committed before running queries
- [ ] Three `.sql` files saved in `bigquery/queries/`
- [ ] Journal entry written (`journal/TEMPLATE.md`, copy it to `journal/01.md`)
- [ ] Reviewed with Claude
- [ ] `PROGRESS.md` updated
- [ ] Committed: `quest-01: discover datasets`

## Stretch

Which of your predictions was the most wrong? Write one sentence about why your mental model was off.
