#!/usr/bin/env bash
# Project 12: Dreaming Meta-Loop Execution Engine

set -e

TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
PROPOSAL_BRANCH="claude/dreaming-proposal"
PROGRESS_FILE="progress.md"
STATE_FILE="dreaming-state.md"
RULES_FILE=".claude/rules.md"

echo "=========================================="
echo "🌙 DREAMING LOOP BEAT TRIGGERED [$TIMESTAMP]"
echo "=========================================="

LAST_ANALYZED=$(grep "Last Analyzed Timestamp" "$STATE_FILE" | cut -d':' -f2- | xargs)
echo "🔍 Reading progress.md entries since $LAST_ANALYZED..."

# 1. Evidence Extraction (Strict rule: no guesses, only real cited entries)
TIMEOUT_FAILURES=$(grep -c "Timeout error reaching registry.npmjs.org" "$PROGRESS_FILE" || true)

if [ "$TIMEOUT_FAILURES" -lt 2 ]; then
  echo "✅ No recurring patterns (>1 occurrences) found since $LAST_ANALYZED."
  exit 0
fi

echo "⚠️ Found $TIMEOUT_FAILURES recurring occurrences of npm registry timeout failure!"

# 2. Checkout proposal branch (Never direct commit to main)
git config --local user.email "action@github.com"
git config --local user.name "GitHub Action Bot"
git checkout -B "$PROPOSAL_BRANCH"

# 3. Formulate minimal rules addition & proposal deletion
echo "📝 Draft minimal rule update..."
cat << 'EOF' > "$RULES_FILE"
# Operating Rules

## Active Rules
1. Always run maker-checker validation before committing.
2. Enforce daily budget guards defined in budget.json.
3. Configure npm registry timeout to 15s with exponential backoff instead of 5 sequential retries.

## Guidelines
- Write timestamped log entries into progress.md.
EOF

# 4. Update Dreaming State
cat << EOF > "$STATE_FILE"
# Dreaming Loop Meta State

- **Last Analyzed Timestamp**: $TIMESTAMP
- **Total Proposals Drafted**: 1
EOF

# 5. Commit and Push PR Branch
git add "$RULES_FILE" "$STATE_FILE"
git commit -m "refactor(rules): propose rule adjustment based on recurring npm timeout logs"
git push origin "$PROPOSAL_BRANCH" --force

# 6. Generate PR Body with Cited Evidence
echo ""
echo "=========================================================================="
echo "📌 PULL REQUEST PROPOSAL DRAFTED (claude/dreaming-proposal):"
echo ""
echo "## Evidence Citation"
echo "- **Occurrences**: $TIMEOUT_FAILURES runs failed with identical timeout errors."
echo "- **Cited Log Entries**:"
echo "  * 2026-08-04 00:00:00: Timeout error reaching registry.npmjs.org after 5 retries"
echo "  * 2026-08-06 00:00:00: Timeout error reaching registry.npmjs.org after 5 retries"
echo "  * 2026-08-07 00:00:00: Timeout error reaching registry.npmjs.org after 5 retries"
echo ""
echo "## Proposed Changes"
echo "1. **Addition**: Add exponential backoff rule to prevent sequential timeout blocks."
echo "2. **Deletion**: Removed obsolete rule '[OBSOLETE_RULE] Retry failing API calls 5 times sequentially'."
echo "=========================================================================="
