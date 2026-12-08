#!/usr/bin/env python3
"""Lints the file Claude just edited with the repo's own linter and reports
errors on changed lines only; exit 2 sends them back to Claude."""
import json, os, re, shutil, subprocess, sys

path = json.load(sys.stdin).get("tool_input", {}).get("file_path", "")
if not os.path.isfile(path):
    sys.exit(0)
folder = os.path.dirname(path)


def run(cmd, cwd=folder):
    return subprocess.run(cmd, cwd=cwd, capture_output=True, text=True)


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
linter = LINTERS.get(os.path.splitext(path)[1])
errors = linter() if linter else None
if not errors:
    sys.exit(0)
lines = changed_lines()
if lines is not None:
    errors = [e for e in errors if e[0] in lines]
if errors:
    report = "\n".join(f"  line {n}: {msg}" for n, msg in errors)
    print(f"Lint errors in lines you changed in {path}, fix them:\n{report}", file=sys.stderr)
    sys.exit(2)
