# MongoDB

My pipelines and notes. Unlocks in Week 2.

## Safety first

**Never practice writes against production.** Use one of these instead:

1. A local MongoDB (Docker or `brew install mongodb-community`), or
2. A free MongoDB Atlas cluster with seed data I create myself, or
3. Chekhub's sandbox environment, only if my team lead says it's OK.

## Structure

```
mongodb/
├── pipelines/   <- aggregation pipelines (.js or .json), numbered by quest
├── seed/        <- small fake datasets I make up (NO real customer data)
└── notes.md     <- gotchas, in my own words
```

## Habits to build

1. Look at the document shape before writing a query.
2. Always scope by organization in any real-world query. Chekhub's multi-tenancy depends on it.
3. Run `explain()` on anything that will run in production.
4. Ask "does this need an index?" for every new query pattern.
