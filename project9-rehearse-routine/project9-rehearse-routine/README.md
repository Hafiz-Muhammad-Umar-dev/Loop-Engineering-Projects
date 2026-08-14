# Project 9: Rehearse a Routine for Free

This throwaway setup demonstrates why **Green (Exit Code 0)** on CI status columns only means the runner finished without infrastructure crashes—not that the internal logic succeeded.

## Test Runs

### Run 1: Normal Execution (Success)
- Target file `NOTES.md` exists.
- Task reads file, writes summary to `claude/summary` branch, and exits 0.
- CI Status: **GREEN**

### Run 2: Forced Failure (Logical Failure)
- Script attempts to read non-existent `MISSING.md`.
- Error is trapped and logged into `progress.md` with explicit escalation (`NEEDS A HUMAN`).
- Script exits cleanly (Exit Code 0).
- CI Status: **GREEN**
