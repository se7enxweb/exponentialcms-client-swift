#!/usr/bin/env python3
"""Writes the copy of the contract OpenAPI Generator reads: scripts/prepare-contract.py <contract.json> <out.json>

The swift6 generator writes a pattern as "/<pattern>/" and escapes a slash in it as \\/, which is not a valid escape in
a Swift string literal. The copy writes that slash as \\x2F, the same character for the regular expression, and changes
nothing else. Python 3 standard library only."""
import json
import sys

src, out = sys.argv[1], sys.argv[2]
doc = json.load(open(src, encoding="utf-8"))
changes = []


def walk(node, path):
    if isinstance(node, dict):
        p = node.get("pattern")
        if isinstance(p, str) and "/" in p:
            node["pattern"] = p.replace("/", "\\x2F")
            changes.append(f"pattern slash as \\x2F {path}")
        for k, v in node.items():
            walk(v, f"{path}/{k}")
    elif isinstance(node, list):
        for i, v in enumerate(node):
            walk(v, f"{path}/{i}")


walk(doc, "#")
with open(out, "w", encoding="utf-8") as f:
    json.dump(doc, f, ensure_ascii=False, indent=1)
for c in changes:
    print(c)
print(f"PASS {out}: {len(changes)} schema(s) changed for the generator")
