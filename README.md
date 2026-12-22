# Data Dojo

My personal training ground for going from **complete beginner** to **mastery** with **MongoDB** and **BigQuery** as a backend engineer at Chekhub.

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

## How I learn: See it, Tweak it, Build it

I'm starting from zero, so I never face a blank page with a new concept. Every quest has three steps:

1. **See it.** A working example, with every part explained. I run it and watch what happens.
2. **Tweak it.** I change one thing at a time and predict what will happen *before* I run it. Breaking it on purpose is encouraged.
3. **Build it.** I write my own version from scratch, with only a goal and no example.

Syntax gets memorized by repetition, so don't worry about remembering everything at first. Use the reference card (`cheatsheets/sql-syntax-reference.md`) whenever you need it. By Week 2 you'll rarely open it.

---

## The loop (every quest)

1. **Predict.** Write down what you expect before running anything.
2. **See, Tweak, Build.** Do the three steps above.
3. **Review.** Paste my query and result to Claude. I get feedback, not just a verdict.
4. **Journal.** Fill in a journal entry (`journal/TEMPLATE.md`).
5. **Commit.** One commit per quest: `quest-0.1: first select`.

### The hint ladder (Build step only, using hints costs XP)

| Level | What I get | XP kept |
|---|---|---|
| 0 | Nothing. Try for 15 minutes first. | 100% |
| 1 | A nudge ("reread the error message") | 80% |
| 2 | A concept pointer ("you need GROUP BY") | 60% |
| 3 | A skeleton with blanks | 40% |
| 4 | The answer, and I explain it back | 20% |

Seeing an example in the See step is never penalized. That's what it's for.

---

## Belts

| Belt | Unlocked by | Focus |
|---|---|---|
| White | Starting here | Setup |
| Yellow | Week 0 and Week 1 boss fights | SQL syntax and BigQuery fluency |
| Orange | Week 2 boss fight | MongoDB fluency |
| Green | Week 3 boss fight | Both worlds, side by side |
| Black | Week 4 capstone | Shipped something real at Chekhub |

The plan is in [`ROADMAP.md`](ROADMAP.md). Track everything in [`PROGRESS.md`](PROGRESS.md).

---

## Ground rules (non-negotiable)

1. **Read-only on production.** BigQuery: `SELECT` only. MongoDB: no writes outside a local or sandbox database.
2. **Practice on public data first.** Week 0 uses Google's free public datasets, so mistakes can't hurt anything.
3. **Never commit data.** No CSVs, query results, or exports. Commit queries and notes only.
4. **Never commit secrets.** No keys, tokens, `.env` files, or service-account JSON.
5. **Keep customer names out of anything I might push.** Use `{dataset}` placeholders in saved queries.
6. **Never touch Chekhub repos from here.** This repo is separate on purpose.
7. **Check the bytes before running.** BigQuery bills by data scanned. The console shows an estimate before you run. Look at it every time.

---

## Layout

```
data-dojo/
├── README.md          <- you are here
├── ROADMAP.md         <- the plan, starting from zero
├── PROGRESS.md        <- XP, belts, quest checklist
├── quests/            <- one file per quest (week0 first)
├── bigquery/          <- my queries, notes, and gotchas
├── mongodb/           <- my pipelines, notes, and gotchas
├── journal/           <- one entry per quest
└── cheatsheets/       <- reference card (given) + my own notes (written by me)
```

---

## Getting started

```bash
cd ~/Documents/data-dojo
git init
git add .
git commit -m "chore: initialize data dojo"
```

Then open [`quests/week0/quest-0.1-first-select.md`](quests/week0/quest-0.1-first-select.md).

Optional: create a private GitHub repo and push, so my progress is backed up. Check rule 5 first.
