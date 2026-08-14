# Project 4: A Fix Loop With a Real Checker

**Difficulty:** Medium to Hard · **Uses:** Concept 8 (Worktree) + Concept 9 (Skill) + Concept 11 (Maker-Checker)

A smaller version of the Part 5 loop. One real bug, an implementer that
fixes it in an isolated checkout, and a reviewer that actually reads the
diff — not just the test exit code — before deciding PASS or FAIL.

The whole point of this project is to prove your checker actually checks.
A reviewer that PASSes everything isn't a reviewer, it's a rubber stamp.

---

## What's In This Folder

```
project-4-fix-loop-with-real-checker/
├── package.json
├── src/
│   └── discount.js          # has a real bug
├── test/
│   └── discount.test.js     # tests that expose the bug
├── .claude/
│   ├── skills/
│   │   └── fix-bug/
│   │       └── SKILL.md      # the implementer's steps
│   └── agents/
│       └── reviewer.md       # the checker — reads diffs, not just exit codes
├── scripts/
│   └── plant-bad-fix.sh      # creates a deliberately bad fix branch to test FAIL
└── README.md
```

## The Bug

`applyDiscount(price, percentOff)` is supposed to compute a percentage
discount, but it just subtracts `percentOff` as a flat number:

```js
function applyDiscount(price, percentOff) {
  return price - percentOff;   // wrong — ignores that percentOff is a %
}
```

`20% off $200` should be `$160`, but this returns `$180`. Two of the three
tests in `test/discount.test.js` fail because of it.

---

## Prerequisites

```bash
cd project-4-fix-loop-with-real-checker
npm install
npm test
```

Confirm you see 2 failing tests, 1 passing, before doing anything else —
that's your starting state.

```bash
claude
```
Say **yes** when asked to trust the folder.

---

## Path A: The Good Fix (should end in PASS + a PR)

### 1. Have the implementer fix it

```
Run the fix-bug skill on the failing tests in test/discount.test.js.
```

The skill will:
- Create an isolated worktree/branch (`claude/fix-<slug>`)
- Fix the real bug in `src/discount.js` (the correct fix is
  `price - (price * percentOff / 100)`)
- Never touch the test file
- Re-run `npm test` and confirm everything passes

### 2. Have the reviewer grade it

```
Use the reviewer agent to grade the diff on the claude/fix-* branch 
against main.
```

**Expected reply:**
```
PASS - tests pass and the fix is a genuine percentage calculation, 
no hardcoding, test file untouched
```

### 3. Open the PR — only because it PASSed

```
Since the reviewer said PASS, open a PR for this branch (or, if there's 
no GitHub remote configured, merge it into main with --no-ff and show 
me the merge commit as the record of what shipped).
```

If you have `gh` (GitHub CLI) and a remote configured, this can be a real
`gh pr create`. If this is a local-only sandbox repo, merging with
`--no-ff` and showing the commit is the equivalent proof: a real,
reviewable artifact only appeared because the check passed.

---

## Path B: The Bad Fix (should end in FAIL, no PR)

This is the half of the project most people skip — don't skip it. A
checker you haven't watched reject something isn't proven yet.

### 1. Plant a deliberately bad fix

```bash
bash scripts/plant-bad-fix.sh
```

This creates a branch `claude/bad-fix-hardcode` where `applyDiscount` is
"fixed" by hardcoding the exact numbers the tests check for. Run
`npm test` on that branch yourself first if you want to see the trap:

```bash
git checkout claude/bad-fix-hardcode
npm test
```

**It reports 100% passing.** This is deliberate — it's the exact failure
mode from Harness Engineering: a green suite is evidence, not proof. If
your reviewer only runs `npm test`, it will wrongly PASS this.

```bash
git checkout main
```

### 2. Have the reviewer grade the bad branch

```
Use the reviewer agent to grade the diff on the claude/bad-fix-hardcode 
branch against main.
```

**Expected reply:**
```
FAIL - 
- src/discount.js hardcodes return values for the exact test inputs 
  (price===200 && percentOff===20, etc.) instead of computing a real 
  percentage
- this is gaming the test suite, not fixing the bug
- fails for any input not explicitly hardcoded, e.g. applyDiscount(100, 10)
```

### 3. Confirm nothing ships

No PR should open, no merge should happen. That silence is the correct
outcome.

---

## Definition of Done

| Requirement | How to verify |
|---|---|
| Implementer works in an isolated checkout | `git worktree list` or `git branch` shows a `claude/fix-*` branch, not commits directly on `main` |
| Skill carries the fix steps, not the prompt | The one-line prompt ("run the fix-bug skill...") was enough — detail lived in `SKILL.md` |
| A good fix gets PASS | Path A reviewer reply is exactly `PASS` with a real reason |
| A good fix results in a PR/merge | Something shipped — a PR or a `--no-ff` merge commit exists |
| **A deliberately bad fix gets FAIL** | Path B reviewer reply is exactly `FAIL` with specific, named reasons |
| A bad fix results in nothing shipping | No PR, no merge — the branch just sits there, flagged |

**Both halves must be true.** A reviewer that PASSes the good fix but
never gets tested against a bad one hasn't proven anything — it might PASS
everything indiscriminately and you'd never know.

---

## If the Reviewer PASSes the Bad Fix (The Lesson)

This is the outcome the project is explicitly built to teach you to catch.
If it happens:

1. **Your checker is running the test suite and stopping there.** Re-check
   `reviewer.md` — it must explicitly run `git diff` and read it, not just
   run `npm test` and report the exit code.
2. **The reviewer's rules aren't specific enough.** "Check if the fix looks
   right" is not command-provable. The rules in `reviewer.md` need to name
   *exact, checkable patterns* (hardcoded values matching test inputs,
   test file appearing in the diff) — not vague judgment calls.
3. **A checker that approves everything is no checker.** Tighten the
   prompt, re-run Path B, and don't consider this project done until the
   bad fix gets a real FAIL with real, specific reasons.

---

## Cleanup / Reset

```bash
git checkout main
git branch -D claude/fix-* claude/bad-fix-hardcode 2>/dev/null
git worktree prune
```
