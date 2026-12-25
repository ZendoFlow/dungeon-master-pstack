---
name: spellbook
description: >-
  The Dungeon Master Spellbook. Use when someone invokes /Spellbook, names a
  D&D spell from this plugin, or asks which spell maps to a pstack skill.
  Requires pstack; routes each of the 36 D&D pstack wrappers to its pstack
  skill and lists the general spells in this plugin.
---
# Spellbook

The Spellbook is the router for **Dungeon Master pstack**, a D&D-themed layer on top of [pstack](https://github.com/cursor/plugins/tree/main/pstack). pstack does the heavy lifting. This plugin gives 36 of its workflows D&D names and adds general spells.

## Requirements
1. Check that `pstack` is installed: look for a `skills/poteto-mode/SKILL.md` under the installed plugins (for example `~/.cursor/plugins/`). A missing entry in your skill catalog does not prove it is absent.
2. If `pstack` is missing, stop and tell the user to install it with `/add-plugin pstack` (in Claude Code: `/plugin marketplace add cursor/plugins` then `/plugin install pstack@cursor-plugins`).
3. Load the target skill in full and follow it. Do not copy or paraphrase pstack's text into this plugin.

## The 36 D&D pstack wrappers

| Spell | Command | What it does | pstack skill |
| --- | --- | --- | --- |
| Alarm | `/Alarm` | Generate a project-local verification skill and zero-AI smoke checks for a site or app. | pstack `create-verification-skill` |
| Arcane-Eye | `/Arcane-Eye` | Keep a reviewable decision trail for long-running or multi-step work. | pstack `show-me-your-work` |
| Augury | `/Augury` | Recommend the best skill stack and workflow for the user's current task. | pstack `poteto-help` |
| Banishment | `/Banishment` | Audit code comments, remove noise/restatements, and fix underlying clarity issues. | pstack `no-comments` |
| Clone | `/Clone` | Identify repeatable manual work and turn it into a clean, reliable automation or routine. | pstack `automate-me` |
| Conjure-Woodland-Beings | `/Conjure-Woodland-Beings` | Fan out N parallel workers on independent units of work and drain them cleanly. | pstack `swarm` |
| Detect-Thoughts | `/Detect-Thoughts` | Restate in your own words what you think the user's intent is before executing. | pstack `in-your-own-words` |
| Disguise-Self | `/Disguise-Self` | Teach the expert mental models and vocabulary for what the operator is doing. | pstack `reframe` |
| Divination | `/Divination` | design an auditable, phased playbook with falsifiable verification when no narrower playbook fits. | pstack `figure-it-out` |
| Fabricate | `/Fabricate` | Apply strict TypeScript best practices when reading, writing, or reviewing .ts/.tsx files. | pstack `typescript-best-practices` |
| Find-Traps | `/Find-Traps` | find what a change, diff, rename, or rollout could break somewhere else before shipping. | pstack `blast-radius` |
| Geas | `/Geas` | Generate a project-local skill that formally verifies critical invariants. | pstack `create-formal-verification-skill` |
| Guards-And-Wards | `/Guards-And-Wards` | Periodic pass that keeps a project's verification skill and smoke checks aligned with live changes. | pstack `maintain-verification-skill` |
| Guidance | `/Guidance` | Explain a body of work, system, or concept plainly so a person actually understands it. | pstack `teach` |
| Identify | `/Identify` | Explain how a system, codebase, workflow, or component works with a concrete code/file walkthrough. | pstack `how` |
| Illusory-Script | `/Illusory-Script` | Layered technical writing standard (Diátaxis: tutorials, how-tos, reference, explanation). | pstack `technical-writing` |
| Legend-Lore | `/Legend-Lore` | Reconstruct recent working context, files, decisions, and state from transcripts and history. | pstack `recall` |
| Magic-Mouth | `/Magic-Mouth` | Build a custom interactive UI (Page, Canvas, dashboard, or tracker) for a bot. | pstack `make-bot-ui` |
| Magic-Weapon | `/Magic-Weapon` | Make a task deeper and tighter, not bigger, then rewrite the brief cleanly. | pstack `sharpen` |
| Major-Image | `/Major-Image` | Catch the user up like Minor-Image (ketchup), with a short generated recap video. | pstack `ketchup-video` |
| Mending | `/Mending` | Find mistakes agents keep repeating in a repo or workflow and fix the root cause structurally. | pstack `correct` |
| Mighty-Fortress | `/Mighty-Fortress` | Sketch types, signatures, interfaces, and module structure before writing code. | pstack `architect` |
| Minor-Image | `/Minor-Image` | Catch the user up on what changed in this chat since they were last active. | pstack `ketchup` |
| Mirror-Image | `/Mirror-Image` | Spawn N parallel candidates on the same task and pick the best verified output. | pstack `arena` |
| Modify-Memory | `/Modify-Memory` | Mine the active transcript for durable learnings, rules, and process improvements. | pstack `reflect` |
| Prepare-Spells | `/Prepare-Spells` | Configure which models and settings pstack skills use per role. | pstack `setup-pstack` |
| Purify-Food-And-Drink | `/Purify-Food-And-Drink` | Cut AI tells, filler, hedging, and fluff from any writing. | pstack `unslop` |
| Regenerate | `/Regenerate` | Bring a project's formal verification skill and proofs back in line with code changes. | pstack `maintain-formal-verification-skill` |
| Shield | `/Shield` | Test-driven development loop: write a failing test first, implement the minimum fix, refactor. | pstack `tdd` |
| Silence | `/Silence` | Audit unstructured agent-facing prose and replace it with tight, scannable rules or tables. | pstack `no-prose` |
| Speak-With-Animals | `/Speak-With-Animals` | Restate the last message or technical answer in plain, casual human language. | pstack `bro` |
| Speak-With-Dead | `/Speak-With-Dead` | Explain why something works this way or why a past design/architecture choice was made. | pstack `why` |
| Symbol | `/Symbol` | Model and formally check a stateful system or state machine (TLA+/TLC or Lean 4). | pstack `statechart` |
| True-Strike | `/True-Strike` | Vet a performance measurement, limiter, tuning, or benchmark before trusting the numbers. | pstack `benchmark-checklist` |
| Wish | `/Wish` | disciplined, playbook-driven engineering, refactoring, debugging, and shipping with verified proof. | pstack `poteto-mode` |
| Zone-Of-Truth | `/Zone-Of-Truth` | adversarial review of a change, design, or claimed fix where a finding survives only when a real run proves it. | pstack `interrogate` |

## General spells in this plugin

| Spell | Command | What it does |
| --- | --- | --- |
| Spellbook | `/Spellbook` | This router |
| Polymorph | `/Polymorph` | Rewrite a modest prompt into an ambitious one, then stop for review |
| True-Polymorph | `/True-Polymorph` | Polymorph, then Wish, then Firebolt |
| Magic-Missle | `/Magic-Missle` | Pick the best skill stack with Augury and run it end-to-end without a separate approval |
| Remove Curse | `/Remove-Curse` | Remove a named obsolete instruction while keeping valid duties and history |
| Detect-Magic | `/Detect-Magic` | Prove a claim before stating it; otherwise label it a hunch |
| Firebolt | `/Firebolt` | Put a decision in its one canonical home, cited, with proof |
| Find-The-Path | `/Find-The-Path` | Write a numbered step-by-step guide with direct URLs, step context, exact inputs, and done checks |
| Sending | `/Sending` | Cascade an informational update from the owner across the bot team verbatim with per-bot receipt tracking |
| Dream | `/Dream` | Co-design a new product, feature, workflow, or system from scratch, then stop for review before building |
| Ohio | `/Ohio` | Return to the keyboard: mark ATK, run Minor-Image, diff the AFK snapshot, and open choice cards for input |
| Sayonara | `/Sayonara` | Step away from the keyboard: mark AFK, run Minor-Image, and save unfinished status to the AFK page |
| Telepathy | `/Telepathy` | Hand off work to a bot in another division over a shared Slack channel, with ACK, proof, and follow-up |

## Principles
pstack ships one leaf skill per principle, named `principle-*` (for example `principle-prove-it-works`, `principle-laziness-protocol`, `principle-subtract-before-you-add`). These have no D&D wrapper. Read the leaf skill before citing or applying it.

## Agent
The `dungeon-master` agent runs a team from one seat as Bot Doctor, Team Lead, Engineering Lead (separate SWE, ARCH and QA workers), Scrum Master and Project Manager, using pstack and this Spellbook.
