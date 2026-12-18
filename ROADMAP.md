# Roadmap

Four weeks. Each week ends with a **boss fight**. Quests are created as I go, so they target what I actually find hard.

---

## Week 1: BigQuery fluency (Yellow belt)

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
| **Boss** | **PM compliance report from a blank file, no templates** |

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
| **Boss** | **Take a slow query and make it 10x faster, with proof** |

## Week 3: Both worlds (Green belt)

Goal: understand why each shape exists, and choose between them.

| Quest | Topic |
|---|---|
| 14 | Trace one ticket: Mongo document, then BigQuery rows |
| 15 | Read the sync pipeline (`bq-transfer`): how documents become tables |
| 16 | Same question, both systems: write it twice |
| 17 | SQL vs NoSQL in my own words (fill in the cheatsheet) |
| **Boss** | **A question I must answer in both, then argue which should answer it** |

## Week 4: Ship it (Black belt)

Goal: fix a real pain point at Chekhub.

- Pick one: a slow endpoint, a missing index, a report people keep asking for, a confusing query.
- Plan it, build it, measure before and after.
- Capstone: a PR or dashboard my team actually uses.

---

## Rhythm

- 60 to 90 minutes a day, with a longer block on boss-fight days.
- Never skip the journal. It's where the learning sticks.
- Stuck for 15 minutes? Use the hint ladder. Don't just stare.
