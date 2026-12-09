<!-- Title: <type>(<scope>): <imperative summary, under 70 chars> -->

## Why

<What was wrong or missing, for whom. 2-4 sentences, plain language.>

## What changes

- <behaviour change, in product terms>
- <…>

## How it works

<Before → after in a few sentences.>

```mermaid
<after diagram from approach.html>
```

## Decisions

| Option | Pros | Cons | Verdict |
|--------|------|------|---------|

## Impact and safety

- **Blast radius:** <who/what is affected>
- **Regression surface checked:** <callers/features verified>
- **Rollout / rollback:** <flag, steps>

## Test plan

- [x] Typecheck, lint, unit tests — <result>
- [x] Security review — <verdict>
- [x] Code review — <verdict>
- [x] End-to-end QA — <environment, result, evidence>
- [ ] Not tested: <what and why>
