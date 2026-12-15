#!/usr/bin/env bash
# Install the dev-team roles as Agent Skills (SKILL.md) for terminal AIs other than Claude Code.
# Each skill is built from plugins/dev-team: the command, plus the role guide of every agent it hands work to.
# For Codex the agents become real subagents (~/.codex/agents/*.toml) and the skills point at them instead.
set -euo pipefail

src="$(cd "$(dirname "$0")/plugins/dev-team" && pwd)"
agents_dir=""
case "${1:-}" in
  codex) dest="$HOME/.agents/skills"; agents_dir="${CODEX_HOME:-$HOME/.codex}/agents" ;;
  gemini|opencode) dest="$HOME/.agents/skills" ;;
  cursor) dest="$HOME/.cursor/skills" ;;
  --dir) dest="${2:?--dir needs a path}" ;;
  *) echo "usage: ./install.sh codex|gemini|opencode|cursor  or  ./install.sh --dir <skills folder>" >&2; exit 1 ;;
esac

# Re-run this install after every git pull (.githooks/post-merge reads dev-team.target),
# and pull once a day at 10:00 so that happens on its own.
if [ "$1" != --dir ]; then
  git -C "$src" config core.hooksPath .githooks
  git -C "$src" config --get-all dev-team.target "^$1\$" > /dev/null || git -C "$src" config --add dev-team.target "$1"
  repo="$(git -C "$src" rev-parse --show-toplevel)"
  current="$(crontab -l 2>/dev/null | grep -vF '# dev-team-skills auto-update' || true)"
  { [ -z "$current" ] || echo "$current"
    echo "0 10 * * * PATH='$PATH' git -C '$repo' pull -q --ff-only > /dev/null 2>&1  # dev-team-skills auto-update"
  } | crontab -
fi

rm -rf "$dest"/dev-team-*  # drop roles that were renamed or removed since the last install

body() { awk '/^---$/ && n < 2 { n++; next } n >= 2' "$1"; }

for cmd in "$src"/commands/*.md; do
  role="$(basename "$cmd" .md)"
  out="$dest/dev-team-$role"
  mkdir -p "$out"
  agents="$(grep -o 'dev-team:[a-z]*' "$cmd" | sort -u | cut -d: -f2 || true)"
  {
    echo "---"
    echo "name: dev-team-$role"
    grep -m1 '^description:' "$cmd"
    echo "---"
    sub='s/\$ARGUMENTS/the request you were given/'
    if [ -n "$agents_dir" ]; then
      sub="$sub;s/dev-team:\([a-z]*\) agent/dev-team-\1 subagent/g"
      intro="Spawn the named dev-team-* subagents to do this work; that is what they are for. If you can't spawn subagents, read their instructions in $agents_dir/dev-team-<name>.toml and do their steps yourself, one after another."
    else
      intro="If you can't start subagents, do these steps yourself, one after another, following each agent's role guide below."
    fi
    if [ -n "$agents" ]; then printf '\n%s\n' "$intro"; fi
    body "$cmd" | sed "$sub"
    [ -n "$agents_dir" ] || for agent in $agents; do
      echo
      echo "# Role guide: dev-team:$agent agent"
      body "$src/agents/$agent.md"
    done
  } > "$out/SKILL.md"
  echo "installed $out"
done

for skill in "$src"/skills/*/; do
  out="$dest/dev-team-$(basename "$skill")"
  cp -R "$skill" "$out"
  sed -i.bak "s/^name: /name: dev-team-/" "$out/SKILL.md" && rm "$out/SKILL.md.bak"
  echo "installed $out"
done

[ -n "$agents_dir" ] || exit 0
mkdir -p "$agents_dir"
rm -f "$agents_dir"/dev-team-*.toml
for agent in "$src"/agents/*.md; do
  role="$(basename "$agent" .md)"
  out="$agents_dir/dev-team-$role.toml"
  {
    echo "name = \"dev-team-$role\""
    grep -m1 '^description:' "$agent" | sed -e 's/^description: *//' -e 's/\\/\\\\/g' -e 's/"/\\"/g' -e 's/.*/description = "&"/'
    echo 'model_reasoning_effort = "high"'
    echo "developer_instructions = '''"
    body "$agent"
    echo "'''"
  } > "$out"
  echo "installed $out"
done

codex_home="$(dirname "$agents_dir")"
mkdir -p "$codex_home/hooks"
cp "$src/scripts/lint-changed-file.py" "$codex_home/hooks/dev-team-lint-changed-file.py"
python3 - "$codex_home" <<'PY'
import json, os, sys
home = sys.argv[1]
path = os.path.join(home, "hooks.json")
config = json.load(open(path)) if os.path.exists(path) else {}
groups = config.setdefault("hooks", {}).setdefault("PostToolUse", [])
groups[:] = [g for g in groups if "dev-team-lint" not in json.dumps(g)]
script = os.path.join(home, "hooks", "dev-team-lint-changed-file.py")
groups.append({"matcher": "apply_patch", "hooks": [{"type": "command", "command": f'python3 "{script}"', "statusMessage": "Linting changed lines"}]})
json.dump(config, open(path, "w"), indent=2)
PY
echo "installed $codex_home/hooks.json (lint hook; approve it once with /hooks in Codex)"
