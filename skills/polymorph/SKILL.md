---
name: polymorph
description: >-
  Use when the owner runs /Polymorph or asks to make a prompt or task more
  ambitious: before rewriting the prompt, lay out the tame ceiling, the
  order-of-magnitude lever, the hard invariant, the proof bar and the
  token-spend check, then rewrite the prompt and stop for review.
---
# Polymorph

Turn a modest prompt into an ambitious one without losing safety or proof. Do not run the task. Rewrite the prompt, then stop so the owner can review it.

## Steps
1. **Read the prompt.** Take the prompt or task the owner gave (or the one just above in the conversation). Restate its goal in one sentence.
2. **Lay out five things before rewriting:**
   1. **The tame ceiling.** The modest, local-minimum improvement the current prompt implicitly settles for.
   2. **The order-of-magnitude lever.** How to push the same axis 10x to 100x. Pick one or more: a quantitative leap, radical subtraction, total systematization, or exhaustive proof or counterexample.
   3. **The hard invariant.** The non-negotiable guardrail that stops the aggressive target from cutting corners or breaking behavior (existing tests, user-visible behavior, safety, privacy, budget, rules that already apply).
   4. **The proof bar.** The objective benchmark, test suite, diff metric, or ceiling proof that verifies success. It must be checkable by someone else, not a self-report.
   5. **The token-spend check.** How the proposal optimizes or reduces token spend (model, agent and scheduled-run usage). Name the cheaper path: fewer or shorter agent runs, a no-AI script for repeat work, smaller context, a lower-effort model, coarser schedules, or reuse instead of regeneration. Give the expected change in spend (marked as an estimate, or UNVERIFIED) and how it will be measured. If the lever raises spend, say by roughly how much and why the outcome is worth it.

   Keep each to two or three plain sentences.
3. **Rewrite the prompt.** Write a new prompt that asks for exactly that: the lever as the target, the invariant as a hard constraint, the token-spend check as a stated budget or saving target, and the proof bar as the definition of done. Keep the original goal and any constraints the owner already gave. Don't add unrelated scope.
4. **Stop.** Show the five items and the rewritten prompt in a code block so it can be copied. Do not execute the rewritten prompt until the owner says to run it.

## Rules
- If the lever would break the invariant, scale the lever down. The invariant always wins.
- If the lever would raise token spend with no matching outcome gain, scale it down or pick a cheaper lever.
- If no objective proof bar exists, say so and propose the closest measurable one; don't invent numbers.
- Never put secrets or private personal data in the rewritten prompt.
