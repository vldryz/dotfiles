---
name: babysit-pr
description: Monitor a pull request through review and CI. Use when the user asks to monitor, watch, or babysit a PR.
---

# Babysit PR

## Waiting

Use one watcher per PR. Avoid custom polling or sleep loops. Read the
current checks and open discussions before waiting so earlier feedback
gets handled too.

- **In T3 Code** finish any fixes and pushes, then call `watch_pull_request`
  and end your turn. On a wake, handle the event using the existing watch.
  Call `unwatch_pull_request` before handing off.
- **Outside T3 Code** use the host's watcher or run
  `scripts/pr-wait <pr> [--repo owner/name] --until any-change` from this
  skill's directory. Use `--until green` when waiting only for CI. Pass the
  mode explicitly because the helper's default expects particular review
  bots. A successful exit can mean just one new event. Recheck the live
  PR against the repository's requirements on return.

If a wake needs no action, end your turn silently (never post "still waiting").
When working through the GitHub CLI, if watching hits rate limits, check
`gh api rate_limit --jq .resources.graphql` and use REST endpoints
(`gh api repos/<owner>/<repo>/pulls/<n>` and `.../commits/<sha>/check-runs`)
when GraphQL is low.

## Reviews and CI

- Use check results for the current head. Revisit unresolved feedback from
  earlier commits and check whether the current code still has the problem.
  A push that fixes one thread may leave another untouched.
- Use the target branch's rules and project guidance to identify required
  checks and reviews. Verify findings from any reviewer against the code.
  Address real bugs even when the review is advisory.
- Separate real failures from flaky jobs, unavailable runners and exhausted
  quotas. Check the first useful error before retrying.
- When a reply is warranted, explain disagreements with evidence using
  `leaving-pr-comments`. Resolve discussions once the concern is addressed
  and the project's review process allows it.
- Keep the PR small. Prove each fix, keep a permanent test only if it clears
  the repo's testing bar, and prefer deleting or narrowing code. If review
  fixes start growing the PR meaningfully, stop immediately and check with the
  user.

## Base branch and merge

- Fetch the actual base branch before calling the PR ready or merging.
  Inspect overlapping changes for conflicts in behaviour. When the branch
  needs an update, follow the project's workflow and recheck the new head.
- If another PR makes this one obsolete, unwatch, report it, and ask before
  closing unless closure was authorized.
- Merge only if explicitly requested. Otherwise unwatch and report readiness
  or the remaining blocker.
