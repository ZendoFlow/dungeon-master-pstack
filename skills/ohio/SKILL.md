---
name: ohio
description: >-
  Use when the user says /Ohio or returns to the keyboard (ATK): marks them ATK,
  runs /Minor-Image (pstack ketchup), loads the "Away From Keyboard (AFK)" page,
  diffs what changed while away, presents a combined pickup status, and opens
  multiple-choice question cards (with a blank custom option) for anything
  needing input.
---
# Ohio

Return-to-keyboard (ATK) pickup skill paired with `/Sayonara`. Marks the user ATK, runs `/Minor-Image` (`pstack ketchup`), compares it against the saved `Away From Keyboard (AFK)` snapshot, presents one combined status, and opens choice cards for everything needing input.

## Steps

1. **Mark ATK.** Update the workspace presence file (for example `/workspace/presence/mode.txt`, creating it if missing) to `ATK <YYYY-MM-DD HH:MM TZ> (<msg-id>)` and verify with a byte size and sha8 readback.
2. **Run `/Minor-Image`.** Load `/Minor-Image` (`pstack ketchup`) and gather everything that changed since the user's last message (completed work, new wakes/messages, open blockers, and waiting calls).
3. **Load the AFK snapshot.** Search the team's document system for the page `Away From Keyboard (AFK)`. If no page exists yet, note that no prior AFK snapshot was found and proceed from `/Minor-Image` alone.
4. **Compare and reconcile.** Diff the fresh `/Minor-Image` results against `Away From Keyboard (AFK)` into four clear buckets:
   - **Resolved while away:** AFK items that finished or became moot.
   - **Still open from before:** AFK items carrying over unchanged.
   - **New while away:** Items or wakes that arrived after the AFK snapshot.
   - **Needs your input now:** Actionable decisions or human-only steps the user can act on now. Separate any items held for a later full-access window.
5. **Present the combined pickup status.** Send one concise, plain-English pickup summary linking `Away From Keyboard (AFK)` so the user can pick up right where they left off. Keep prose short and skip already-resolved noise.
6. **Open choice cards for input.** For every actionable item in **Needs your input now**, send a multiple-choice question card with 2–4 real, verified options (recommended pick marked `primary`) and a blank custom option so the user can type their own answer. Bundle multiple decisions into a stepped card sent last (ending the turn) after the pickup summary. If nothing needs input, skip the card and end the turn with the pickup summary.

## Guardrails

- **No private personal data or secrets** in documents or chat — IDs, counts, and links only.
- **No covered permission asks:** Never ask for confirmation on work already covered by standing authority; act or report instead.
- **Proof before done:** Verify the presence-file readback and a live fetch of the AFK page before presenting the diff.
