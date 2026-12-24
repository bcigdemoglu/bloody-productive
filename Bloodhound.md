# Bloodhound

**BLOOD EVERYWHERE.** Blazing fast. Tiny. Loved by agents. Enjoyed by humans.

A free, local filesystem manager for people who build with AI agents. **The CLI is the first product.** An agent should finish a task knowing what changed, what’s worth keeping and what it can offer to clean up.

Proposed direction for [Bloody Productive](README.md). No commands have shipped yet.

## The experience to nail

> “What did this coding session leave behind?”

```sh
bloodhound scan ~/Code --json
# Work happens. Scan the same folder again.
bloodhound scan ~/Code --json
bloodhound changes S1 S2 --json
bloodhound plan clean S2 --target 5GiB --json
```

The agent passes snapshot IDs `S1` and `S2` between commands and returns plan `P1` for review.

> Builds grew by 6.2 GiB. I found 4.5 GiB of rebuildable files, half a GiB short of your goal. I protected a worktree with local edits and three screenshots. Nothing has moved. Review P1?

That’s a successful answer. Never broaden the search or risk someone’s work to hit a number. Distinguish changes observed during a session from changes known to have been made by an agent.

## First commands

Every command starts with `bloodhound`. Start with discovery, add plans, then enable reversible changes once recovery is proven.

| Question | Commands | What matters |
| --- | --- | --- |
| Where did my space go? | `scan ROOT` · `changes BEFORE AFTER` | Show growth by project, including ignored builds, dependencies and caches. |
| Where’s that file? | `find SNAP QUERY` · `duplicates SNAP` | Rank matches. Verify exact copies and count hard links once. |
| What’s still in use? | `worktrees SNAP` · `docker` | Identify active or unfinished work. Report Docker’s shared storage separately. Keep both inventories read-only. |
| Why this file? | `explain ITEM` | Show the evidence behind a recommendation and any reason to keep it. |
| What could I reclaim? | `plan clean SNAP --target SIZE` | Rank verified rebuildable items and report any shortfall. |
| Can you tidy Downloads? | `plan organize SNAP --by month` | Preview moves by month, type or project. Flag collisions and leave repositories intact. |
| What will change? | `review PLAN` · `apply PLAN` · `undo RECEIPT` | Review every move, apply only the approved plan and keep a way back. |
| How do I use this? | `schema` · `--help` | Let agents discover capabilities and give humans a useful example for each command. |

**For agents** · Stable IDs, versioned `--json`, streaming `--jsonl`, predictable exit codes and no prompts in machine mode. Say when results are incomplete. Give the short answer first and let the caller drill down.

**For humans** · Read by default. Require human approval for the exact plan. Stop if anything changed. Quarantine before deletion and never overwrite on restore. Show estimated savings separately from actual space freed. Moving files into quarantine frees zero bytes.

## Lessons from well-loved tools

GitHub stars are rounded down from a December 2026 snapshot. These projects inform the design. Bloodhound takes no runtime dependencies on them.

| Inspiration | What to borrow |
| --- | --- |
| [PowerToys](https://github.com/microsoft/PowerToys) · 142k★ | Make a thousand changes as easy to [preview and undo](https://learn.microsoft.com/en-us/windows/powertoys/powerrename) as one. |
| [PaddleOCR](https://github.com/PaddlePaddle/PaddleOCR) · 94k★ | Let an agent find the relevant words and region of a screenshot before loading the whole image. |
| [fzf](https://github.com/junegunn/fzf) · 84k★ | Make results easy to narrow, preview and pass to the next command. |
| [Lazygit](https://github.com/jesseduffield/lazygit) · 84k★ and [Lazydocker](https://github.com/jesseduffield/lazydocker) · 53k★ | Explain branches, worktrees and containers in their own terms. A folder’s age says little about its value. |
| [Mole](https://github.com/tw93/Mole) · 78k★ | Make the cleanup preview useful on its own. Preserve a history of actions. |
| [ripgrep](https://github.com/BurntSushi/ripgrep) · 71k★ and [fd](https://github.com/sharkdp/fd) · 45k★ | Respect ignore rules for everyday search. Count those same ignored files when explaining disk usage. |

## BLOOD EVERYWHERE

Write the CLI, scanner, index, Git and Docker integrations, UI and OCR in [Blood](https://github.com/anomalyco/blood). No SwiftUI, Apple Vision, external OCR engines or wrappers around other CLIs. Build missing capabilities in Blood or defer them.

**Prove the CLI first.** Benchmark startup, scan time, indexed search, memory and binary size on a million-file workspace. Aim for the [1.44 MB floppy challenge](README.md). Test interrupted moves, stale plans and full recovery before enabling writes.

**Then make it visual.** Build a keyboard-driven disk map and session timeline, with crimson highlights for growth. Add local screenshot search through `shots index`, `shots find` and `shots sheet`. Keep OCR optional and the core tiny. The UI and future MCP server use the same decisions, plans and receipts as the CLI.
