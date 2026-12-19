---
name: find-traps
description: >-
  D&D name for pstack blast-radius: find what a change, diff, rename, or
  rollout could break somewhere else before shipping.
---
# Find-Traps

Find-Traps is the D&D name for pstack's `blast-radius` skill. Use it for "Find-Traps", "blast radius of X", "what could this break", or when reviewing a change, diff, rename, or rollout you do not fully trust yet.

## How to run
1. Confirm `pstack` is installed (see the `spellbook` skill, Requirements). If it is missing, stop and tell the user to run `/add-plugin pstack`.
2. Load the `blast-radius` skill in full and follow it.
3. Hold to these principles:
   - Listing callers is not the job. Look for the breakage that a text search will not show: downstream consumers, pinned dependencies, data formats, schemas, flags, and code several hops away.
   - Find the one load-bearing fact the change's safety depends on, and prove it by running code or checking the real system.
   - Separate confirmed risks from checked-and-cleared items, and cite exact locations for each risk.
   - For a wide change, `arena` can run the review across several models.
4. This spell is read-and-report by default. It grants no permission to change anything; fixes follow the normal approval rules.

The underlying `blast-radius` skill is read-only; Find-Traps is an alias and entry point.
