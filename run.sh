#!/usr/bin/env bash
set -e

TOPIC=$(grep -m1 "^- Topic:" inputs/brief.md | sed "s/^- Topic: //")
DATE=$(date +"%Y-%m-%d")
OUTDIR="outputs/${DATE}__${TOPIC// /_}"
mkdir -p "$OUTDIR"

echo "=== YouTube Script Pipeline ==="
echo "Topic: $TOPIC"
echo "Output: $OUTDIR"
echo ""

BRIEF=$(cat inputs/brief.md)

# 1) research
echo "[1/4] Research ..."
PROMPT_1=$(cat prompts/01_research.md)
claude -p "$(printf '%s\n\n---\n\n# Brief\n%s' "$PROMPT_1" "$BRIEF")" \
  > "$OUTDIR/01_research.md"
echo "[1/4] Research -> done"

# 2) outline
echo "[2/4] Outline ..."
RESEARCH=$(cat "$OUTDIR/01_research.md")
PROMPT_2=$(cat prompts/02_outline.md)
claude -p "$(printf '%s\n\n---\n\n# Research\n%s\n\n---\n\n# Brief\n%s' "$PROMPT_2" "$RESEARCH" "$BRIEF")" \
  > "$OUTDIR/02_outline.md"
echo "[2/4] Outline -> done"

# 3) script
echo "[3/4] Script ..."
OUTLINE=$(cat "$OUTDIR/02_outline.md")
PROMPT_3=$(cat prompts/03_script.md)
claude -p "$(printf '%s\n\n---\n\n# Outline\n%s\n\n---\n\n# Brief\n%s' "$PROMPT_3" "$OUTLINE" "$BRIEF")" \
  > "$OUTDIR/03_script.md"
echo "[3/4] Script -> done"

# 4) qa
echo "[4/4] QA ..."
SCRIPT=$(cat "$OUTDIR/03_script.md")
PROMPT_4=$(cat prompts/04_qa.md)
claude -p "$(printf '%s\n\n---\n\n# Script\n%s\n\n---\n\n# Brief\n%s' "$PROMPT_4" "$SCRIPT" "$BRIEF")" \
  > "$OUTDIR/04_qa.md"
echo "[4/4] QA -> done"

echo ""
echo "=== Done: $OUTDIR ==="
