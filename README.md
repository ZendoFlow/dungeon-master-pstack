# Dungeon Master pstack

A D&D-themed spell layer on top of [pstack](https://github.com/cursor/plugins/tree/main/pstack). pstack does the heavy lifting: principles, playbooks and rigorous agent workflows. **Dungeon Master pstack** gives those workflows D&D names, adds a few general spells, and ships a **Dungeon Master** agent that runs a team from one seat.

The wrappers are thin. They point to pstack's skills instead of copying them, so you keep getting pstack updates.

## Install

Install pstack first:

```bash
/add-plugin pstack
```

Then add this repository as a marketplace and install the plugin:

```bash
/plugin marketplace add ZendoHealth/dungeon-master-pstack
/plugin install dungeon-master-pstack@zendohealth-dungeon-master
```

In Claude Code:

```bash
/plugin marketplace add cursor/plugins
/plugin install pstack@cursor-plugins
/plugin marketplace add ZendoHealth/dungeon-master-pstack
/plugin install dungeon-master-pstack@zendohealth-dungeon-master
```

Then run [`/setup-pstack`](https://github.com/cursor/plugins/blob/main/pstack/skills/setup-pstack/SKILL.md) once to pick models and a reasoning budget.

## D&D Spellbook

| Spell | What it does | Backed by |
| --- | --- | --- |
| [`/Spellbook`](./skills/spellbook/SKILL.md) | Router: maps spells and core pstack workflows | this plugin |
| [`/Wish`](./skills/wish/SKILL.md) | Disciplined, playbook-driven engineering with verified proof | pstack `poteto-mode` |
| [`/Divination`](./skills/divination/SKILL.md) | Auditable, phased playbook when no narrower playbook fits | pstack `figure-it-out` |
| [`/Find-Traps`](./skills/find-traps/SKILL.md) | Find what a change could break elsewhere before shipping | pstack `blast-radius` |
| [`/Zone-of-Truth`](./skills/zone-of-truth/SKILL.md) | Adversarial review; a finding survives only if a real run proves it | pstack `interrogate` |
| [`/Polymorph`](./skills/polymorph/SKILL.md) | Rewrite a modest prompt into an ambitious one, then stop for review | this plugin |
| [`/True-Polymorph`](./skills/true-polymorph/SKILL.md) | Polymorph, then Wish, then Codify | this plugin |
| [`/Remove-Curse`](./skills/remove-curse/SKILL.md) | Remove a named obsolete instruction, keeping valid duties and history | this plugin |
| [`/Hunch`](./skills/hunch/SKILL.md) | Prove a claim before stating it; otherwise label it a hunch | this plugin |
| [`/Codify`](./skills/codify/SKILL.md) | Put a decision in its one canonical home, cited, with proof | this plugin |

The Spellbook also maps pstack's other workflows (architect, arena, how, why, unslop, swarm, the `principle-*` leaves and more) so every pstack skill stays reachable.

## Dungeon Master agent

[`agents/dungeon-master.md`](./agents/dungeon-master.md) defines the Dungeon Master, which holds five roles on one seat:

1. **Bot Doctor:** installs and maintains pstack and this plugin, runs setup and self-checks, and proves every saved change with a readback.
2. **Team Lead:** owns priorities, enforces the set pace, triages urgent work, and escalates blockers with evidence.
3. **Engineering Lead:** spawns separate **SWE** (`/Wish`), **ARCH** (`/Find-Traps`, `architect`) and **QA** (`/Zone-of-Truth`, exact-head green CI) workers per ticket, so no builder approves its own work.
4. **Scrum Master:** grooms and sizes the backlog, runs sprints, keeps the queue moving, and follows blockers to closure.
5. **Project Manager:** locks scope and acceptance before building, and treats a ticket as done only when it is merged and its production deploy is green.

## Layout

```
.cursor-plugin/plugin.json        Cursor plugin manifest
.cursor-plugin/marketplace.json   marketplace entry (source ".")
.claude-plugin/                   Claude Code marketplace and manifest
plugin.json                       agent-plugins metadata
agents/dungeon-master.md          Dungeon Master agent
skills/<spell>/SKILL.md           the Spellbook and nine spells
```

## License

MIT. See [LICENSE](./LICENSE). pstack is a separate MIT-licensed plugin by Lauren Tan and is not bundled here.
