# Project 12: Build a Dreaming Loop

A meta-improvement loop that analyzes `progress.md` execution history, identifies recurring failures/patterns, and proposes minimal target rule changes or skill updates via pull requests—without ever committing directly to `main`.

## Mechanics
- **Source Log**: `progress.md` (Spine containing 1+ week execution logs with a planted repeated error).
- **Meta-State**: `dreaming-state.md` (Tracks last analyzed timestamp to ensure incremental analysis).
- **Rules File**: `.claude/rules.md` (System prompts and operation rules).
- **Human Gate**: Generates PRs on `claude/dreaming-proposal` branch for human review.
