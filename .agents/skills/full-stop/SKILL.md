---
name: full-stop
description: Use when the user requests the “full stop” PR workflow or asks to get a PR ready and leave the merge to them.
---

# Full Stop

Complete the task end-to-end until the PR is ready for the user to merge. Never
merge it.

"Full stop" used for emphasis doesn't start this workflow. If the user asks
you to stop working, stop.

## Permissions and guardrails

- Work on this task's branch and follow the project's verification and branch
  rules. If a rebase is needed, use `--force-with-lease` against the recorded
  pre-rebase remote head when updating the branch.
- Keep the PR open for the user. Never merge it, delegate the merge, enable
  auto-merge, enqueue it or push to the default branch. Check for automatic
  merging before work and before each push. If already scheduled, pause it
  within your authority or alert the user immediately if you can't.

## Steps

1. **Finish the change:** Create a branch if on the default branch. Make the
   smallest change that solves the goal.
2. **Prove it:** Verify every change directly (repro before/after, repo checks,
   or running the app for UI/runtime work). Delete temporary repro tests unless
   they clear the repo's testing bar.
3. **Open the PR:** Check the intended base and use `file-pr` to open or
   update the PR with a short problem/fix summary and verification. Attach
   screenshots when they help and you have a way to upload them.
4. **Babysit to ready:** Once the PR is filed, use `babysit-pr`
   (`watch_pull_request` in T3 Code) to monitor CI and review bots. Prove any
   fixes before pushing.
5. **Stop at the gate:** Confirm on live GitHub that the PR is open, ready
   for review, mergeable against its target, and outside the merge queue.
   Verify auto-merge is off, required checks and approvals are satisfied and
   substantive feedback is resolved. Stop watching and hand off.

## When the user questions the change

Investigate the concern and explain the decision. A question like "Why did
you choose this default?" can be answered without changing the PR's title,
draft status or review requests.

If the user requests changes or the concern reveals a real problem, keep
the PR from merging while you address it. Use draft status when needed.
Verify the fix on the new head, restore readiness when the work is complete,
and leave the merge to the user. Preserve any hold the user put in place.

## Handoff and blockers

Give the PR link, head SHA, verification and review outcome. Say whether
the PR is ready, waiting on approval or blocked. Confirm the live merge
and draft status. If a decision belongs to the user, stop watching and
give your recommendation with the reason.
