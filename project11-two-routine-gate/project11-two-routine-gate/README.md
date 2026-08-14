# Project 11: Two-Routine Human Gate

Implementation of a two-routine gated pipeline (Routine A + Routine B) with explicit human review and API triggers.

## Architecture

- **Routine A (`routine-a-draft.yml`)**: Drafts a change on branch `claude/draft-summary` and outputs a `curl` trigger command.
- **Routine B (`routine-b-approve.yml`)**: API-triggered workflow via `repository_dispatch` requiring a Bearer Token (`ROUTINE_B_TOKEN`).
- **Human Gate**: Human inspects Routine A's draft on the branch, then fires Routine B using `curl`.
