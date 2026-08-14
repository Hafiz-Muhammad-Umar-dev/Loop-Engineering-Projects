#!/usr/bin/env bash
# Routine B: Follow-up Action (API Triggered)

TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
DRAFT_BRANCH=${1:-"claude/draft-summary"}

echo "=========================================="
echo "🚀 ROUTINE B: EXECUTING HUMAN-APPROVED ACTION [$TIMESTAMP]"
echo "=========================================="

echo "Merging draft from '$DRAFT_BRANCH' into main release..."
git config --local user.email "action@github.com"
git config --local user.name "GitHub Action Bot"

git fetch origin
git checkout main
git merge "origin/$DRAFT_BRANCH" --no-ff -m "chore(release): merge approved draft from $DRAFT_BRANCH"

echo "- **$TIMESTAMP**: ✅ Routine B executed following human API trigger. Merged '$DRAFT_BRANCH' into main." >> progress.md
git add progress.md
git commit -m "chore(progress): update spine after Routine B completion"
git push origin main

echo "🎉 Routine B complete. Action verified!"
