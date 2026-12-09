#!/usr/bin/env bash
# Remove every link and hook install.sh created. Your runs, logs and knowledge
# in this folder are left untouched.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

for tool in claude cursor; do
  for f in "$REPO"/agents/tenx-*.md; do rm -f "$HOME/.$tool/agents/$(basename "$f")"; done
  for s in "$REPO"/skills/*/; do s="${s%/}"; rm -f "$HOME/.$tool/skills/$(basename "$s")"; done
done
for dir in "$HOME/.codex/skills" "$HOME/.agents/skills"; do
  for s in "$REPO"/skills/*/; do s="${s%/}"; rm -f "$dir/$(basename "$s")"; done
done
for bin_dir in "$HOME/.local/bin" "/usr/local/bin"; do
  [[ -L "$bin_dir/tenx" ]] && rm -f "$bin_dir/tenx"
done

if [[ -f "$HOME/.claude/settings.json" ]]; then
  python3 -I - "$HOME/.claude/settings.json" <<'PY'
import json, sys
path = sys.argv[1]
with open(path) as fh:
    data = json.load(fh)
hooks = data.get("hooks", {})
for event in list(hooks):
    hooks[event] = [g for g in hooks[event] if "tenx-team" not in json.dumps(g)]
    if not hooks[event]:
        del hooks[event]
if not hooks:
    data.pop("hooks", None)
with open(path, "w") as fh:
    json.dump(data, fh, indent=2)
    fh.write("\n")
PY
fi

[[ -L "$HOME/.tenx" ]] && rm -f "$HOME/.tenx"
echo "tenx-team removed."
