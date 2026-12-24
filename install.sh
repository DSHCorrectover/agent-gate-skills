#!/bin/sh
# agent-gate-skills installer — one command, four gates, built-in self-check.
set -eu

REPO="https://github.com/DSHCorrectover/agent-gate-skills.git"
DEST="${1:-$HOME/.claude/skills}"
TMP="$(mktemp -d)"

echo "==> cloning $REPO"
git clone -q --depth 1 "$REPO" "$TMP/ags"

mkdir -p "$DEST"
for s in verification-gate systematic-debugging-gate browser-dom-semantics github-issue-discipline; do
  cp -r "$TMP/ags/skills/$s" "$DEST/$s"
  [ -f "$DEST/$s/SKILL.md" ] || { echo "FAIL: $s missing SKILL.md after install" >&2; exit 1; }
done
rm -rf "$TMP"

echo "==> installed 4 gates to $DEST"
for s in verification-gate systematic-debugging-gate browser-dom-semantics github-issue-discipline; do
  echo "    $DEST/$s"
done

echo "==> self-check"
PASS=0
for s in verification-gate systematic-debugging-gate browser-dom-semantics github-issue-discipline; do
  grep -qi "gate\|verif\|evidence\|assertion" "$DEST/$s/SKILL.md" && PASS=$((PASS+1)) || echo "    WARN: $s content check weak"
done
echo "    $PASS/4 skill files readable and on-topic"
[ "$PASS" -eq 4 ] || { echo "    FAIL: install incomplete" >&2; exit 1; }

echo "OK — 4 gates active. Point your harness at $DEST (Claude Code reads ~/.claude/skills automatically)."
echo "Your agent must now pass a verification gate before claiming success."
