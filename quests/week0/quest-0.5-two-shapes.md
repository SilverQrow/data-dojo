# Quest 0.5: Same ticket, two shapes

**Time:** about 45 minutes | **XP:** 100

**You'll learn:** what a MongoDB document looks like, how to read one, and how the *same data* becomes flat rows in BigQuery. No tools needed for the first half. This is the heart of "SQL vs NoSQL".

---

## 1. See it: a document

MongoDB stores each ticket as one **document**, which looks like JSON. Here's a simplified one with fake values, shaped like Chekhub's real tickets:

```json
{
  "ticket_number": "PM-00042",
  "ticket_resource_type": "pm",
  "state": "ACTIVE",
  "status": "IN_PROGRESS",
  "organization": { "_id": "org_1", "name": "Example Org" },
  "tasks": [
    {
      "element": { "_id": "el_1", "name": "Chiller 1", "template_name": "Chiller" },
      "participant": { "_id": "m_10", "name": "Ava", "type": "member" },
      "status": "COMPLETED"
    },
    {
      "element": { "_id": "el_2", "name": "UPS A", "template_name": "UPS" },
      "participant": { "_id": "t_3", "name": "Electrical Team", "type": "team" },
      "status": "IN_PROGRESS"
    }
  ]
}
```

Notice:
- `{ }` is an **object** (a set of named fields). `[ ]` is an **array** (a list).
- Objects can sit **inside** objects (`organization`), and lists of objects can sit inside a document (`tasks`). This is called **nesting** or **embedding**.
- You reach inside with dots: `organization.name`, `tasks[0].element.name`.

---

## 2. Tweak it: read the document

Answer these by reading, with no tools:

1. How many tasks does this ticket have? 2
2. What is the name of the participant on the second task? Electrical Team
3. What's the full path (using dots) to the first task's element template name? 'tasks[0].element.template_name'
4. What's the status of the whole ticket, and what's the status of each task? Are they the same? they are not the same, the ticket is in progress despite the first task being complete because the second task is in progress.

---

## 3. Build it: flatten it

BigQuery wants **flat tables**: one row per task, with no nesting. Write out (in a Markdown table, in your journal) the rows this single document would become, with columns:

`ticket_number | ticket_status | organization_name | element_name | participant_name | task_status`

Then answer:

- **a)** How many rows did one ticket become? 2 rows.
- **b)** Which values got **repeated** across rows? ticket_number, ticket_status, and organization_name.
- **c)** What does the repetition cost you? What does it make easier? it means that if something changed then you would need to change every single row, in the document each row already has all of the ticket information so you can easly index and access it.
- **d)** In MongoDB, one read returns the whole ticket with all its tasks. What would you have to do in a flat-table world to get the same thing? (Think back to Quest 0.4.) you would need to use JOIN and the ticket_number column would be what you use to JOIN them. 
- **e)** In your own words: why might an app want documents, while an analyst wants flat rows? someone using an app wants to be able to access all of the ticket information right away in an easily viewable format without needing to compare that ticket historically to others while an analyst or manager wants to get a birds eye view of the data and draw big comparisons to optimize the company so they would like an SQL data structure better while the Technician wanting fast and easy access wants a NoSQL database.

---

## Bonus: prove it with SQL

Build your two rows as a fake table, like in Quest 0.4 (`WITH ... UNION ALL`). Then write one query that returns both:

- the number of **tasks** (`COUNT(*)`)
- the number of **tickets** (`COUNT(DISTINCT ticket_number)`)

You should get 2 and 1.

WITH tasks AS (
  SELECT 'PM-00042' AS ticket_number, 'Chiller 1' AS element_name, 'COMPLETED' AS task_status UNION ALL
  SELECT 'PM-00042', 'UPS A', 'IN_PROGRESS'
)

SELECT COUNT(*), COUNT(DISTINCT tasks.ticket_number)
FROM tasks


---

## Done when

- [ ] Read-the-document questions answered
- [ ] Flattened table written, with questions (a) to (e) answered
- [ ] Bonus query saved in `bigquery/queries/0.5-two-shapes.sql`
- [ ] Journal entry (`journal/0.5.md`)
- [ ] Reviewed with Claude, `PROGRESS.md` updated
- [ ] Committed: `quest-0.5: two shapes`

---

## After this: Boss 0

Five questions about public data, from a blank file, no examples. I'll write it when you finish Quest 0.5.
