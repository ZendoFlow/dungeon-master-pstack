---
name: sayonara
description: >-
  Use when the user says /Sayonara or is stepping away (AFK): marks them AFK,
  runs /Minor-Image (pstack ketchup), and saves all unfinished status, open
  items, pending messages, and next steps to the "Away From Keyboard (AFK)"
  page.
---
# Sayonara

Wrap-up skill for stepping away from the keyboard (AFK). Marks the user AFK, runs `/Minor-Image` (`pstack ketchup`), and writes a clean pickup snapshot to the team's document system so `/Ohio` can resume right where you left off.

## Steps

1. **Mark AFK.** Update the workspace presence file (for example `/workspace/presence/mode.txt`, creating it if missing) to `AFK <YYYY-MM-DD HH:MM TZ> (<msg-id>)` and verify with a byte size and sha8 readback.
2. **Run `/Minor-Image`.** Load `/Minor-Image` (`pstack ketchup`) and gather everything that changed since the user's last message: completed work, unfinished/in-flight tasks, pending messages or replies, open blockers, and items waiting on the user.
3. **Locate or create the AFK page.** Search the team's document system for the page `Away From Keyboard (AFK)` and create it if missing.
4. **Write the AFK snapshot.** Update `Away From Keyboard (AFK)` cleanly (append a one-line summary of the prior snapshot under `Recent History` if one exists) with these sections:
   - **Current Snapshot:** Presence (`AFK`), timestamp in user local time, and chat/bot name.
   - **Unfinished Status & Active Work:** Each in-flight item, current state, owner, and next step.
   - **Pending Messages & Waiting Replies:** Open threads, drafts, or external replies waiting.
   - **Open Decisions & Items Needing Input:** Every human-only call with your recommended pick, risk, and deadline (note any active access constraints).
   - **Next Steps on Return:** Ordered pickup list for when the user returns.
5. **Verify and reply.** Fetch the updated `Away From Keyboard (AFK)` page to confirm the write landed (Proof before done), then send the user a concise `/Minor-Image` wrap-up with the page link.

## Guardrails

- **No private personal data or secrets** in documents or chat — IDs, counts, and links only.
- **No unapproved sends or side effects:** Do not send external messages, merge, or start irreversible actions during wrap-up.
