#!/usr/bin/env python3
"""Claude Code hook: records every tenx-team agent handoff to an activity log.

Wired to PreToolUse and PostToolUse for the Agent/Task tool by install.sh. Each
time the Lead briefs a tenx-* role (start) or the role returns (done), one JSON
line is appended to ~/.tenx/logs/activity.jsonl. `tenx log` and `tenx runs`
read that file, so you can see which roles ran, in which project, and when.

A hook must never break the session, so every failure is swallowed and the
script always exits 0.
"""
import json
import os
import sys
import time

LOG_DIR = os.path.expanduser("~/.tenx/logs")
LOG_FILE = os.path.join(LOG_DIR, "activity.jsonl")


def main() -> None:
    event = json.load(sys.stdin)
    tool_input = event.get("tool_input") or {}
    role = tool_input.get("subagent_type") or ""
    if not role.startswith("tenx-"):
        return

    phase = "start" if event.get("hook_event_name") == "PreToolUse" else "done"
    record = {
        "ts": time.strftime("%Y-%m-%dT%H:%M:%S"),
        "event": phase,
        "role": role.removeprefix("tenx-"),
        "task": (tool_input.get("description") or "")[:120],
        "project": os.path.basename(event.get("cwd") or ""),
        "session": (event.get("session_id") or "")[:8],
    }
    os.makedirs(LOG_DIR, exist_ok=True)
    with open(LOG_FILE, "a", encoding="utf-8") as fh:
        fh.write(json.dumps(record) + "\n")


if __name__ == "__main__":
    try:
        main()
    except Exception:
        pass
    sys.exit(0)
