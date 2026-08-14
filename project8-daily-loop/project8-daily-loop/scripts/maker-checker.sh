#!/usr/bin/env bash
# Maker-Checker Verification Script

set -e

echo "🔍 Running Checker Evaluation..."

if ! node calculator.test.js > /dev/null 2>&1; then
  echo "❌ Checker: Tests failed."
  exit 1
fi

if ! node -e "JSON.parse(require('fs').readFileSync('package.json'))" > /dev/null 2>&1; then
  echo "❌ Checker: Invalid package.json format."
  exit 1
fi

echo "✅ Checker: ALL CHECKS PASSED (Exit Code 0)"
exit 0
