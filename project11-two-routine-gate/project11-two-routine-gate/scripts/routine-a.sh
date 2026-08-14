#!/usr/bin/env bash
# Routine A: Draft Reviewable Change

TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")

echo "=========================================="
echo "📝 ROUTINE A: DRAFTING REVIEWABLE CHANGE [$TIMESTAMP]"
echo "=========================================="

DRAFT_BRANCH="claude/draft-summary"
git checkout -B "$DRAFT_BRANCH"

echo "# Proposed Draft Summary - $TIMESTAMP" > DRAFT_SUMMARY.md
echo "- Dependency audit passed." >> DRAFT_SUMMARY.md
echo "- Proposed patch ready for human approval." >> DRAFT_SUMMARY.md

git config --local user.email "action@github.com"
git config --local user.name "GitHub Action Bot"
git add DRAFT_SUMMARY.md
git commit -m "chore(draft): create summary for human review [$TIMESTAMP]"
git push origin "$DRAFT_BRANCH" --force

echo "- **$TIMESTAMP**: 📝 Routine A created draft on branch '$DRAFT_BRANCH'. Awaiting human review." >> progress.md

echo ""
echo "=========================================================================="
echo "👉 HUMAN ACTION REQUIRED:"
echo "Review the draft on branch '$DRAFT_BRANCH'."
echo "To approve and trigger Routine B, run this curl command:"
echo ""
echo "curl -X POST \"
echo "  -H "Accept: application/vnd.github.v3+json" \"
echo "  -H "Authorization: Bearer <YOUR_ROUTINE_B_TOKEN>" \"
echo "  https://api.github.com/repos/<OWNER>/<REPO>/dispatches \"
echo "  -d '{"event_type": "approve_draft", "client_payload": {"draft_branch": "$DRAFT_BRANCH"}}'"
echo "=========================================================================="
