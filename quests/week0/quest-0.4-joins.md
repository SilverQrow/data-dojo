# Quest 0.4: JOINs with fake tables

**Time:** about 60 to 75 minutes | **XP:** 100

**You'll learn:** `WITH` (CTEs), `UNION ALL`, `JOIN`, `LEFT JOIN`, and the **bridge table** pattern.

**Why it matters at Chekhub:** data is split across tables. A ticket stores an owner's ID, not their name. To see the name, you join to the members table. Team assignment goes through a bridge table, and this trips up almost every newcomer.

Here we build tiny fake tables right inside the query, shaped like Chekhub's. No real data, no risk.

---

## 1. See it

```sql
WITH tickets AS (
  SELECT 1 AS ticket_id, 'Fix chiller' AS title, 10 AS owner_id UNION ALL
  SELECT 2, 'Replace filter', 11 UNION ALL
  SELECT 3, 'Check UPS', 10
),
members AS (
  SELECT 10 AS member_id, 'Ava' AS name UNION ALL
  SELECT 11, 'Ben'
)
SELECT t.title, m.name AS owner
FROM tickets AS t
JOIN members AS m
  ON t.owner_id = m.member_id;
```

| Part | Meaning |
|---|---|
| `WITH tickets AS (...)` | Create a temporary named table for this query only |
| `UNION ALL` | Stack rows on top of each other |
| `tickets AS t` | Give a table a short nickname |
| `JOIN ... ON t.owner_id = m.member_id` | Match each ticket to the member whose ID equals its `owner_id` |

The `ON` line is the heart of a join: *which column matches which*.

---

## 2. Tweak it

Predict first, then run.

1. Add a fourth ticket with `owner_id` **12**, a member who doesn't exist. Does the ticket appear in the result?
2. Change `JOIN` to `LEFT JOIN`. Now what happens? What value shows up in the `owner` column?
3. Add a member 12 named 'Cleo'. Rerun.
4. Swap the order: put `members` in the `FROM` and `tickets` in the `LEFT JOIN`. What changes?
5. Add `COUNT(*)` and `GROUP BY m.name` to count tickets per owner. (You'll need to remove `t.title` from the `SELECT`. Why?)

<details>
<summary>What's the difference between JOIN and LEFT JOIN?</summary>

`JOIN` (an inner join) keeps only rows that match on **both** sides. `LEFT JOIN` keeps **every** row from the left table, and fills in `NULL` where there's no match. Missing tickets in a report often means someone used `JOIN` when they needed `LEFT JOIN`.
</details>

---

## 3. Build it

Using the same fake tables, write these yourself.

- **a)** List every ticket with its owner's name, **including** tickets whose owner doesn't exist.
- **b)** For each owner name, how many tickets do they have?
- **c)** **The bridge table.** Chekhub links tickets to teams through a middle table. Add two new fake tables yourself:
  - `teams` with columns `team_id` and `team_name` (create 2 teams)
  - `participants` with columns `ticket_id` and `team_id` (link each ticket to a team)

  Then write one query that shows **ticket title and team name**. You'll need to join **three** tables: `tickets`, then `participants`, then `teams`.

---

## Chekhub connection

There is no `team_id` column on `tasks_tickets_v2`, and no `assignee_id`. You'd reach a team through `participants_v2`, exactly like part (c). That's why this quest exists.

---

## Done when

- [ ] All See, Tweak and Build steps done (especially part c)
- [ ] Queries saved in `bigquery/queries/0.4-joins.sql`
- [ ] Journal entry (`journal/0.4.md`)
- [ ] Reviewed with Claude, `PROGRESS.md` updated
- [ ] Committed: `quest-0.4: joins`
