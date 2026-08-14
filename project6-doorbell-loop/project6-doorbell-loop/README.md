# Project 6: The Doorbell Loop (Event-Driven Heartbeat)

This project completes the 4th heartbeat mechanism (Event-Driven) using GitHub Pull Request events (`opened`, `synchronize`).

## Setup & Testing Instructions

1. Push this project to a new GitHub repository.
2. Create a new branch: `git checkout -b test-doorbell-bug`
3. Commit the planted bug in `calculator.js` and push:
   `git push origin test-doorbell-bug`
4. Open a Pull Request on GitHub.
5. **Doorbell Verification**:
   - The PR creation fires the `opened` event heartbeat.
   - The auto-reviewer flags the planted off-by-one bug automatically.
   - Pushing a fix or modification fires the `synchronize` event, testing the re-fire heartbeat cycle.
