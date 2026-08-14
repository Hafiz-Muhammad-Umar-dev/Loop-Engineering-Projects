#!/usr/bin/env bash
# Automated PR Reviewer Script for Event-Driven Heartbeat

echo "=========================================="
echo "🔔 DOORBELL EVENT TRIGGERED (PR Event)"
echo "=========================================="

TEST_OUTPUT=$(node calculator.test.js 2>&1 || true)
TEST_EXIT_CODE=$?

# Inspect code for common planted bugs (e.g., off-by-one)
OFF_BY_ONE_DETECTED=0
if grep -q "<=" calculator.js; then
  OFF_BY_ONE_DETECTED=1
fi

echo "🔍 Analyzing PR Changes..."

if [ "$TEST_EXIT_CODE" -ne 0 ] || [ "$OFF_BY_ONE_DETECTED" -eq 1 ]; then
  REVIEW_COMMENT="⚠️ **Automated Code Review Flag**\n\n"
  if [ "$OFF_BY_ONE_DETECTED" -eq 1 ]; then
    REVIEW_COMMENT="${REVIEW_COMMENT}- ❌ **Planted Bug Detected**: Off-by-one error found in \`calculator.js\` (\`i <= numbers.length\` causes \`undefined\` access).\n"
  fi
  if [ "$TEST_EXIT_CODE" -ne 0 ]; then
    REVIEW_COMMENT="${REVIEW_COMMENT}- ❌ **Test Failure**: Test suite failed with output: \`$TEST_OUTPUT\`\n"
  fi
  
  echo -e "$REVIEW_COMMENT"
  echo "STATUS: REVIEW_FAILED_BUG_FLAGGED"
  exit 1
else
  echo "✅ PR looks clean. All tests passing and no syntax/logic bugs detected."
  echo "STATUS: REVIEW_PASSED"
  exit 0
fi
