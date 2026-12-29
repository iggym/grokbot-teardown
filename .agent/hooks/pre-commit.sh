#!/usr/bin/env bash
set -euo pipefail

if [ ! -f AGENTS.md ]; then
  echo "FAIL: AGENTS.md missing"
  exit 1
fi

LINES=$(wc -l < AGENTS.md)
if [ "$LINES" -ge 100 ]; then
  echo "FAIL: AGENTS.md has $LINES lines (must be < 100)"
  exit 1
fi

FORBIDDEN=("package.json" "vite.config.js" "vite.config.ts" "tsconfig.json" "tailwind.config.js")
for file in "${FORBIDDEN[@]}"; do
  if [ -e "$file" ]; then
    echo "FAIL: Forbidden build artifact detected: $file"
    exit 1
  fi
done

echo "PASS: pre-commit guardrails verified (AGENTS.md = $LINES lines, zero build artifacts)."
