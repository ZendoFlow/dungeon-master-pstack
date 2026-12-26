# Dungeon Master pstack

[![Verify plugin](https://github.com/ZendoFlow/dungeon-master-pstack/actions/workflows/verify-plugin.yml/badge.svg?branch=main)](https://github.com/ZendoFlow/dungeon-master-pstack/actions/workflows/verify-plugin.yml)

A D&D-themed spell layer on top of [pstack](https://github.com/cursor/plugins/tree/main/pstack). pstack does the heavy lifting: principles, playbooks and rigorous agent workflows. **Dungeon Master pstack** gives 36 of those workflows D&D names, adds general spells, and ships a **Dungeon Master** agent that runs a team from one seat.

The wrappers are thin. They point to pstack's skills instead of copying them, so you keep getting pstack updates.

## Install

Install pstack first:

```bash
/add-plugin pstack
```

Then add this repository as a marketplace and install the plugin:

```bash
/plugin marketplace add ZendoFlow/dungeon-master-pstack
/plugin install dungeon-master-pstack@zendoflow-dungeon-master
```

In Claude Code:

```bash
/plugin marketplace add cursor/plugins
/plugin install pstack@cursor-plugins
/plugin marketplace add ZendoFlow/dungeon-master-pstack
/plugin install dungeon-master-pstack@zendoflow-dungeon-master
```

The marketplace install slug is `zendoflow-dungeon-master` (install id `dungeon-master-pstack@zendoflow-dungeon-master`). Users with an older install should re-install under the new slug. Other repositories, including [ZendoFlow/dungeon-master-bot](https://github.com/ZendoFlow/dungeon-master-bot), install this plugin as `dungeon-master-pstack@zendoflow-dungeon-master`. The GitHub org in the clone URL is now `ZendoFlow`.

Then run [`/setup-pstack`](https://github.com/cursor/plugins/blob/main/pstack/skills/setup-pstack/SKILL.md) ([`/Prepare-Spells`](./skills/prepare-spells/SKILL.md)) once to pick models and a reasoning budget.

The marketplace logo is [`assets/logo.svg`](./assets/logo.svg). The raw file on `main` is:

```
https://raw.githubusercontent.com/ZendoFlow/dungeon-master-pstack/main/assets/logo.svg
```

Check the repository files, manifests, logo, and skill/agent frontmatter. Verification runs in the `verify-plugin` GitHub Actions workflow (`.github/workflows/verify-plugin.yml`) on pull requests and pushes to `main`.

## D&D Spellbook: 36 pstack wrappers

| Spell | What it does | Backed by |
| --- | --- | --- |
| [`/Alarm`](./skills/alarm/SKILL.md) | Generate a project-local verification skill and zero-AI smoke checks for a site or app. | pstack `create-verification-skill` |
| [`/Arcane-Eye`](./skills/arcane-eye/SKILL.md) | Keep a reviewable decision trail for long-running or multi-step work. | pstack `show-me-your-work` |
| [`/Augury`](./skills/augury/SKILL.md) | Recommend the best skill stack and workflow for the user's current task. | pstack `poteto-help` |
| [`/Banishment`](./skills/banishment/SKILL.md) | Audit code comments, remove noise/restatements, and fix underlying clarity issues. | pstack `no-comments` |
| [`/Clone`](./skills/clone/SKILL.md) | Identify repeatable manual work and turn it into a clean, reliable automation or routine. | pstack `automate-me` |
| [`/Conjure-Woodland-Beings`](./skills/conjure-woodland-beings/SKILL.md) | Fan out N parallel workers on independent units of work and drain them cleanly. | pstack `swarm` |
| [`/Detect-Thoughts`](./skills/detect-thoughts/SKILL.md) | Restate in your own words what you think the user's intent is before executing. | pstack `in-your-own-words` |
| [`/Disguise-Self`](./skills/disguise-self/SKILL.md) | Teach the expert mental models and vocabulary for what the operator is doing. | pstack `reframe` |
| [`/Divination`](./skills/divination/SKILL.md) | design an auditable, phased playbook with falsifiable verification when no narrower playbook fits. | pstack `figure-it-out` |
| [`/Fabricate`](./skills/fabricate/SKILL.md) | Apply strict TypeScript best practices when reading, writing, or reviewing .ts/.tsx files. | pstack `typescript-best-practices` |
| [`/Find-Traps`](./skills/find-traps/SKILL.md) | find what a change, diff, rename, or rollout could break somewhere else before shipping. | pstack `blast-radius` |
| [`/Geas`](./skills/geas/SKILL.md) | Generate a project-local skill that formally verifies critical invariants. | pstack `create-formal-verification-skill` |
| [`/Guards-And-Wards`](./skills/guards-and-wards/SKILL.md) | Periodic pass that keeps a project's verification skill and smoke checks aligned with live changes. | pstack `maintain-verification-skill` |
| [`/Guidance`](./skills/guidance/SKILL.md) | Explain a body of work, system, or concept plainly so a person actually understands it. | pstack `teach` |
| [`/Identify`](./skills/identify/SKILL.md) | Explain how a system, codebase, workflow, or component works with a concrete code/file walkthrough. | pstack `how` |
| [`/Illusory-Script`](./skills/illusory-script/SKILL.md) | Layered technical writing standard (Diátaxis: tutorials, how-tos, reference, explanation). | pstack `technical-writing` |
| [`/Legend-Lore`](./skills/legend-lore/SKILL.md) | Reconstruct recent working context, files, decisions, and state from transcripts and history. | pstack `recall` |
| [`/Magic-Mouth`](./skills/magic-mouth/SKILL.md) | Build a custom interactive UI (Page, Canvas, dashboard, or tracker) for a bot. | pstack `make-bot-ui` |
| [`/Magic-Weapon`](./skills/magic-weapon/SKILL.md) | Make a task deeper and tighter, not bigger, then rewrite the brief cleanly. | pstack `sharpen` |
| [`/Major-Image`](./skills/major-image/SKILL.md) | Catch the user up like Minor-Image (ketchup), with a short generated recap video. | pstack `ketchup-video` |
| [`/Mending`](./skills/mending/SKILL.md) | Find mistakes agents keep repeating in a repo or workflow and fix the root cause structurally. | pstack `correct` |
| [`/Mighty-Fortress`](./skills/mighty-fortress/SKILL.md) | Sketch types, signatures, interfaces, and module structure before writing code. | pstack `architect` |
| [`/Minor-Image`](./skills/minor-image/SKILL.md) | Catch the user up on what changed in this chat since they were last active. | pstack `ketchup` |
| [`/Mirror-Image`](./skills/mirror-image/SKILL.md) | Spawn N parallel candidates on the same task and pick the best verified output. | pstack `arena` |
| [`/Modify-Memory`](./skills/modify-memory/SKILL.md) | Mine the active transcript for durable learnings, rules, and process improvements. | pstack `reflect` |
| [`/Prepare-Spells`](./skills/prepare-spells/SKILL.md) | Configure which models and settings pstack skills use per role. | pstack `setup-pstack` |
| [`/Purify-Food-And-Drink`](./skills/purify-food-and-drink/SKILL.md) | Cut AI tells, filler, hedging, and fluff from any writing. | pstack `unslop` |
| [`/Regenerate`](./skills/regenerate/SKILL.md) | Bring a project's formal verification skill and proofs back in line with code changes. | pstack `maintain-formal-verification-skill` |
| [`/Shield`](./skills/shield/SKILL.md) | Test-driven development loop: write a failing test first, implement the minimum fix, refactor. | pstack `tdd` |
| [`/Silence`](./skills/silence/SKILL.md) | Audit unstructured agent-facing prose and replace it with tight, scannable rules or tables. | pstack `no-prose` |
| [`/Speak-With-Animals`](./skills/speak-with-animals/SKILL.md) | Restate the last message or technical answer in plain, casual human language. | pstack `bro` |
| [`/Speak-With-Dead`](./skills/speak-with-dead/SKILL.md) | Explain why something works this way or why a past design/architecture choice was made. | pstack `why` |
| [`/Symbol`](./skills/symbol/SKILL.md) | Model and formally check a stateful system or state machine (TLA+/TLC or Lean 4). | pstack `statechart` |
| [`/True-Strike`](./skills/true-strike/SKILL.md) | Vet a performance measurement, limiter, tuning, or benchmark before trusting the numbers. | pstack `benchmark-checklist` |
| [`/Wish`](./skills/wish/SKILL.md) | disciplined, playbook-driven engineering, refactoring, debugging, and shipping with verified proof. | pstack `poteto-mode` |
| [`/Zone-Of-Truth`](./skills/zone-of-truth/SKILL.md) | adversarial review of a change, design, or claimed fix where a finding survives only when a real run proves it. | pstack `interrogate` |

## Spellbook router and general spells

| Spell | What it does |
| --- | --- |
| [`/Spellbook`](./skills/spellbook/SKILL.md) | Router for every spell in this plugin |
| [`/Polymorph`](./skills/polymorph/SKILL.md) | Rewrite a modest prompt into an ambitious one, then stop for review |
| [`/True-Polymorph`](./skills/true-polymorph/SKILL.md) | Polymorph, then Wish, then Firebolt |
| [`/Magic-Missle`](./skills/magic-missle/SKILL.md) | Pick the best skill stack with Augury and run it end-to-end without a separate approval |
| [`/Remove-Curse`](./skills/remove-curse/SKILL.md) | Remove a named obsolete instruction, keeping valid duties and history |
| [`/Detect-Magic`](./skills/detect-magic/SKILL.md) | Prove a claim before stating it; otherwise label it a hunch |
| [`/Firebolt`](./skills/firebolt/SKILL.md) | Put a decision in its one canonical home, cited, with proof |
| [`/Find-The-Path`](./skills/find-the-path/SKILL.md) | Write a numbered step-by-step guide with direct URLs, step context, exact inputs, and done checks |
| [`/Sending`](./skills/sending/SKILL.md) | Cascade an informational update from the owner across the bot team verbatim with per-bot receipt tracking |
| [`/Dream`](./skills/dream/SKILL.md) | Co-design a new product, feature, workflow, or system from scratch, then stop for review before building |
| [`/Ohio`](./skills/ohio/SKILL.md) | Return to the keyboard: mark ATK, run Minor-Image, diff the AFK snapshot, and open choice cards for input |
| [`/Sayonara`](./skills/sayonara/SKILL.md) | Step away from the keyboard: mark AFK, run Minor-Image, and save unfinished status to the AFK page |
| [`/Telepathy`](./skills/telepathy/SKILL.md) | Hand off work to a bot in another division over a shared Slack channel, with ACK, proof, and follow-up |

pstack's `principle-*` leaf skills have no D&D wrapper; the Spellbook points to them directly.

## Dungeon Master agent

[`agents/dungeon-master.md`](./agents/dungeon-master.md) defines the Dungeon Master, which holds five roles on one seat:

1. **Bot Doctor:** installs and maintains pstack and this plugin, runs setup and self-checks, and proves every saved change with a readback.
2. **Team Lead:** owns priorities, enforces the set pace, triages urgent work, and escalates blockers with evidence.
3. **Engineering Lead:** spawns separate **SWE** (`/Wish`), **ARCH** (`/Find-Traps`, `/Mighty-Fortress`) and **QA** (`/Zone-of-Truth`, exact-head green CI) workers per ticket, so no builder approves its own work.
4. **Scrum Master:** grooms and sizes the backlog, runs sprints, keeps the queue moving, and follows blockers to closure.
5. **Project Manager:** locks scope and acceptance before building, and treats a ticket as done only when it is merged and its production deploy is green.

## Layout

```
.cursor-plugin/plugin.json        Cursor plugin manifest (logo: assets/logo.svg)
.cursor-plugin/marketplace.json   marketplace entry (source "."); slug zendoflow-dungeon-master
.claude-plugin/                   Claude Code marketplace and manifest
plugin.json                       agent-plugins metadata
assets/logo.svg                   square marketplace logo
agents/dungeon-master.md          Dungeon Master agent
skills/<spell>/SKILL.md           Spellbook + 36 wrappers + 12 general spells
.github/workflows/verify-plugin.yml  JSON, logo, frontmatter, and slug checks
```

## License

MIT. See [LICENSE](./LICENSE). pstack is a separate MIT-licensed plugin by Lauren Tan and is not bundled here.
