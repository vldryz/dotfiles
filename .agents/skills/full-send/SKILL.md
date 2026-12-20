---
name: full-send
description: Use when the user asks to “full send” a change through a verified PR merge.
---

# Full Send

Complete the task end-to-end unattended, from current state to a merged PR.
Use this workflow when the user gives "full send" as an instruction.

## Scope

- Merge the PR once the merge gate passes.
- When a rebase is needed and the project permits it, update only this task's
  branch with `--force-with-lease` against its recorded pre-rebase remote head.
- Run the direct checks the change needs using the project's test setup,
  including browser, device or app checks when relevant.
- Follow the repository's release procedure if a release or deployment is
  part of the task. Otherwise the finish is a verified merge.

## Steps

1. **Finish the change:** Create a branch if on the default branch. Make the
   smallest change that solves the goal.
2. **Prove it:** Verify every change directly (repro before/after, repo checks,
   or running the app for UI/runtime work). Delete temporary repro tests unless
   they clear the repo's testing bar.
3. **Open the PR:** Check the intended base and use `file-pr` to open or
   update the PR with a short problem/fix summary and verification. Attach
   screenshots when they help and you have a way to upload them.
4. **Babysit to green:** Once the PR is filed, use `babysit-pr`
   (`watch_pull_request` in T3 Code) to stay active through CI and review bots.
   Prove any fixes before pushing.
5. **Merge:** When the merge gate passes, merge via the repo's normal method
   (never `--admin`). If a merge queue or auto-merge is used, wait until GitHub
   shows the PR as merged.
6. **Report:** Share the PR link, merge commit, proof, and decisions made.
   Report release or deployment results separately when applicable.

## Merge gate

All true on the latest commit:

- Proof covers every change in the diff.
- Required checks pass and required approvals are in place. Follow any
  documented project procedure for unavailable CI. A failing check still
  needs investigation.
- Each substantive finding is fixed or answered with evidence. No human
  review still requests changes.
- The PR is mergeable against its actual target and meets the repository's
  branch rules. If the branch changes, verify the new head before merging.

## Asking the user

If blocked (cannot prove the change, merge gate cannot pass, ambiguous goal,
obsolete PR, or out-of-scope action like prod/data deletion), stop watching the
PR and use the harness question tool with the PR link, blocker, and options
(recommendation first). Decide everything else yourself and list those calls in
the final report.
