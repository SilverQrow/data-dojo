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

1. Add a fourth ticket with `owner_id` **12**, a member who doesn't exist. Does the ticket appear in the result? the ticket does not appear because there is not a member with the member_id of 12 for it to match to.
2. Change `JOIN` to `LEFT JOIN`. Now what happens? What value shows up in the `owner` column? with LEFT JOIN now the title of the missing members ticket shows up in the fourth spot but the owner value for it is null.
3. Add a member 12 named 'Cleo'. Rerun. now an owner appears.
4. Swap the order: put `members` in the `FROM` and `tickets` in the `LEFT JOIN`. What changes? the rows shown change, this is because only the rows from members are now guaranteed of joining, so basically even if a member has no matching ticket, if LEFT JOIN is used for FROM members then the name will still show but with a null column for titles place. 
5. Add `COUNT(*)` and `GROUP BY m.name` to count tickets per owner. (You'll need to remove `t.title` from the `SELECT`. Why?) my guess is that it is because you have to then group it by titles as well. and when you do group it then it doesnt count how many tickkets you have per owner but it kind of counts each title.

<details>
<summary>What's the difference between JOIN and LEFT JOIN?</summary>

`JOIN` (an inner join) keeps only rows that match on **both** sides. `LEFT JOIN` keeps **every** row from the left table, and fills in `NULL` where there's no match. Missing tickets in a report often means someone used `JOIN` when they needed `LEFT JOIN`.
</details>

---

## 3. Build it

Using the same fake tables, write these yourself.

- **a)** List every ticket with its owner's name, **including** tickets whose owner doesn't exist. WITH tickets AS (
  SELECT 1 AS ticket_id, 'FIX chiller'
  AS title, 10 AS owner_id UNION ALL
  SELECT 2, 'Replace filter', 11 UNION ALL
  SELECT 3, 'Check UPS', 10 UNION ALL
  SELECT 4, 'Testing', 12      
),
members AS (
  SELECT 10 AS member_id, 'Ava' AS name UNION ALL
  SELECT 11, 'Ben' UNION ALL
  SELECT 13, 'Dan'
)
SELECT t.title,  m.name AS owner
FROM tickets AS t
LEFT JOIN members AS m
  ON t.owner_id = m.member_id
- **b)** For each owner name, how many tickets do they have? 

WITH tickets AS (
  SELECT 1 AS ticket_id, 'FIX chiller'
  AS title, 10 AS owner_id UNION ALL
  SELECT 2, 'Replace filter', 11 UNION ALL
  SELECT 3, 'Check UPS', 10 UNION ALL
  SELECT 4, 'Testing', 12 UNION ALL
  SELECT 5, 'Check UPS', 10     
),
members AS (
  SELECT 10 AS member_id, 'Ava' AS name UNION ALL
  SELECT 11, 'Ben' UNION ALL
  SELECT 13, 'Dan'
)
SELECT COUNT(DISTINCT t.ticket_id),  m.name AS owner
FROM members as m
LEFT JOIN tickets as t
  ON t.owner_id = m.member_id
  GROUP BY m.name
- **c)** **The bridge table.** Chekhub links tickets to teams through a middle table. Add two new fake tables yourself: 
  - `teams` with columns `team_id` and `team_name` (create 2 teams)
  - `participants` with columns `ticket_id` and `team_id` (link each ticket to a team)

  Then write one query that shows **ticket title and team name**. You'll need to join **three** tables: `tickets`, then `participants`, then `teams`.

WITH tickets AS (
  SELECT 1 AS ticket_id, 'FIX chiller'
  AS title, 10 AS owner_id UNION ALL
  SELECT 2, 'Replace filter', 11 UNION ALL
  SELECT 3, 'Check UPS', 12 UNION ALL
  SELECT 4, 'Testing', 13      
),
members AS (
  SELECT 10 AS member_id, 'Ava' AS name UNION ALL
  SELECT 11, 'Ben' UNION ALL
  SELECT 12, 'Brian' UNION ALL
  SELECT 13, 'Dan'
),
teams AS (
  SELECT 1 AS team_id, 'Engineers' AS team_name UNION ALL
  SELECT 2, 'Testers'
),
participants AS (
  SELECT 1 AS ticket_id, 1 AS team_id UNION ALL
  SELECT 3, 1 UNION ALL
  SELECT 4, 2
)
SELECT t.title AS ticket_title, tm.team_name AS team_name
FROM tickets AS t
LEFT JOIN participants AS p
  ON t.ticket_id = p.ticket_id 
LEFT JOIN teams AS tm
  ON p.team_id = tm.team_id
---

## Chekhub connection

There is no `team_id` column on `tasks_tickets_v2`, and no `assignee_id`. You'                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                d reach a team through `participants_v2`, exactly like part (c). That's why this quest exists.

---
     
## Done when

- [ ] All See, Tweak and Build steps done (especially part c)
- [ ] Queries saved in `bigquery/queries/0.4-joins.sql`
- [ ] Journal entry (`journal/0.4.md`)
- [ ] Reviewed with Claude, `PROGRESS.md` updated
- [ ] Committed: `quest-0.4: joins`
