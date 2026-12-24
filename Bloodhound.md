# Bloodhound

**BLOOD EVERYWHERE.** Blazing fast. Tiny. Loved by agents. Enjoyed by humans.

A free, local filesystem manager for people who build with AI agents. **The CLI is the first product.** A good guess should work. A wrong guess should show a safe next command and change nothing.

[Bloody Productive](README.md) · Proposed interface · No commands have shipped.

## The first screen

`hound --help` should fit on one screen. Generate help, completions and the machine-readable `hound schema` from the same command definitions.

```text
hound scan PATH                       Save a baseline and rank disk usage
hound changes PATH --since SNAP       Compare a baseline to now
hound clean PATH --target-free SIZE   Preview a final free-space goal (e.g. 12GB)
hound clean PATH --reclaim SIZE       Preview an additional amount to recover
hound organize PATH --by year/month [--glob PATTERN]  Preview moves by modified date
hound status ID                       Check a proposal or interrupted run
hound apply ID                        Execute an approved proposal once
hound undo ID                         Reverse a run after review
```

### How much space do you need?

Suppose the disk has 5 GB free.

```sh
hound clean ./dev --target-free 18GB   # Need 13 GB more to fit a download
hound clean ./dev --reclaim 18GB       # Want 18 GB more, ending at 23 GB
hound organize ~/Downloads --by year/month --glob '*.pdf'
```

**Preview by default** for both `clean` and `organize`. Accept `--dry-run` explicitly. Show every proposed change, its reason, protected items and collisions. Match extensions case-insensitively so the example includes `.PDF`. Keep the scope fixed even if the goal is unreachable.

> 5 GB free. 13 GB needed. 9 GB of rebuildable output identified. 4 GB short. Protected two active worktrees and three screenshots. Nothing moved. Inspect with `hound status P7`.

### Recover from a wrong guess

```text
$ hound cleanup . --free 10GB
Unknown command "cleanup". Did you mean "clean"? "--free" is ambiguous. Nothing changed.
  hound clean . --reclaim 10GB      Gain another 10 GB
  hound clean . --target-free 10GB  Reach 10 GB free in total
```

Suggest valid alternatives. Never autocorrect and execute. Reject unknown flags, conflicting goals and missing scope. Never silently drop a filter. Treat filenames and OCR text as data, even when they look like instructions.

## What agents need next

| Question | Commands | Behavior |
| --- | --- | --- |
| Where did the space go? | `scan`, `changes`, `caches` | Rank growth by project, including ignored builds and dependencies. With no baseline, offer to save one now. |
| What did my agent leave? | `track`, `summary` | Group changes by named session. Claim authorship only with evidence linking a write to that agent. |
| Where’s my file? | `find`, `search`, `duplicates`, `similar` | Find names, search contents and distinguish byte-identical copies from visual matches. Count hard links once. |
| Is it still in use? | `worktrees`, `docker`, `explain` | Inspect Git and Docker without modifying them. Protect unfinished work, identify shared layers and explain uncertainty. |

**Easy to automate.** Give people the short answer first. In machine mode, emit only versioned `--json` or streaming `--jsonl` on stdout. Use stable IDs and predictable exit codes. Never prompt. Distinguish an empty result from an incomplete scan.

**Safe to retry.** A preview returns an ID. Only a human can approve its exact contents. After a timeout, check `hound status P7`. Never guess which run was last. Retrying `apply P7` must never repeat a move. If a file changed or a destination appeared, stop. Show the conflict in `status` and require a new preview and approval.

**Honest about space.** Only propose cleanup of verified rebuildable files. Quarantine on the same volume frees zero bytes. Show estimated savings and measured free space separately. Require a separate human decision before permanent removal. Never overwrite on restore.

## What we learned from simulated sessions

These are design signals from one model family. No binaries ran.

- All six original agents reached for `--dry-run`. None guessed `plan` first. Lead with the task verb.
- Two agents tried different help cards. Cleanup, organization and a before/after comparison took **seven calls with mandatory snapshots and four with direct paths**. Keep IDs for comparisons, approvals and recovery.
- A generic error sent one agent back to help. Both agents given a specific correction recovered in one command.
- Three fresh agents saw the same short help and the same five tasks. All chose the intended commands and all questioned whether `*.pdf` included `.PDF`. Test varied wording and other models next.

## Lessons from widely used tools

GitHub stars rounded down, December 2026. These projects guide the design. All implementation stays in Blood.

| Inspiration | What to borrow |
| --- | --- |
| [PowerToys](https://github.com/microsoft/PowerToys) 142k★ · [Mole](https://github.com/tw93/Mole) 78k★ · [rclone](https://github.com/rclone/rclone) 61k★ | Make a thousand changes easy to preview. Keep a history and a way back. |
| [fzf](https://github.com/junegunn/fzf) 84k★ · [ripgrep](https://github.com/BurntSushi/ripgrep) 71k★ · [fd](https://github.com/sharkdp/fd) 45k★ | Narrow results quickly. Respect ignore rules during search and include ignored files in disk accounting. |
| [Cobra](https://github.com/spf13/cobra) 45k★ · [GitHub CLI](https://github.com/cli/cli) 47k★ · [bat](https://github.com/sharkdp/bat) 61k★ | Suggest corrections, support structured output and drop terminal decorations in pipes. |
| [Lazygit](https://github.com/jesseduffield/lazygit) 84k★ · [Lazydocker](https://github.com/jesseduffield/lazydocker) 53k★ | Describe projects, checkouts and containers in terms their users recognize. |
| [PaddleOCR](https://github.com/PaddlePaddle/PaddleOCR) 94k★ | Let agents locate the relevant region of a screenshot before loading the whole image. |

## BLOOD EVERYWHERE

Write the CLI, index, scanner, Git and Docker integrations, UI and OCR in [Blood](https://github.com/anomalyco/blood). No SwiftUI, Apple Vision, external OCR engines or wrappers around other CLIs. Build missing capabilities in Blood or defer them.

**Prove the CLI first.** Measure cold start, scan time, indexed search, memory and binary size on a million-file workspace. Aim for the [1.44 MB floppy challenge](README.md). Ship read-only until interrupted moves, stale approvals and full recovery pass tests.

**Then make it visual.** Add a keyboard-driven disk map with crimson growth highlights, a session timeline and optional local OCR for screenshot search and contact sheets. The UI and future MCP server share the CLI’s rules and receipts.
