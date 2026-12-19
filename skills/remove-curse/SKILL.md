---
name: remove-curse
description: >-
  Use when asked to remove a named obsolete instruction, workflow, identity or
  reference from an agent's active configuration while preserving valid duties
  and history.
---
# Remove Curse

## Purpose and invocation
Remove a named obsolete instruction, workflow, identity or reference from active agent configuration without damaging valid duties, dependencies or history.

Invocation: "Remove Curse: remove XYZ from [agent]." XYZ is the supplied target, not a literal string. "Preview only" stops before edits. Saving this skill does not run a cleanup.

## Procedure
1. **Define the target.** Identify the affected agent, target text or behavior, aliases, authorized replacements and protected content. Clarify only ambiguity that materially changes the scope or consequences.
2. **Inventory governing sources.** Inspect the current profile or instructions, referenced instructions, relevant skills, routines, scripts, durable memory and canonical policy documents. Classify matches as active, historical or uncertain. Record inaccessible sources and coverage gaps; never infer they are clean.
3. **Preview the bounded change.** State what will be removed or replaced, what will remain, dependencies and coverage gaps. A cleanup already authorized may proceed within that scope after the preview; do not invent a second approval gate. Seek a decision only for consequential ambiguity, expanded scope, or an action requiring its own approval. Preview-only requests stop here.
4. **Prepare recovery and check concurrency.** Record source versions and a recoverable before/after record without secrets or private personal data. Fresh-read the current source before writing. If it changed, rebase against the current version rather than overwriting newer work. Any rollback must preserve unrelated newer changes.
5. **Make bounded edits.** Remove the obsolete governing rule and repair dangling references or broken logic; do not blindly delete every text match. Preserve valid duties, reporting lines, schedules, timing, triggers and enabled or paused states unless their change was separately authorized. Use supported configuration interfaces and their native approvals.
6. **Respect shared ownership.** A request about one agent does not silently authorize changing shared policy or shared skills. Route shared changes to their authorized owner. Read-only or inaccessible sources remain explicit gaps, not successful edits.
7. **Verify saved sources.** Fresh-read every changed source, search the target and aliases again, and check affected references and scripts. A repeat pass should find no further required edits. Explain retained historical matches and unresolved uncertain matches. Do not claim the current conversation text was erased.
8. **Verify behavior separately.** Where safe and authorized, exercise the original failure case and a nearby valid behavior. Do not execute a blocked task merely to test the cleanup. If behavioral verification is unavailable, state that it remains unverified.
9. **Return one consolidated receipt per cleanup.** Report scope, inspected sources, bounded changes, retained matches, gaps, fresh saved readbacks, tests and unresolved owners. Include path, byte size and short hash for file-save claims. Distinguish saved-source verification from behavioral verification.

## Guardrails
- Success means the obsolete target no longer governs active behavior, not that every historical mention disappeared.
- Preserve transcripts, dated decisions, backups and historical facts unless deletion is separately authorized.
- Cleanup never bypasses safety, permissions, account restrictions or approval controls, and never grants permission to execute an otherwise blocked task.
- Pilot on one agent before a fleet rollout, and require saved readback evidence before claiming fleet completion.
- Recurrence monitoring is optional and separately authorized.
