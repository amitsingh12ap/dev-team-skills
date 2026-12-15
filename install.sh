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
    if [ -n "$agents" ] && [ -n "$agents_dir" ]; then
      printf "\nSpawn the named dev-team-* subagents to do this work; that is what they are for. If you can't spawn subagents, read their instructions in $agents_dir/dev-team-<name>.toml and do their steps yourself, one after another.\n"
      body "$cmd" | sed -e 's/\$ARGUMENTS/the request you were given/' -e 's/dev-team:\([a-z]*\) agent/dev-team-\1 subagent/g'
    else
      [ -n "$agents" ] && printf "\nIf you can't start subagents, do these steps yourself, one after another, following each agent's role guide below.\n"
      body "$cmd" | sed 's/\$ARGUMENTS/the request you were given/'
      for agent in $agents; do
        echo
        echo "# Role guide: dev-team:$agent agent"
        body "$src/agents/$agent.md"
      done
    fi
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
