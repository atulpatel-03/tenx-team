---
name: tenx-check
description: Health check for tenx-team — confirms every role and skill is installed and loadable in this tool, runs a tiny dry handoff through each role, and shows recent team activity. Use when the user says "/tenx-check", "is the team working", "check tenx", or after installing or updating tenx-team.
---

# tenx-check

1. Run `~/.tenx/bin/tenx doctor` and show the result. It checks the install links
   for Claude Code and Cursor, the charter, and the activity log.
2. **Role smoke test.**
   - Claude Code: in one message, call the Agent/Task tool once per role
     (`tenx-architect`, `tenx-backend`, `tenx-frontend`, `tenx-database`,
     `tenx-devops`, `tenx-security`, `tenx-reviewer`, `tenx-qa`, `tenx-teacher`)
     with the prompt: *"tenx-check: do not read or change any files. Reply with
     one line: your role name and the first rule of your checklist."*
   - Cursor / no sub-agents: read each `~/.tenx/agents/tenx-*.md` and confirm it
     parses (frontmatter has `name` and `description`).
3. Report a table: role | loaded | reply. Any role that failed: say why and how to fix
   (usually re-run `~/.tenx/install.sh`).
4. Show the last 10 lines of `~/.tenx/bin/tenx log`, so the human sees real activity.
