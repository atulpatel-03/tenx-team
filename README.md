<div align="center">

# tenx-team

### One developer. A whole engineering team.

**An AI engineering team that installs once and works in every repo, in Claude Code and Cursor.**
A Lead plans with an Architect, hands the work to specialist builders, sends it through independent
security, code and QA review, and keeps sending it back until it passes. Then it explains
everything it did, so you learn as you ship.

[![License: MIT](https://img.shields.io/badge/license-MIT-black.svg)](LICENSE)
![Claude Code](https://img.shields.io/badge/Claude%20Code-ready-d97757)
![Cursor](https://img.shields.io/badge/Cursor-ready-000000)
![Codex](https://img.shields.io/badge/Codex-ready-10a37f)
![Roles](https://img.shields.io/badge/roles-9%20specialists%20%2B%20Lead-2ea44f)

[Install](#-install-in-30-seconds) · [How it works](#-how-the-team-works) · [The roles](#-meet-the-team) · [See it working](#-see-it-working) · [FAQ](#-faq)

</div>

---

## Why

AI coding tools are fast, and they're confidently wrong in ways that look right. One agent
that writes the code and then says "done" is reviewing its own homework.

Real teams don't work like that. They have **someone who plans, specialists who build,
different people who review, QA who tries to break it, and a lead who won't accept "done" without proof.**

tenx-team gives you that structure as plain Markdown files your AI tools already understand:

| Without tenx | With tenx |
|---|---|
| One agent plans, builds and approves its own work | **Builders never verify their own work.** Fresh-context reviewers do |
| "It works" | Command output, screenshots, HTTP responses, or it isn't done |
| Whatever approach came to mind first | At least two options compared, the pick defended with numbers |
| Fixes a bug, breaks a neighbour | Every caller of changed code is listed and checked |
| You get a diff | You get a diff, a before/after explainer, and notes on what to learn |

## ⚡ Install in 30 seconds

```bash
git clone https://github.com/atulpatel-03/tenx-team.git ~/tenx-team
cd ~/tenx-team && ./install.sh --hooks
tenx doctor
```

That's it. It now works **in every project**, in both tools:

- **Claude Code** (terminal, desktop app, IDE): roles land in `~/.claude/agents`, skills in `~/.claude/skills`
- **Cursor** (IDE + `cursor-agent` CLI): roles land in `~/.cursor/agents`, skills in `~/.cursor/skills`
- **Codex** and other agents that read `~/.agents/skills`: the skills are linked there too

Everything is a **symlink back to the folder you cloned.** Edit a role once, or `git pull`
for updates, and every tool picks it up. `./uninstall.sh` removes it cleanly.

> `--hooks` is optional. It adds a small Claude Code hook that logs each agent handoff, so you can watch the team work (see [See it working](#-see-it-working)).

## 🚀 Use it

```
/tenx add rate limiting to the public API and show remaining quota in the dashboard
```

```
/tenx --light fix the off-by-one in invoice pagination
```

| Command | What it does |
|---|---|
| `/tenx <task>` | Runs the full team on a task |
| `/tenx --light <task>` | Smaller team for small changes (plan → build → review → QA) |
| `/tenx --resume [run-id]` | Continue an earlier run from where it stopped |
| `/tenx --review [branch]` | Review existing work only: security, code, QA. No building |
| `/tenx-check` | Smoke-tests every role in the current tool |
| `/tenx-research <role>` | Researches open-source best practice and proposes upgrades to a role, for your approval |

## 🧠 How the team works

```mermaid
flowchart TD
    You([👤 You]) -->|task| Lead
    Lead{{"🧭 Lead<br/>plans · assigns · judges<br/>never writes code"}}

    Lead -->|brief| Arch["📐 Architect<br/>options · numbers · contracts"]
    Arch -->|plan.md| Lead
    Lead -.->|"⏸ checkpoint 1<br/>approve the plan"| You

    Lead -->|"files + contracts"| BE["⚙️ Backend"]
    Lead --> FE["🎨 Frontend"]
    Lead --> DB["🗄️ Database"]
    Lead --> OPS["🚢 DevOps"]
    BE & FE & DB & OPS -->|"diff + evidence"| Lead
    Lead -->|"✗ fix list"| BE & FE & DB & OPS

    Lead -->|diff| SEC["🛡️ Security"]
    Lead --> REV["🔍 Code reviewer"]
    SEC & REV -->|"findings + verdict"| Lead

    Lead -->|test plan| QA["🧪 QA<br/>runs the real app"]
    QA -->|"PASS / FAIL + evidence"| Lead

    Lead --> T["🎓 Teacher"]
    T -->|"approach.html<br/>learnings.md"| Lead
    Lead -.->|"⏸ checkpoint 2<br/>review + PR?"| You
```

### Step by step

| # | Phase | Who | What happens |
|---|---|---|---|
| 0 | **Set up** | Lead | Creates a run folder `.tenx/runs/<id>/` and a ledger, and branches safely |
| 1 | **Plan** | Architect | Maps the code, compares options with numbers, fixes the contracts, splits files by owner, lists what's *not* being done. The Lead sends it back until it's solid |
| ⏸ | **You approve** | You | Nothing gets built until you approve the plan |
| 2 | **Build** | Backend · Frontend · Database · DevOps | Work in parallel, each only in its own files, against the agreed contracts |
| 3 | **Lead review** | Lead | Reads each diff and checks the evidence. Anything off goes back with a numbered fix list (max 3 rounds, then it asks you) |
| 4 | **Independent review** | Security · Reviewer (+ Database, DevOps when relevant) | Fresh eyes, severity-ranked findings, each with file:line, a failure scenario and a fix |
| 5 | **Triage** | Lead | Every finding is fixed, waived with a reason, or logged as a follow-up. Fixes are re-checked by the reviewer that raised them |
| 6 | **QA** | QA | Runs the real app, tries to break it, and sweeps neighbouring features for regressions. `FAIL` goes back to the builder |
| 7 | **Final gate** | Lead | Full typecheck, lint, tests and build, with output recorded |
| 8 | **Teach** | Teacher | Writes the approach page and your learning notes |
| ⏸ | **Hand over** | You | You get a summary, diagrams, decisions, verification and a PR draft. A PR is opened only if you say yes |

### Rules the whole team follows

From [`CHARTER.md`](CHARTER.md), the shared quality bar every role reads first:

- **The project's own rules win.** Its `CLAUDE.md`, `AGENTS.md`, lint config and conventions override tenx.
- **Plan before code. Evidence before "done". Smallest change that fully solves it.**
- **No jugaad:** no silenced errors, no `any` to pass types, no skipped tests, no hardcoded secrets.
- **Defend every decision:** two or more options, the pick, and the numbers or precedent. Unknown numbers are labelled as estimates, never invented.
- **Never** push, open a PR, deploy or merge without your explicit yes.

## 👥 Meet the team

| Role | Specialty | Grounded in |
|---|---|---|
| 🧭 **Lead** ([`/tenx`](skills/tenx/SKILL.md)) | Orchestrates, judges, sends work back, reports to you | The two-checkpoint process above |
| 📐 **Architect** | Design, trade-offs, contracts, rollout | ADRs, C4 model, Well-Architected pillars, Twelve-Factor |
| ⚙️ **Backend** | APIs, services, jobs | Input validation at boundaries, idempotency, timeouts, least privilege |
| 🎨 **Frontend** | UI, state, accessibility | WCAG 2.2 AA, Core Web Vitals, every state designed |
| 🗄️ **Database** | Schema, migrations, queries | Expand→migrate→contract, `EXPLAIN`, batched backfills |
| 🚢 **DevOps** | Config, CI, infra, rollback | Env parity across environments, Twelve-Factor, observability |
| 🛡️ **Security** | Vulnerability review | OWASP Top 10 / ASVS, CWE Top 25 |
| 🔍 **Code reviewer** | Correctness, regressions, readability, reuse | Google engineering practices (code review) |
| 🧪 **QA** | End-to-end verification | Real app, adversarial cases, regression sweep, evidence for every result |
| 🎓 **Teacher** | Explains what was built and why | Before/after diagrams, decision tables, learning notes |

Every role is a single readable Markdown file in [`agents/`](agents). Change one and the whole team changes.

### Roles that get better over time

```
/tenx-research security
```

The research skill searches current open-source best practice for that discipline:
standards bodies, maintained rule sets, and well-regarded open-source agent prompts.
It then **proposes** specific additions, each with a reason and a source.
**You approve item by item**, and only approved items go in. Changes are logged in `knowledge/role-changelog.md`.

## 📦 What you get from every run

```
your-project/.tenx/runs/20261209-1430-rate-limiting/
├── run.md          ← ledger: every handoff, rejection, verdict, final gate output
├── plan.md         ← design: before/after, options with numbers, contracts, NOT-doing
├── reviews/
│   ├── security.md
│   └── reviewer.md
├── qa.md           ← scenarios, evidence, what was not tested, verdict
├── approach.html   ← open in a browser: how it worked, how it works now, why
├── learnings.md    ← concepts this change relied on, with links to go deeper
└── pr.md           ← PR description draft, ready if you say yes
```

`.tenx/` is excluded from git automatically via `.git/info/exclude`, so it never touches the project's `.gitignore`.

**The approach page** is the explainer: the old flow vs the new flow as diagrams, the request path
as a sequence diagram, the decision table you can use when someone asks *"why this way?"*,
failure modes and rollback, and a map of which file holds what.

**The learning notes** turn every task into a lesson. They're also added to `~/.tenx/knowledge/learnings.md`,
so your personal knowledge base grows with every run.

## 👀 See it working

**1. Check the install**

```bash
tenx doctor
```

```
claude:
  ✓ agent tenx-architect
  ✓ agent tenx-security
  …
  ✓ skill /tenx
cursor:
  ✓ agent tenx-architect
  …
  ✓ activity hook (Claude Code)
All good.
```

**2. Smoke-test every role:** run `/tenx-check` in Claude Code or Cursor. Each role answers with its name and first rule.

**3. Watch the team live** (with `--hooks`)

```bash
tenx log -f
```

```
2026-12-09T14:30:12  → architect  my-app   Plan rate limiting
2026-12-09T14:33:40  ✓ architect  my-app   Plan rate limiting
2026-12-09T14:41:02  → backend    my-app   Build limiter middleware
2026-12-09T14:41:02  → frontend   my-app   Build quota badge
2026-12-09T14:52:19  → security   my-app   Review full diff
2026-12-09T14:52:19  → reviewer   my-app   Review full diff
```

**4. Inspect a run**

```bash
tenx runs      # every run in this project and its outcome
tenx open      # open the latest approach page
```

In Claude Code you also see each sub-agent as its own row while it works, and `run.md` shows
every time the Lead rejected work and why.

## 🧩 Works everywhere

| Where | How it gets tenx | Roles run as |
|---|---|---|
| **Claude Code**: terminal, desktop app, IDE | `./install.sh` → `~/.claude` | Real sub-agents with fresh context, in parallel |
| **Claude Code on the web / cloud sessions** | Plugin: `/plugin marketplace add atulpatel-03/tenx-team` then `/plugin install tenx-team@tenx-team` | Real sub-agents |
| **Cursor**: IDE and `cursor-agent` CLI | `./install.sh` → `~/.cursor` | Sub-agents where supported, else labelled passes |
| **Codex** | `./install.sh` → `~/.codex/skills` | Labelled passes from `~/.tenx/agents` |
| **Any agent reading `~/.agents/skills`** | `./install.sh` | Labelled passes |

The activity log hook is Claude Code only; every tool still writes the `run.md` ledger.
Same files, same rules, same deliverables.

## ❓ FAQ

**Does this cost more tokens?** Yes. A full run uses several agents. Use `--light` for small changes; save the full team for work that crosses areas or carries risk.

**Will it fight my project's conventions?** No. Project rules always win. Every role reads the project's `CLAUDE.md` / `AGENTS.md` / rules first.

**Can it push or deploy by itself?** No. It stops at two checkpoints, and opening a PR needs your explicit yes. It never deploys or merges.

**Can I add my own role?** Yes. Copy any file in `agents/`, rename it `tenx-<role>.md`, edit it, re-run `./install.sh`, and mention it in [`skills/tenx/SKILL.md`](skills/tenx/SKILL.md).

**Where's my data?** Everything stays local: Markdown in your repos and `~/.tenx`. Nothing is sent anywhere except the AI tool you already use.

## 🤝 Contributing

Improvements to roles are the most valuable contribution. Run `/tenx-research <role>`,
keep the items you'd defend, and open a PR with the sources.

## License

[MIT](LICENSE)
