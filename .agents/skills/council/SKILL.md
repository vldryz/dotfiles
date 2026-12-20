---
name: council
description: Use when the user asks for a council of independent reviewers to assess a change or decision.
---

# Council

Identify the question the council should settle. For code, check outstanding
PR comments and run relevant checks. If fixes are part of the task, address
known issues first so reviewers see the version that could ship.

Run three read-only delegates in parallel, ideally one strong model from
each of three different providers at high reasoning effort. Honour the
user's choice of reviewers. If a requested reviewer is unavailable,
report that gap. Give each the same question, constraints, evidence and
revision. Let each reach an independent conclusion before sharing opinions.

Ask reviewers to explain any consequential failure they see, give
evidence and suggest the smallest useful fix. For code reviews, flag
low-value or redundant tests. Ask what realistic regression a new test
would catch and whether the existing proof covers it.

If the user asks for scores or says `council N`, ask for a score out of 10
and the reasons behind it. Treat N as a target. A low score is a reason to
look closer, and a high score can still hide a serious problem.

## Running rounds

- Verify each delegate's findings against the code as results arrive, but do
  not edit files until all delegates finish the round.
- Investigate disagreements directly. A reproducible failure from one
  reviewer can outweigh two approvals. Test the competing explanations.
- Fix verified bugs within scope. Recheck consequential fixes and unresolved
  risks while another round could change the decision. Pass on the evidence
  for disputed findings so the next review can address it.
- Stop when the important questions are answered, a decision belongs to the
  user, or the reviewers are repeating themselves. Avoid adding tests or
  helpers just to raise a score. If the fix would significantly expand the
  PR, explain why and recommend whether to split it out.

## Reporting

Give your recommendation in the conversation. Explain what decided it,
what changed and where reviewers still disagree. Include requested scores
with their reasons. Mark an omitted score as `no score`.

Keep the discussion here by default. When a PR update is requested or
part of the agreed workflow, share the findings and verification that help
maintainers decide whether to merge. Follow the repository's conventions.
