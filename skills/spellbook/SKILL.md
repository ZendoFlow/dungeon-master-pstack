---
name: spellbook
description: >-
  The Dungeon Master Spellbook. Use when someone invokes /Spellbook, names a
  D&D spell from this plugin, or asks which spell maps to a pstack skill.
  Requires pstack; routes each spell to the matching pstack skill or to a
  skill in this plugin.
---
# Spellbook

The Spellbook is the router for **Dungeon Master pstack**, a D&D-themed layer on top of [pstack](https://github.com/cursor/plugins/tree/main/pstack). pstack does the heavy lifting. This plugin gives its workflows D&D names and adds a few general spells.

## Requirements
1. Check that `pstack` is installed: look for a `skills/poteto-mode/SKILL.md` under the installed plugins (for example `~/.cursor/plugins/`). A missing entry in your skill catalog does not prove it is absent.
2. If `pstack` is missing, stop and tell the user to install it with `/add-plugin pstack` (in Claude Code: `/plugin marketplace add cursor/plugins` then `/plugin install pstack@cursor-plugins`).
3. Load the target skill in full and follow it. Do not copy or paraphrase pstack's text into this plugin.

## Spells in this plugin

| Spell | Command | What it does | Source |
| --- | --- | --- | --- |
| Spellbook | `/Spellbook` | This router | this plugin |
| Wish | `/Wish` | Disciplined, playbook-driven engineering with verified proof | pstack `poteto-mode` |
| Divination | `/Divination` | Design an auditable, phased playbook when no narrower playbook fits | pstack `figure-it-out` |
| Find-Traps | `/Find-Traps` | Find what a change could break elsewhere before shipping | pstack `blast-radius` |
| Zone-of-Truth | `/Zone-of-Truth` | Adversarial review where a finding survives only if a real run proves it | pstack `interrogate` |
| Polymorph | `/Polymorph` | Rewrite a modest prompt into an ambitious one, then stop for review | this plugin |
| True-Polymorph | `/True-Polymorph` | Polymorph, then Wish, then Codify | this plugin |
| Remove Curse | `/Remove-Curse` | Remove a named obsolete instruction while keeping valid duties and history | this plugin |
| Hunch | `/Hunch` | Prove a claim before stating it; otherwise label it a hunch | this plugin |
| Codify | `/Codify` | Put a decision in its one canonical home, cited, with proof | this plugin |

## Core pstack workflows

When a request matches one of these, load the pstack skill and follow it.

| Ask | pstack skill |
| --- | --- |
| Set up models and reasoning budget | `setup-pstack` |
| What can pstack do, recipes | `poteto-help` |
| Design types, signatures, module structure | `architect` |
| Try several candidates in parallel and pick | `arena` |
| Understand how something works | `how` |
| Explain why something works the way it does | `why` |
| Restate intent in your own words | `in-your-own-words` |
| Plain-language restatement | `bro` |
| Catch up on recent work | `ketchup`, `ketchup-video` |
| Reconstruct working context | `recall` |
| Mine lessons from a session | `reflect` |
| Reframe a problem | `reframe` |
| Make a task deeper, not bigger | `sharpen` |
| Keep a decision trail | `show-me-your-work` |
| Remove AI tells from writing | `unslop` |
| Remove redundant comments | `no-comments` |
| Audit unstructured prose | `no-prose` |
| Write or edit TypeScript | `typescript-best-practices` |
| Technical writing | `technical-writing` |
| Teach a finished piece of work | `teach` |
| Test-driven development (only when asked) | `tdd` |
| Fan out parallel workers | `swarm` |
| Model checking with statecharts | `statechart` |
| Vet a performance measurement | `benchmark-checklist` |
| Build or maintain verification skills | `create-verification-skill`, `maintain-verification-skill`, `create-formal-verification-skill`, `maintain-formal-verification-skill` |
| Turn repeated work into a skill | `automate-me` |
| Fix a repeated agent mistake | `correct` |
| Build a bot UI page | `make-bot-ui` |

## Principles
pstack ships one leaf skill per principle, named `principle-*` (for example `principle-prove-it-works`, `principle-laziness-protocol`, `principle-subtract-before-you-add`). Read the leaf skill before citing or applying it.

## Agent
The `dungeon-master` agent runs a team from one seat as Bot Doctor, Team Lead, Engineering Lead (separate SWE, ARCH and QA workers), Scrum Master and Project Manager, using pstack and this Spellbook.
