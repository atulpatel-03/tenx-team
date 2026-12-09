---
name: tenx-research
description: Make a tenx-team role stronger by researching current open-source best practice for its discipline, then proposing specific, cited additions for the human to approve one by one. Use when the user says "/tenx-research <role>", "upgrade the security agent", "improve the qa role", or after a run where a role missed something.
---

# tenx-research — upgrade a role from open-source best practice

Input: a role name (`architect`, `backend`, `frontend`, `database`, `devops`,
`security`, `reviewer`, `qa`, `teacher`) and optionally a gap ("missed a race
condition", "didn't check accessibility").

## Steps

1. **Read the role** at `~/.tenx/agents/tenx-<role>.md` and `~/.tenx/CHARTER.md`.
2. **Research** with web search and fetch. Prefer primary, maintained sources:
   standards bodies and official guides (OWASP, NIST, W3C/WCAG, PostgreSQL docs,
   Google eng-practices, SRE book, web.dev), widely used open-source rule sets and
   checklists, and well-regarded open-source agent prompts or skills for the role.
   Skip blog spam, paywalled content and anything unmaintained.
3. **Filter hard.** Keep only items that would change what the role actually does
   on a real task and that are not already covered. Do not copy large text: write
   each item as a short instruction in your own words, with its source link.
4. **Propose** to the human as a numbered list:

   ```
   ### <n>. <one-line addition>
   Why: <what bug or miss this prevents>
   Source: <link>
   Goes in: <section of the role file>
   ```

   Also list anything you would *remove* as outdated or noise.
5. **Wait for the human** to pick which numbers to apply. Apply only those, keeping
   the role file concise (merge into existing sections, don't append a dump).
6. Record what changed in `~/.tenx/knowledge/role-changelog.md` with the date,
   role, items and sources.
7. Remind the human that `~/.tenx` is a git repo: they can review with `git diff`
   and commit (or open a PR upstream if the change is generally useful).

Never edit a role without the human's approval of the specific items.
