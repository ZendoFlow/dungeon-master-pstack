---
name: zone-of-truth
description: >-
  D&D name for pstack interrogate: adversarial review of a change, design, or
  claimed fix where a finding survives only when a real run proves it.
---
# Zone-of-Truth

Zone-of-Truth is the D&D name for pstack's `interrogate` skill. Use it for adversarial review of a change, design, pipeline, or claimed fix where a finding survives only when an actual run proves it.

## How to run
1. Confirm `pstack` is installed (see the `spellbook` skill, Requirements). If it is missing, stop and tell the user to run `/add-plugin pstack`.
2. Load the `interrogate` skill in full and follow it for multi-adversary review of a repo or branch diff.
3. Apply the same rule to every probe: a finding counts only when a run against the real code or live system proves it (a failing test, a repro script, a live readback, or command output showing the wrong behavior). Leave out style opinions and hypotheticals.
4. Independently rerun each finding, keep only those that break the stated intent, and merge duplicates that share a root cause.
5. Report the intent, the verified findings with their commands and output, and the dropped findings with reasons. Do not silently apply fixes during the review. "No verified findings" is a valid result.

The underlying `interrogate` skill is read-only; Zone-of-Truth is an alias and entry point.
