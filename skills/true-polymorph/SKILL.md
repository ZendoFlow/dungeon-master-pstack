---
name: true-polymorph
description: >-
  Use when the owner invokes /True-Polymorph: run the 3-stage pipeline of
  Polymorph (10x spec + stop for owner GO), then Wish (build and prove the
  changes cleanly), then Firebolt (lock them permanently into their single
  canonical home with before/after proof).
---
# True-Polymorph

Three-stage pipeline that turns a modest idea into a permanent, verified upgrade: **Polymorph, then Wish, then Firebolt**.

Named after the D&D spell that reshapes something and makes the transformation permanent.

## When to use
- The owner invokes `/True-Polymorph`, or asks to Polymorph, Wish and Firebolt a process, workflow, rule or system.
- Use `/Polymorph` alone when the owner only wants the rewritten prompt without building or codifying it.

## Stage 1: Polymorph (rewrite and stop for GO)
1. Load the `polymorph` skill and follow it in full.
2. Restate the goal in one sentence and lay out all five items: **tame ceiling**, **order-of-magnitude lever**, **hard invariant**, **proof bar**, and **token-spend check**.
3. Write the rewritten prompt in a code block, stating that Stage 2 runs via `/Wish` and Stage 3 locks changes in via `/Firebolt`.
4. **Stop for owner review.** Do not start Stage 2 until the owner approves it, unless the owner already approved the rewritten prompt in the same turn.

## Stage 2: Wish (build and prove)
1. Once the owner approves, load `/Wish` (pstack `poteto-mode`) and follow its matching playbook and non-negotiables:
   - Delete dead weight first (`principle-subtract-before-you-add`) and keep diffs minimal (`principle-laziness-protocol`).
   - Check downstream impact with `/Find-Traps` (`blast-radius`) before shipping or rolling out.
   - Verify against the real artifact (`principle-prove-it-works`): self-tests, dry runs, and fresh readbacks (path, byte size, short hash).
   - Strip AI filler (`unslop`) and redundant comments (`no-comments`).
2. Never violate the Stage 1 hard invariant; if the lever conflicts with it, scale the lever down.

## Stage 3: Firebolt (make permanent)
1. Load the `firebolt` skill and follow it in full.
2. Place each resulting rule, contract or procedure in its **single canonical home**.
3. Check for and replace conflicting older rules, keeping the replaced text archived with its date and citation.
4. Save before and after copies and a proof record (byte size and short hash before and after), and ask for readbacks on any follow-ups routed to others.

## Final report
Report in plain, concise sentences:
- What changed, and the verified test or dry-run proof against the Stage 1 proof bar.
- Every canonical home updated, and what it replaced.
- Any routed follow-ups still awaiting readback.

## Guardrails
- The Stage 1 hard invariant always wins over the lever.
- Never put secrets or private personal data in prompts, posts, skills, docs or reports.
- Respect hard limits: no unapproved spending, signing, payments, production data deletion, force-push, or outside sends.
