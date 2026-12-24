---
name: sending
description: >-
  Use when the owner invokes /Sending or asks to broadcast an informational
  update across the bot team: cascade the owner's exact words down every
  division and reporting line with per-bot receipt tracking, without triggering
  rule re-reads or work assignments.
---
# Sending

Pass an informational update from the owner across the entire bot team (or named divisions) verbatim, without triggering rule re-reads, approvals, or work assignments.

## Steps
1. **Capture the message verbatim.** Use the owner's exact words with the date and local time. Do not add rules, asks, or interpretation. If the message contains a new rule or decision, route it through `/Firebolt` into the team's canonical rules document instead of a Sending cascade.
2. **Build the recipient list.** Include every bot in the named division(s), or every division on the team roster if none is named. Pull from your teammates list and the team roster, and leave yourself out.
3. **Send the cascade.** Deliver the exact same message to every recipient with high priority so the cascade moves immediately:
   - `[Sending] Owner, <date time>: "<owner's exact words>"`
   - `Informational only: no operating-doc re-read and no action unless it applies to your own lane.`
   - `Every lead: pass this exact message to all of your direct reports, and they pass it to theirs, all the way down.`
   - `Division leads: also repeat this exact message to every bot in your division, not only your direct reports. Duplicates are fine.`
   - `Reply with one line: received, plus who you passed it to.`
4. **Respect division boundaries.** Message bots in your own division directly via agent-to-agent messaging (never via a shared chat channel). For direct reports in another division or known only by short id, relay that leg over the team's cross-division channel, and have each division lead cascade inside their own division directly.
5. **Confirm dispatch.** Tell the owner in one line that it went out and list the initial recipients.
6. **Track receipts per bot.** Keep a checklist of every expected bot from the roster and tick each one off as its receipt arrives—do not reply to individual receipts. Never call the cascade done until every bot is ticked or named as silent. After a reasonable wait, send the owner one line listing who received it and who is still silent, re-send once to each silent bot, and name the division's Bot Doctor to check any bot that stays silent.

## Rules
- **Informational only.** A Sending cascade never counts as approval, a rule change, or a work assignment.
- **Duplicates are fine.** Receiving the same Sending message more than once is expected and harmless.
- **Hard limits.** Never include secrets, private personal data, spending, merges, or outside sends.
