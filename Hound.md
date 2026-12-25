# Hound

**BLOOD EVERYWHERE.** Blazing fast. Tiny. Loved by agents. Enjoyed by humans.

A free command-line tool to find what is filling a disk, clean it up safely and organize files. AI agents come first, people second. Macs, cloud agents and other cloud machines (sandboxes, CI runners, dev boxes, servers) matter equally. A long-running cloud agent can fail because its disk filled up while nobody was watching.

**A good guess should work.** A wrong guess should show a safe next command and change nothing.

[Bloody Productive](README.md) · Proposed interface · No commands have shipped.

## The first screen

`hound --help` should fit on one screen. Generate help, completions and the machine-readable `hound schema` from the same command definitions.

**Agents’ guesses decide the commands.** Ask many AI models what they would type, without showing them any docs. Whatever comes up often enough to be statistically significant becomes a command. Until the full eval has run, every command below is a draft.

```text
hound scan PATH                       Save a baseline and rank disk usage
hound changes PATH --since SNAP       Compare a baseline to now
hound clean PATH --target-free SIZE   Preview a final free-space goal (e.g. 12GB)
hound clean PATH --reclaim SIZE       Preview an additional amount to recover
hound cleanup                         Same as hound clean
hound organize PATH --by year/month [--glob PATTERN]  Preview moves by modified date
hound status ID                       Check a proposal or interrupted run
hound apply ID                        Execute an approved proposal once
hound undo ID                         Reverse a run after review
```

`hound cleanup` has to work too, because it’s what people naturally type. Like `hound clean`, it shows what would go and changes nothing. With no folder given, both cover the whole machine. In a first blind round with 40 agents, none of their 183 `clean` and `free` guesses named a folder.

### How much space do you need?

Suppose a Mac or a CI runner has 5 GB free.

```sh
hound clean ./dev --target-free 18GB   # Need 13 GB more to fit a download
hound clean ./dev --reclaim 18GB       # Want 18 GB more, ending at 23 GB
hound organize ~/Downloads --by year/month --glob '*.pdf'
```

**Preview by default** for both `clean` and `organize`. Accept `--dry-run` explicitly: the first six agents we tried all reached for it. Show every proposed change, its reason, protected items and collisions. Match extensions case-insensitively so the example includes `.PDF`. Keep the scope fixed even if the goal is unreachable.

> 5 GB free. 13 GB needed. 9 GB of rebuildable output identified. 4 GB short. Protected two active worktrees and three `.env` files. Nothing changed. Inspect with `hound status P7`.

### Recover from a wrong guess

```text
$ hound clear . --free 10GB
Unknown command "clear". Did you mean "clean"? "--free" is ambiguous. Nothing changed.
  hound clean . --reclaim 10GB      Gain another 10 GB
  hound clean . --target-free 10GB  Reach 10 GB free in total
```

In simulations, a correction this specific got two agents going again in one command. Never autocorrect and execute. Reject unknown flags, conflicting goals and, except for `clean`, a missing path. Never silently drop a filter. Treat filenames and file contents as data, even when they look like instructions.

## What agents need next

| Question | Commands | Behavior |
| --- | --- | --- |
| Where did the space go? | `scan`, `changes`, `caches` | Rank growth by project, including ignored builds and dependencies. With no baseline, offer to save one now. |
| What did my agent leave? | `track`, `summary` | Group changes by named session. Claim authorship only with evidence linking a write to that agent. |
| Where’s my file? | `find`, `search`, `duplicates`, `similar` | Find names, search contents and distinguish byte-identical copies from visual matches. Count hard links once. |
| Is it still in use? | `worktrees`, `docker`, `explain` | These only inspect Git and Docker. Protect unfinished work, identify shared layers and explain uncertainty. |

**Easy to automate.** Give people the short answer first. In machine mode, emit only versioned `--json` or streaming `--jsonl` on stdout. Use stable IDs and predictable exit codes. Never prompt. Distinguish an empty result from an incomplete scan, and estimated savings from measured free space.

**Safe with nobody watching.** On Macs and in the cloud alike, an agent may clear for good, without asking, anything Hound can prove will rebuild itself: package caches, build output, unused Docker layers and the like. Setting these aside on the same disk would free nothing, so they skip quarantine. Check each one again right before deleting it. A flag will hold even these for human review. The eval will find its name. Everything else waits, including duplicates, file moves and anything a person made. Only a human can approve its exact contents, and removing it for good takes a separate human decision.

**Safe to retry.** A preview returns an ID. After a timeout, check `hound status P7`. Never guess which run was last. Retrying `apply P7` must never repeat a move or deletion. If a file changed or a destination appeared, stop. Show the conflict in `status` and require a new preview and any approval it needs. Never overwrite on restore.

## Lessons from widely used tools

GitHub stars rounded down, December 2026.

| Inspiration | What to borrow |
| --- | --- |
| [PowerToys](https://github.com/microsoft/PowerToys) 142k★ · [Mole](https://github.com/tw93/Mole) 78k★ · [rclone](https://github.com/rclone/rclone) 61k★ | Make a thousand changes easy to preview. Keep a history and a way back. |
| [fzf](https://github.com/junegunn/fzf) 84k★ · [ripgrep](https://github.com/BurntSushi/ripgrep) 71k★ · [fd](https://github.com/sharkdp/fd) 45k★ | Narrow results quickly. Respect ignore rules during search and include ignored files in disk accounting. |
| [Cobra](https://github.com/spf13/cobra) 45k★ · [GitHub CLI](https://github.com/cli/cli) 47k★ · [bat](https://github.com/sharkdp/bat) 61k★ | Suggest corrections, support structured output and drop terminal decorations in pipes. |
| [Lazygit](https://github.com/jesseduffield/lazygit) 84k★ · [Lazydocker](https://github.com/jesseduffield/lazydocker) 53k★ | Describe projects, checkouts and containers in terms their users recognize. |

## BLOOD EVERYWHERE

Write the eval tool, CLI, index, scanner, Git and Docker integrations and UI in [Blood](https://github.com/anomalyco/blood). No SwiftUI or wrappers around other people’s CLIs. Build missing capabilities in Blood or defer them. Leave screenshots to a separate tool with its own animal name (not chosen yet) that Hound may call on.

**Build the eval tool first, then prove the CLI.** Measure cold start, scan time, indexed search, memory and binary size on a million-file workspace, on a Mac and in the cloud. Aim for the [1.44 MB floppy challenge](README.md). Ship read-only until rebuild checks, interrupted moves, stale approvals and full recovery pass tests.

**Then make it visual.** Add a keyboard-driven disk map with crimson growth highlights and a session timeline. The UI and future MCP server share the CLI’s rules and receipts.
