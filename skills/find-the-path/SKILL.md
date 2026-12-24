---
name: find-the-path
description: >-
  Use when the owner invokes /Find-The-Path or needs to complete a task
  themselves: produce a concise, numbered step-by-step guide with direct
  deep-link URLs, brief context for each step, exact values to enter, and a
  clear check that it worked.
---
# Find the Path

Give the person the shortest, clearest route to finish the task themselves—no hunting through menus, no guessing what a step is for, and no dead links.

## 1. Ground the route first
- Check what you already know (conversation, files, connected tools, or live docs) so every URL, label, and value is real.
- Verify public URLs before handing them over; never invent a deep link or click-path. If a direct URL does not exist, link the closest verified page and give the exact menu path from there.
- Keep secrets, passwords, and private personal data out of the guide; point to the user's vault or password manager instead.

## 2. Structure the guide
Start with two short lines:
- **Goal:** one sentence stating what this finishes.
- **Before you start:** prerequisites, required account/role, or time estimate (omit if none).

Then list **numbered steps** in execution order. Each step includes:
1. **Action:** one concrete move in plain language (bold the exact button, tab, or field name).
2. **Direct URL:** a clickable Markdown link to the exact page for that step (when it involves a web page, dashboard, or doc).
3. **Context:** one short line explaining *why* this step matters or what it unlocks.
4. **Exact input (when applicable):** the exact value, command, or snippet to copy/paste in a code span or fenced block.
5. **Done check:** what the screen or output looks like once that step succeeded, so they know they can move on.

## 3. Keep it tight
- One action per numbered step; split multi-screen flows into separate steps.
- Omit background essays, filler, and alternative paths unless a real fork exists—if there is a fork, label the branch plainly (`If X → Step 4; if Y → Step 5`).
- End with a one-line **Final check** confirming the overall goal is complete, plus the single most likely snag and its fix if one is known.
