---
name: magic-missle
description: >-
  Use when the owner invokes /Magic-Missle: run Augury (pstack poteto-help) to pick
  the best skill stack for the goal and execute it end-to-end immediately,
  without pausing for a separate approval, while preserving all hard safety
  limits.
---
# Magic Missle

Invoke `/Magic-Missle <goal>` when the owner wants you to pick the best skill stack (via `/Augury`, pstack `poteto-help`) and **execute it immediately end-to-end without stopping for a separate GO approval**.

## When to use
- The owner types `/Magic-Missle <goal>` or explicitly asks to run Magic Missle on a task.
- Use `/Augury` (`poteto-help`) alone when the owner only wants a recommendation without executing.

## Steps
1. **Select the best stack (`/Augury`).** Load pstack `poteto-help` and inspect the owner's goal, repo or workspace state, and the available pstack and Spellbook skills. Pick the single highest-leverage skill chain (for example `/True-Polymorph`, then `/Wish`, then `/Firebolt`; `/Alarm` plus `/Guards-and-Wards`; `/Divination`; `/Find-Traps`; or `/Zone-of-Truth`).
2. **State the chosen stack in one short line.** Tell the owner which skills you picked and start immediately. Do not pause to ask for permission or a separate Stage 1 GO.
3. **Execute end-to-end.**
   - Run the selected skill chain directly to completion.
   - If `/True-Polymorph` is selected, write the concise Stage 1 five-item spec (tame ceiling, lever, hard invariant, proof bar, token-spend check) in your plan or receipt and proceed straight into Stage 2 (`/Wish`) and Stage 3 (`/Firebolt`) without pausing for owner GO.
   - Keep diffs minimal, run `/Find-Traps` (`blast-radius`) before rollout, and verify against real artifacts (`principle-prove-it-works` plus a fresh readback with byte size and short hash).
4. **Report the verified result.** Deliver the concrete outcome, exact proof (commands, exit codes, links, readbacks), and any routed follow-ups.

## Hard invariants (never overridden by Magic Missle)
- Magic Missle pre-authorizes only the choice and execution of skills. It never bypasses hard limits: no unapproved spending, signing, payments, production data deletion, force-push, deleting shared skills, or unapproved outside sends.
- Never put secrets or private personal data in code, logs, posts, tickets or reports.
- Never fabricate results or skip readback verification.
- Respect all standing review, CI, architecture and QA merge gates.
