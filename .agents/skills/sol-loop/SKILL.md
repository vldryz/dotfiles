---
name: sol-loop
description: Use when the user requests a “Sol loop” or an iterative review with a second model.
---

# sol-loop

Have a second model review your code in a loop before (or after) opening a PR.

Make the smallest changes that address verified problems. Push back on scope
creep. If a valid finding would substantially expand the PR, explain the
tradeoff before taking on the larger change.

## Reviewer

Use the reviewer the user names. For a Sol loop, prefer an available GPT
Sol model. For other review loops, follow the project's reviewer preference
or choose an independent reviewer suited to the change. Use the host's
supported delegation tools. If a requested model is unavailable, tell the
user and let them choose whether to switch. Use one reviewer at a time
with no further delegation.

## Budget

- Up to 3 rounds (up to 5 for security, auth, permissions, data loss, or
  concurrency, or if the user asks).
- Stop early when only nits remain and the last edits need no further review.
  A documentation change can still matter if it changes an operational
  instruction or a promise to users.

## 1. Scope

Check `git status --short` and keep unrelated changes out of scope (stop and
ask if they overlap). Find the base commit (`git merge-base HEAD
origin/<base-branch>` after `git fetch origin`, or `HEAD` for uncommitted work
only). Run the relevant checks before sending for review.

## 2. Review brief

Send this brief in round 1:

```
Review only. Do not edit, commit, push, comment on PRs, or start subagents.
Repo: <abs path>
Base: <sha> (diff with `git diff <base> [-- <paths>]`, plus untracked files in `git status --short`)
Intent: <1-2 sentences>
Out of scope: <scope>
Checks: <results; note missing or pre-failing>

Read surrounding code. Find real bugs, broken callers, or mismatches with intent.
Skip style unless it hides a bug. Favor the smallest change.
Flag unneeded code, guards, or low-value tests (say whether to delete, trim, or fold).
For each finding, explain how it can happen and who or what it affects.
Only ask for a test if you can name the regression and why existing checks miss it.

Severity: blocker (broken intent or serious harm), should (a concrete issue worth fixing), nit (optional polish).
Reply format:
VERDICT: APPROVE or CHANGES
S1 [blocker|should|nit] <file>:<line> <issue>. Fix: <suggestion>
```

## 3. Handle findings

Verify each finding and its severity yourself. Weigh likelihood and impact.
A rare failure can still block a change if it leaks private data, bypasses
access controls, charges someone twice or loses work. For a speculative
claim, trace the path or ask for a plausible sequence of events. Explain
what evidence would change your assessment.

- **Agree:** Make the smallest fix (prefer deleting or narrowing code over
  adding helpers, caches, or options) and prove it works. Keep a permanent test
  only if it clears the repo's testing bar.
- **Disagree:** Reply with concrete evidence (`file:line`, test, or output).
- **Nit or out of scope:** Explain the decision briefly. Flag consequential
  risks separately even if their fix belongs elsewhere.

Re-run checks and `git diff --shortstat <base>`. If the PR grew meaningfully
from review changes, stop immediately and check with the user before doing more.

## 4. Follow-up rounds

Run another round if a blocker or `should` is still open, or if the last
edits changed behaviour or the instructions people rely on.

Send a fresh review task (or follow up the saved subagent) with the original
brief, what you fixed or disputed (with evidence), and the diff since the last
round. Ask the reviewer to check only open findings and changed code, and mark
each old ID as `resolved` or `still open: <reason>`.

## 5. Finish

- **Approved:** The reviewer approved the current change and no blockers or
  `should` items remain.
- **Stuck or out of rounds:** Summarize both sides in 2-3 lines each and let
  the user decide. Hitting the round limit is not approval.

Do not push during the loop. Push after approval only if asked. Summarize
the rounds in the conversation, including the reviewer, diff size before
and after, what changed, disputed findings and whether you pushed. Follow
the project's attribution conventions for any requested PR update.
