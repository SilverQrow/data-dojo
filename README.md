# Data Dojo

My personal training ground for becoming dangerous with **MongoDB** and **BigQuery** as a backend engineer at Chekhub.

This repo is **not** Chekhub code. It's where I practice, take notes, and track my progress.

---

## The big idea

At Chekhub, the same data lives in two shapes:

| | MongoDB | BigQuery |
|---|---|---|
| **Role** | Runs the app (operational) | Answers questions (analytics) |
| **Shape** | Documents (a ticket with its tasks nested inside) | Flat tables (one row per task, `_v2` tables) |
| **Good at** | Fast reads/writes of one record | Scanning millions of rows |
| **Where I meet it** | Microservices via `Mongo.tool` | Reports, dashboards, AI analytics |

Mastery = knowing **both**, and knowing **which one to reach for and why**.

---

## The loop (every quest)

1. **Predict.** Write down what you expect before running anything.
2. **Write.** Write the query yourself, with no help.
3. **Run.** Execute it. Note what surprised you.
4. **Review.** Paste your query and result to Claude for review.
5. **Journal.** Fill in a journal entry (`journal/TEMPLATE.md`).
6. **Commit.** One commit per quest: `quest-01: discover datasets`.

### The hint ladder (using hints costs XP)

| Level | What you get | XP kept |
|---|---|---|
| 0 | Nothing. Struggle for 15 min first. | 100% |
| 1 | A nudge ("look at the error message again") | 80% |
| 2 | A concept pointer ("you need a bridge table") | 60% |
| 3 | A skeleton with blanks | 40% |
| 4 | The answer, and you explain it back | 20% |

---

## Belts

| Belt | Unlocked by | Focus |
|---|---|---|
| White | Starting here | Setup |
| Yellow | Week 1 boss fight | BigQuery fluency |
| Orange | Week 2 boss fight | MongoDB fluency |
| Green | Week 3 boss fight | Both worlds, side by side |
| Black | Week 4 capstone | Shipped something real at Chekhub |

Track everything in [`PROGRESS.md`](PROGRESS.md). The plan is in [`ROADMAP.md`](ROADMAP.md).

---

## Ground rules (non-negotiable)

1. **Read-only on production.** BigQuery: `SELECT` only. MongoDB: no writes outside a local or sandbox database.
2. **Never commit data.** No CSVs, query results, or exports. Commit queries and notes only.
3. **Never commit secrets.** No keys, tokens, `.env` files, or service-account JSON.
4. **Keep customer names out of anything I might push.** Use `{dataset}` placeholders in saved queries.
5. **Never touch Chekhub repos from here.** This repo is separate on purpose.
6. **Check the bytes before running.** BigQuery bills by data scanned. The console shows an estimate before you run. Look at it every time.

---

## Layout

```
data-dojo/
├── README.md          <- you are here
├── ROADMAP.md         <- the 4-week plan
├── PROGRESS.md        <- XP, belts, quest checklist
├── quests/            <- one file per quest (generated as I progress)
├── bigquery/          <- my queries, notes, and gotchas
├── mongodb/           <- my pipelines, notes, and gotchas
├── journal/           <- one entry per quest (predict, run, surprise, explain)
└── cheatsheets/       <- things I write myself, in my own words
```

---

## Getting started

```bash
cd ~/Documents/data-dojo
git init
git add .
git commit -m "chore: initialize data dojo"
```

Then open [`quests/week1/quest-01-discover.md`](quests/week1/quest-01-discover.md).

Optional: create a private GitHub repo and push, so your progress is backed up. Check rule 4 first.
