#!/usr/bin/env python3
"""Check relative Markdown links in a repository.

Usage from repository root:
    python3 scripts/check_markdown_links.py

External URLs and same-page anchors are skipped. Image paths are checked too.
"""
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
MARKDOWN = list(ROOT.rglob("*.md"))
issues = []

for source in MARKDOWN:
    # Ignore generated/vendor folders if present.
    if any(part in {".git", "node_modules", ".venv"} for part in source.parts):
        continue
    text = source.read_text(encoding="utf-8", errors="replace")
    targets = re.findall(r"!?\[[^\]]*\]\(([^)]+)\)", text)
    for raw in targets:
        target = raw.strip().split()[0].strip("<>")
        if not target or target.startswith(("http://", "https://", "mailto:", "#")):
            continue
        target_path = target.split("#", 1)[0].split("?", 1)[0]
        if not target_path:
            continue
        resolved = (source.parent / target_path).resolve()
        if not resolved.exists():
            issues.append((source.relative_to(ROOT), raw))

if issues:
    print("Broken relative Markdown links:")
    for source, target in issues:
        print(f"  {source}: {target}")
    sys.exit(1)

print(f"Checked relative links in {len(MARKDOWN)} Markdown files: no broken links found.")
