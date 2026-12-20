---
name: catch-up
description: Use when the user says “catch up” or “catch me up” to revisit earlier work and see what changed.
---

# Catch Up

Find out what changed while the user was away, whether the original problem
still exists and what we should do next. Start with the latest instructions
and decisions in the thread. Carry forward any work the user already asked
for. If they only want a recap, give them the current picture.

Take care of straightforward outstanding work and clean up resources that
clearly belong to this task and are no longer needed. For decisions that
affect teammates or change a commitment, check what the user has authorised.
When a decision is still theirs, give a recommendation and the reason.

## 1. Check if the work is still needed

Fetch latest `origin` and verify against live GitHub and the current default
branch:

- Was our PR already merged or closed?
- Does the problem still exist on the default branch (not fixed, removed, or
  obsoleted by newer architecture)?
- Is a core teammate already further along (merged fix or further-along open
  PR)?
- Is it still significant enough to deserve the user's attention?

Choose **DROP** only when the evidence is clear. Choose **CONTINUE** when the
work is still needed or when dropping is a borderline call.

## 2A. DROP — wrap up obsolete work

1. **Check ownership.** Link the change that supersedes ours. When closure
   is authorised, close our obsolete PR or issue with a one-line reason. If
   a teammate's *open* PR takes over, leave the shared issue open until the
   fix lands. Leave their PR in their hands.
2. **Hand off useful context.** If the user asked us to coordinate, share
   any missing evidence or test case on the relevant thread. Check for an
   existing handoff first. Use `leaving-pr-comments` for GitHub replies.
3. **Clean up.** Stop task-started processes and resources (dev servers,
   watchers, tunnels, preview processes, temp databases/branches) strictly by
   recorded handle (task ID, PID after checking its command line, DB/branch
   name) — never by port, process name, or pattern. Leave shared data,
   unhandled items, and user-owned dirty worktree files untouched and note
   them. In T3 Code, call `unwatch_pull_request` if watching.
4. **Wrap up.** Report what superseded the work and what you cleaned up.
   If the user asked to settle the thread in T3 Code, use
   `t3_thread_organize` with `settle` once the work is accounted for.
   On any failure, report the blocker and leave the thread unsettled.

## 2B. CONTINUE — move the work forward

1. **Check the current design.**
   - Check base-branch changes since divergence for conceptual conflicts
     (changed APIs, invariants, or deleted/moved paths) — a clean rebase does
     not prove the implementation still fits.
   - If the goal still holds but the implementation no longer fits, stop before
     pushing and explain the smallest credible rewrite.
   - If the task includes bringing the branch up to date, rebase onto the
     freshly fetched base. Use a disposable worktree if the active one has
     uncommitted edits. Verify intent with `git range-diff` and run focused
     checks. When publishing a rewritten branch is authorised, use
     `--force-with-lease` against the recorded pre-rebase remote head.
   - Otherwise explain any drift and its impact. Preserve uncommitted work.
2. **Give a 15-second recap.** Leave the thread open. Tell the user why the
   problem still matters, link the PR or issue, and recap what changed,
   including current CI and review status. List the remaining work or
   blockers and recommend the next action or decision.
