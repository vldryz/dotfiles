---
name: leaving-pr-comments
description: Use when writing a GitHub PR comment, inline finding or reply to a reviewer.
---

# Leaving PR Comments

Read the discussion through the latest push. Check the current code and
what others have already said. Reply in the existing thread when possible.
Use a top-level comment when the decision affects the whole PR.

## Make the comment useful

- Lead with the conclusion.
- Cite the relevant code, behavior, check, or reproduction.
- Keep it concise and avoid filler, canned thanks, or status narration.
- Distinguish verified facts from judgment.

For a finding, show the triggering situation and the consequence. Offer a
specific fix when you know one. For example, a reviewer might write

> If the server accepts the order and the response times out, retrying
> creates a second order. Can we reuse the original request ID on retry?

For a fix, link the change and explain how you tested that scenario. A useful
reply after verifying the fix might read

> The retry now reuses the request ID. I dropped the first response after
> the server accepted the order and confirmed that both attempts returned
> the same order number.

When you disagree, identify the assumption that differs and show the
evidence. If a fact is missing, ask the question that would settle it.

## Before and after posting

Follow the repository's conventions for authorship and attribution. Preserve
contributors' credit and respect the user's preferences about disclosing agent
involvement. Include model or tool details only when requested or required.

Keep a requested draft in the conversation. When posting on the user's
behalf, check the final Markdown, quoted text and attachments for private
details. Verify that GitHub returned the comment or review URL for the
intended thread. Resolve it only once the concern has been addressed and
the reply has landed, in line with the project's review process.
