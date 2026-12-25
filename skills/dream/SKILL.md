---
name: dream
description: >-
  Use when the owner invokes /Dream or wants help designing or architecting a
  new product, feature, workflow, or system from scratch: explore 2–3 distinct
  design directions with trade-offs, sketch the conceptual architecture and
  flows, surface irreversible forks, and stop for review before building.
---
# Dream

Co-design the shape of a new product, feature, workflow, or system before anyone writes a spec or code. Think broad, compare real alternatives, and make the trade-offs obvious.

## 1. Frame the problem
State in 3–4 short lines (ask at most 2 sharp questions first only if a missing constraint would change the whole design):
- **Goal:** what the finished thing achieves and for whom.
- **Hard constraints:** budget, stack, latency, privacy, or compliance boundaries.
- **Non-goals:** what this design deliberately leaves out.

## 2. Explore 2–3 distinct directions
Present 2–3 genuinely different architectural or UX approaches—not minor variations of one idea:
- **Option name & core bet:** the mechanism in one plain sentence.
- **Best when / Breaks when:** concrete strengths and failure modes.
- **Cost & reversibility:** effort to build and how hard it is to change later.

Pick one **Recommended direction** and say why in two sentences.

## 3. Sketch the recommended design
Keep it concrete and visual:
- **Components & boundaries:** the 3–6 moving parts, what each owns, and where state lives.
- **Primary flow:** a short numbered walkthrough of the main user or data path (include a small Mermaid diagram when it clarifies the shape faster than prose).
- **Failure modes & guardrails:** the top 2–3 ways this breaks in production and how the design prevents or recovers from them.

## 4. Surface irreversible forks & hand off
- List only the 1–3 decisions that are costly to reverse and need the owner's call now.
- **Stop for review** — `/Dream` never writes code, edits repos, or launches builds.
- Once the direction clicks, offer the clean next spell:
  - `/Polymorph` to sharpen it into a 10x execution prompt,
  - `/Mighty-Fortress` to sketch code-level types, interfaces, and module structure, or
  - `/Firebolt` to lock the approved design into its canonical doc.
