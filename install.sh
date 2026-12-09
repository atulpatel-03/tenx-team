#!/usr/bin/env bash
# Install tenx-team globally for Claude Code, Cursor (IDE + CLI), Codex and other agents.
#
#   ./install.sh            link roles + skills into ~/.claude and ~/.cursor
#   ./install.sh --hooks    also log agent handoffs (Claude Code hook)
#
# Everything is a symlink back to this folder, so `git pull` here updates every
# tool at once. Safe to run again. Undo with ./uninstall.sh.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TENX_HOME="$HOME/.tenx"
WITH_HOOKS=0
[[ "${1:-}" == "--hooks" ]] && WITH_HOOKS=1

say() { printf '\033[32m▸\033[0m %s\n' "$*"; }

link() {
  local src="$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  if [[ -e "$dest" && ! -L "$dest" ]]; then
    echo "  skip $dest (a real file is there; move it and re-run)"
    return
  fi
  ln -sfn "$src" "$dest"
}

# 1. ~/.tenx → this repo (the one path every role and skill refers to)
if [[ "$REPO" != "$TENX_HOME" ]]; then
  if [[ -e "$TENX_HOME" && ! -L "$TENX_HOME" ]]; then
    echo "~/.tenx exists and is not a link. Move it away and re-run." >&2
    exit 1
  fi
  ln -sfn "$REPO" "$TENX_HOME"
fi
mkdir -p "$REPO/logs" "$REPO/knowledge"
chmod +x "$REPO/bin/tenx" "$REPO/hooks/log-agent.py"
say "~/.tenx → $REPO"

# 2. Roles and skills, for each tool
for tool in claude cursor; do
  for f in "$REPO"/agents/tenx-*.md; do link "$f" "$HOME/.$tool/agents/$(basename "$f")"; done
  for s in "$REPO"/skills/*/; do s="${s%/}"; link "$s" "$HOME/.$tool/skills/$(basename "$s")"; done
  say "linked 9 roles + 3 skills into ~/.$tool"
done

# Skills-only tools: Codex, and the shared ~/.agents/skills location other agents read.
# They have no sub-agent files, so the Lead runs each role as a pass from ~/.tenx/agents.
for dir in "$HOME/.codex/skills" "$HOME/.agents/skills"; do
  for s in "$REPO"/skills/*/; do s="${s%/}"; link "$s" "$dir/$(basename "$s")"; done
  say "linked 3 skills into ${dir/#$HOME/~}"
done

# 3. The tenx CLI
for bin_dir in "$HOME/.local/bin" "/usr/local/bin"; do
  if [[ -d "$bin_dir" && -w "$bin_dir" ]]; then
    ln -sfn "$REPO/bin/tenx" "$bin_dir/tenx"
    say "tenx CLI → $bin_dir/tenx"
    break
  fi
done

# 4. Optional: activity hook in Claude Code settings (merged, never overwritten)
if (( WITH_HOOKS )); then
  python3 -I - "$HOME/.claude/settings.json" "$TENX_HOME/hooks/log-agent.py" <<'PY'
import json, os, shutil, sys
path, script = sys.argv[1], sys.argv[2]
data = {}
if os.path.exists(path):
    shutil.copy(path, path + ".tenx-backup")
    with open(path) as fh:
        data = json.load(fh)
hooks = data.setdefault("hooks", {})
entry = {"matcher": "Agent|Task",
         "hooks": [{"type": "command", "command": f"python3 -I {script}  # tenx-team"}]}
for event in ("PreToolUse", "PostToolUse"):
    groups = hooks.setdefault(event, [])
    groups[:] = [g for g in groups if "tenx-team" not in json.dumps(g)]
    groups.append(entry)
with open(path, "w") as fh:
    json.dump(data, fh, indent=2)
    fh.write("\n")
PY
  say "activity hook added to ~/.claude/settings.json (backup: settings.json.tenx-backup)"
fi

echo
say "Done. Try it:"
echo "    tenx doctor          # check the install"
echo "    /tenx-check          # in Claude Code or Cursor: smoke-test every role"
echo "    /tenx <your task>    # run the team"
