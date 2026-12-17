---
name: code-correctness
description: Use when checking that a code change does what its task asked for — before declaring a task done, or when reviewing a change against its issue, spec, or intent. Contains rules for task fit, edge cases, failure paths, callers, bug fixes, and tests.
---

# Code Correctness

Rules that check a change does what its task asked for and does it right. The task is the intent plus the related material: issue, spec, PR description. Each finding needs a concrete case: this input or situation leads to this wrong result.

## Task rules

- **Do every requirement.** Each requirement of the task is implemented in full: no part missing, stubbed, or left as a TODO. Code that only supports a requirement, such as a helper nothing calls yet, does not deliver it. A requirement met by other means than the task describes is met. Quote the requirement in the finding.
- **Do it the way the task says.** A requirement that looks implemented gives the result the task describes, for the inputs the task names.
- **Add nothing unasked.** Behavior the task did not ask for is a finding: a new option, a changed default, an existing condition widened or narrowed, a side effect elsewhere.

## Behavior rules

- **Handle edge inputs.** Empty, null versus falsy, zero, one, the last item, boundary values, duplicates, rounding, time zones: each one the code can receive gives a correct result. At each limit, check the values just below and just above it against the rule the code implements, not only the task's examples; off-by-one errors show up here.
- **Define the failure path.** Each step that can fail leads to a defined outcome: the caller learns of the failure, and no data is left half-written. Required side effects, callbacks, and cleanup still run on early returns and thrown errors.
- **Keep state consistent.** Two runs, requests, or processes at once cannot interleave into a wrong result: check-then-write races, lost updates, state updated in one place and not its copy.
- **Keep callers working.** When a signature, return value, or behavior changes, every caller is updated or still correct. Grep for them.
- **Handle every new value.** When the change adds a value, such as an enum member, status, or type, or widens what an input accepts, every consumer that branches on, filters by, or displays it handles it, including consumers outside the diff.

## Bug fix rules

- **Fix the cause.** The fix sits where the system first went wrong. A guard, retry, swallowed error, or clamped value at the place the symptom surfaced is a finding unless the state it handles is legitimate.
- **Fix every instance.** The same fault elsewhere, such as in a sibling caller or a copy of the code, is fixed too.

## Test rules

- **Test what can break.** New logic with a branch, parser, data write, money, or security, and every bug fix, has a test that fails when that behavior breaks. Values that share a branch each get their own case: one passing case does not cover its siblings.
- **Assert behavior.** A test drives the code through its public interface and asserts what callers observe, with the expected value taken from the task, not computed by the code under test. A test that still passes when the behavior breaks is a finding.
- **Keep gates honest.** A removed, skipped, or relaxed test, assertion, threshold, timeout, or snapshot is a finding unless the change shows the measurement or decision behind it.
