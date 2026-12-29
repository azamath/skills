---
name: planning-tests
description: Use when deciding which tests a code change needs — before implementing a feature, fix, or refactoring, or when the user asks what to test. Contains rules for choosing test cases and the level to test them at.
---

# Planning Tests

Prove the change works with scenarios, then add unit tests only where the data can break it.

## Rules

1. **Scenarios first.** Plan one scenario per outcome the task leads to: first the result the user came for, then each different kind of ending, such as a refusal, a failure, or an empty result. Inputs that end the same way, such as several validation errors, share one scenario; their differences belong to rule 2. Run each scenario from start to end through the outermost interface the project already tests, such as an endpoint, a command, or a screen. Everything inside is real; replace only systems outside the project.
2. **Unit tests by risk.** Plan data variations only for logic that branches on a rule, parses or calculates, handles money or permissions, or writes or deletes data. Call the function that holds the logic directly, with one case per branch and per side of each limit. If no function holds it on its own, the design has to extract one.
3. **Each test catches its own breakage.** Name the breakage that makes the test fail. If another test, planned or existing, already fails on it, drop this one.

For a bug fix, the first scenario is the bug's reproduction. For a refactoring, the scenarios are the current behavior, and existing tests that cover it are enough.

## Plan

```markdown
Scenarios: `POST /orders/export`
- 3 orders → file with 3 rows
- no orders → file with headers only
- user without access → 403, no file

Units: `formatRow`
- comma in a name → quoted; breaks if escaping is lost

Not tested: button label — no logic
```

Take expected results from the task. Every requirement is covered by a case or listed under `Not tested` with the reason.
