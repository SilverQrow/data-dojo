# Roadmap

Starting from zero. Five weeks: a syntax foundation week, then four weeks of Chekhub-specific skill. Each week ends with a **boss fight**.

An honest note: nobody becomes a true expert in a month. This plan gets me to **confident and useful at work**, with a solid base to keep growing for years. Mastery comes from the hundreds of real queries I'll write after this.

Quests are created as I go, so they target what I actually find hard.

---

## Week 0: Syntax foundations (White to Yellow belt)

Goal: read and write basic SQL without looking at an example. All practice is on **Google's free public data**, not Chekhub's.

| Quest | Topic |
|---|---|
| 0.1 | Your first `SELECT`: columns, `FROM`, `LIMIT`, aliases |
| 0.2 | Filtering and sorting: `WHERE`, `AND`/`OR`, `IN`, `LIKE`, `ORDER BY` |
| 0.3 | Summarizing: `COUNT`, `SUM`, `GROUP BY` |
| 0.4 | `JOIN`s using tiny fake tables shaped like Chekhub's |
| 0.5 | Same ticket, two shapes: a document vs flat rows |
| **Boss 0** | **Answer five questions about public data, from a blank file** |

## Week 1: BigQuery fluency, on Chekhub data (Yellow belt)

Goal: query any Chekhub dataset confidently and cheaply.

| Quest | Topic |
|---|---|
| 01 | Discover: projects, datasets, tables, `INFORMATION_SCHEMA` |
| 02 | Read schemas before querying; NULLs and default filters |
| 03 | Count correctly: tasks vs tickets |
| 04 | Joins through bridge tables (the "where is `assignee_id`?" trap) |
| 05 | Pre-computed durations and aggregates |
| 06 | Window functions (ranking, running totals, lag/lead) |
| 07 | Cost awareness: bytes scanned, partitioning, clustering |
| **Boss 1** | **PM compliance report from a blank file, no templates** |

## Week 2: MongoDB fluency (Orange belt)

Goal: read, write, and tune MongoDB the way Chekhub's services do.

| Quest | Topic |
|---|---|
| 08 | Read a real service: how `Mongo.tool` is used, and what a ticket document looks like |
| 09 | CRUD in `mongosh` (local or sandbox only) |
| 10 | `find` vs `aggregate` |
| 11 | Pipelines: `$match`, `$group`, `$lookup`, `$unwind`, `$project` |
| 12 | Indexes and `explain()` |
| 13 | Data modeling: embed vs reference (why are tasks embedded in tickets?) |
| **Boss 2** | **Take a slow query and make it 10x faster, with proof** |

## Week 3: Both worlds (Green belt)

Goal: understand why each shape exists, and choose between them.

| Quest | Topic |
|---|---|
| 14 | Trace one ticket: Mongo document, then BigQuery rows |
| 15 | Read the sync pipeline (`bq-transfer`): how documents become tables |
| 16 | Same question, both systems: write it twice |
| 17 | SQL vs NoSQL in my own words (fill in the cheatsheet) |
| **Boss 3** | **A question I must answer in both, then argue which should answer it** |

## Week 4: Ship it (Black belt)

Goal: fix a real pain point at Chekhub.

- Pick one: a slow endpoint, a missing index, a report people keep asking for, a confusing query.
- Plan it, build it, measure before and after.
- Capstone: a PR or dashboard my team actually uses.

---

## Rhythm

- 60 to 90 minutes a day, with a longer block on boss-fight days.
- Week 0 can go faster if it feels easy, and slower if it doesn't. Don't rush the foundation. Everything else sits on top of it.
- Never skip the journal. It's where the learning sticks.
- Stuck for 15 minutes? Use the hint ladder. Don't just stare.
