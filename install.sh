#!/usr/bin/env bash
# Install the dev-team roles as Agent Skills (SKILL.md) for terminal AIs other than Claude Code.
# Each skill is built from plugins/dev-team: the command, plus the role guide of every agent it hands work to.
set -euo pipefail

src="$(cd "$(dirname "$0")/plugins/dev-team" && pwd)"
case "${1:-}" in
  codex|gemini|opencode) dest="$HOME/.agents/skills" ;;
  cursor) dest="$HOME/.cursor/skills" ;;
  --dir) dest="${2:?--dir needs a path}" ;;
  *) echo "usage: ./install.sh codex|gemini|opencode|cursor  or  ./install.sh --dir <skills folder>" >&2; exit 1 ;;
esac

body() { awk '/^---$/ && n < 2 { n++; next } n >= 2' "$1"; }

for cmd in "$src"/commands/*.md; do
  role="$(basename "$cmd" .md)"
  out="$dest/dev-team-$role"
  mkdir -p "$out"
  {
    echo "---"
    echo "name: dev-team-$role"
    grep -m1 '^description:' "$cmd"
    echo "---"
    body "$cmd" | sed 's/^Task: \$ARGUMENTS$/Task: the request you were given./'
    for agent in $(grep -o 'dev-team:[a-z]*' "$cmd" | sort -u | cut -d: -f2); do
      echo
      echo "# Role guide: dev-team:$agent agent"
      body "$src/agents/$agent.md"
    done
  } > "$out/SKILL.md"
  echo "installed $out"
done
