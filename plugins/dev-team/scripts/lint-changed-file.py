#!/usr/bin/env python3
"""Lints the files the agent just edited with the repo's own linter and reports
errors on changed lines only; exit 2 sends them back to the agent.
Claude Code sends tool_input.file_path; Codex sends an apply_patch in tool_input.command."""
import json, os, re, shutil, subprocess, sys

event = json.load(sys.stdin)
tool_input = event.get("tool_input", {})
if "file_path" in tool_input:
    paths = [tool_input["file_path"]]
else:
    patch = tool_input.get("command", "")
    paths = [os.path.join(event.get("cwd", ""), p.strip())
             for p in re.findall(r"^\*\*\* (?:Update File|Add File|Move to): (.+)$", patch, re.M)]


def run(cmd, cwd=None):
    return subprocess.run(cmd, cwd=cwd or folder, capture_output=True, text=True)


def changed_lines():
    """Line numbers added or changed versus HEAD; None means the whole file is new."""
    if run(["git", "ls-files", "--error-unmatch", path]).returncode != 0:
        return None
    diff = run(["git", "diff", "-U0", "HEAD", "--", path]).stdout
    lines = set()
    for start, count in re.findall(r"^@@ .* \+(\d+)(?:,(\d+))? @@", diff, re.M):
        lines.update(range(int(start), int(start) + int(count or 1)))
    return lines


def eslint():
    d = folder
    while not os.path.isfile(os.path.join(d, "node_modules/.bin/eslint")):
        if os.path.dirname(d) == d:
            return None
        d = os.path.dirname(d)
    out = run(["node_modules/.bin/eslint", "--no-warn-ignored", "-f", "json", path], cwd=d).stdout
    return [(m["line"], f'{m["message"]} ({m.get("ruleId")})')
            for f in json.loads(out or "[]") for m in f["messages"] if m["severity"] == 2]


def ruff():
    if not shutil.which("ruff"):
        return None
    out = run(["ruff", "check", "--output-format", "json", path]).stdout
    return [(m["location"]["row"], f'{m["message"]} ({m["code"]})') for m in json.loads(out or "[]")]


LINTERS = {".js": eslint, ".jsx": eslint, ".ts": eslint, ".tsx": eslint, ".mjs": eslint, ".cjs": eslint, ".py": ruff}
reports = []
for path in paths:
    linter = LINTERS.get(os.path.splitext(path)[1])
    if not linter or not os.path.isfile(path):
        continue
    folder = os.path.dirname(path)
    errors = linter() or []
    lines = changed_lines() if errors else None
    if lines is not None:
        errors = [e for e in errors if e[0] in lines]
    if errors:
        report = "\n".join(f"  line {n}: {msg}" for n, msg in errors)
        reports.append(f"Lint errors in lines you changed in {path}, fix them:\n{report}")
if reports:
    print("\n".join(reports), file=sys.stderr)
    sys.exit(2)
