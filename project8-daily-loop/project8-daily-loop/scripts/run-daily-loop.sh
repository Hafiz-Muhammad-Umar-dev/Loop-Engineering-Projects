#!/usr/bin/env bash
# Daily Loop Execution Engine

set -e

PROGRESS_FILE="progress.md"
BUDGET_FILE="budget.json"
TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")

echo "=========================================="
echo "🔄 DAILY LOOP BEAT TRIGGERED [$TIMESTAMP]"
echo "=========================================="

STATUS=$(node -e "console.log(require('./$BUDGET_FILE').status)")
if [ "$STATUS" == "EXCEEDED" ]; then
  echo "🚨 BUDGET GUARD: Daily limit reached. Skipping execution."
  echo "- **$TIMESTAMP**: ⚠️ SKIPPED (Budget Limit Exceeded)" >> "$PROGRESS_FILE"
  exit 0
fi

echo "🛠️ Running Dependency Audit & Check..."
chmod +x scripts/maker-checker.sh

if ./scripts/maker-checker.sh; then
  echo "🎉 SUCCESS: Updates verified by Maker-Checker."
  echo "- **$TIMESTAMP**: ✅ CONVERGED (Audit Passed & Verified)" >> "$PROGRESS_FILE"
  exit 0
else
  echo "❌ FAILED: Maker-Checker rejected updates."
  echo "- **$TIMESTAMP**: ⚠️ **NEEDS A HUMAN** - Verification failed." >> "$PROGRESS_FILE"
  exit 1
fi
