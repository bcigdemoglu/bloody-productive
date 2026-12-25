# Hound

**BLOOD EVERYWHERE.** Blazing fast. Tiny. Loved by agents. Enjoyed by humans.

A free command-line tool to find what is filling a disk, clean it up safely and organize files. AI agents come first, people second. Macs, cloud agents and other cloud machines (sandboxes, CI runners, dev boxes, servers) matter equally. A long-running cloud agent can fail because its disk filled up while nobody was watching. Windows isn’t planned yet, although it comes up in 15 of the [25 cases on people’s computers](hound/research/people-and-ai-clutter.md).

**A good guess should work.** A wrong guess should show a safe next command and change nothing.

[Bloody Productive](README.md) · Proposed interface · No commands have shipped.

## What real cases demand

We collected 56 real cases of full disks and lost files, [31 on cloud machines and servers](hound/research/cloud-agents.md) and [25 on people’s computers](hound/research/people-and-ai-clutter.md). Once built, Hound must:

- **Run with nothing free.** It has to [start](hound/research/cloud-agents.md#7-one-broken-download-cost-about-40-turns), [look](hound/research/cloud-agents.md#20-every-command-failed-even-the-one-that-shows-disk-space) and [clear](hound/research/people-and-ai-clutter.md#15-once-the-disk-is-full-the-ways-out-stop-working) without writing a file.
- **Say which limit was hit:** the disk, a [quota](hound/research/cloud-agents.md#21-a-quota-not-a-full-disk), the [number of files](hound/research/cloud-agents.md#13-two-million-small-files-and-most-of-the-disk-empty), [`/tmp`](hound/research/cloud-agents.md#22-the-real-disk-was-never-full) or [another disk](hound/research/cloud-agents.md#31-a-full-disk-next-to-an-empty-one).
- **Never take the only copy.** [Unfinished work](hound/research/people-and-ai-clutter.md#13-old-copies-can-hold-the-only-copy-of-some-work-4-to-130-gb), [databases in Docker volumes](hound/research/people-and-ai-clutter.md#20-other-peoples-databases) and [old AI chats](hound/research/people-and-ai-clutter.md#12-nobody-wants-to-lose-their-chats-25-to-172-gb-kept) count as things people made, so they wait for a human.
- **Do exactly what was agreed** and nothing beside it. One owner agreed to lose 11 GB and [lost far more](hound/research/people-and-ai-clutter.md#19-agreed-to-lose-11-gb-lost-275-gb).
- **Measure what came back** instead of promising it. One script [promised 15 GB and gave back about 1](hound/research/people-and-ai-clutter.md#14-the-size-on-screen-isnt-what-comes-back).
- **Know by name what AI tools leave behind:** [logs](hound/research/people-and-ai-clutter.md#2-logs-and-output-that-never-stopped-up-to-14-tb), [crash reports](hound/research/people-and-ai-clutter.md#1-crash-reports-nobody-saw-323-gb), [snapshots](hound/research/cloud-agents.md#11-the-bots-own-snapshots-froze-the-computer) and [project copies](hound/research/people-and-ai-clutter.md#7-a-copy-of-the-project-for-every-agent-up-to-202-gb).

## The first screen

`hound --help` should fit on one screen. Generate help, completions and the machine-readable `hound schema` from the same command definitions.

**Agents’ guesses decide the commands.** Ask many AI models what they would type, without showing them any docs. This eval runs in small rounds of a few cents, each looked at before the next. Whatever comes up often enough, by the rule in [hound/eval/README.md](hound/eval/README.md#what-becomes-a-command), becomes a command. Until then, every command below is a draft. The final ones must work on a full disk, with no saved baseline or ID.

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

`hound cleanup` has to work too, because it’s what people naturally type. With no folder given, it and `hound clean` cover the whole machine. In a first blind round with 40 agents, none of their 183 `clean` and `free` guesses named a folder.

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

Never autocorrect and execute. Reject unknown flags, conflicting goals, an [empty path](hound/research/cloud-agents.md#24-a-full-disk-turned-a-test-into-a-wipe) and, except for `clean`, a missing one. Never silently drop a filter. Treat filenames and file contents as data, even when they look like instructions.

## What agents need next

| Question | Commands | Behavior |
| --- | --- | --- |
| Where did the space go? | `scan`, `changes`, `caches` | Rank growth by project, including ignored builds and dependencies. With no baseline, offer to save one if there’s room. |
| What did my agent leave? | `track`, `summary` | Group changes by named session. Claim authorship only with evidence linking a write to that agent. |
| Where’s my file? | `find`, `search`, `duplicates`, `similar` | Find names, search contents and distinguish byte-identical copies from visual matches. Count hard links once. |
| Is it still in use? | `worktrees`, `docker`, `explain` | These only inspect Git and Docker. Protect unfinished work, identify shared layers and explain uncertainty. |

**Easy to automate.** Give people the short answer first. In machine mode, emit only versioned `--json` or streaming `--jsonl` on stdout. Use stable IDs and predictable exit codes. Never prompt. Distinguish an empty result from an incomplete scan.

**Safe with nobody watching.** On Macs and in the cloud alike, an agent may clear for good, without asking, anything Hound can prove will rebuild itself: package caches, build output, unused Docker layers and the like. Setting these aside on the same disk would free nothing, so they skip quarantine. Check each one again right before deleting it. A flag will hold even these for human review. The eval will find its name. Everything else waits, including duplicates, file moves and anything a person made. Only a human can approve its exact contents, and removing it for good takes a separate human decision.

**Safe to retry.** A preview returns an ID if there’s room to save one. After a timeout, check `hound status P7`. Never guess which run was last. Retrying `apply P7` must never repeat a move or deletion. If a file changed or a destination appeared, stop. Show the conflict in `status` and require a new preview and any approval it needs. Never overwrite on restore.

## Lessons from widely used tools

Preview a thousand changes as clearly as [PowerToys](https://github.com/microsoft/PowerToys) and [rclone](https://github.com/rclone/rclone). Search as fast as [ripgrep](https://github.com/BurntSushi/ripgrep), and narrow results like [fzf](https://github.com/junegunn/fzf). Describe projects and containers as plainly as [Lazygit](https://github.com/jesseduffield/lazygit) and [Lazydocker](https://github.com/jesseduffield/lazydocker).

## BLOOD EVERYWHERE

Write the eval tool, CLI, index, scanner, Git and Docker integrations and UI in [Blood](https://github.com/anomalyco/blood). No SwiftUI or wrappers around other people’s CLIs. Build missing capabilities in Blood or defer them. Leave screenshots to a separate tool with its own animal name (not chosen yet) that Hound may call on.

**Build the eval tool first, then prove the CLI.** Measure cold start, scan time, indexed search, memory and binary size on a disk with [four million files](hound/research/people-and-ai-clutter.md#1-crash-reports-nobody-saw-323-gb), on a Mac and in the cloud. Aim for the [1.44 MB floppy challenge](README.md). Ship read-only until rebuild checks, interrupted moves, stale approvals and full recovery pass tests.

**Hand it out in the open.** Build every release in public on GitHub. Put the same file on npm (name not decided yet) and in our own Homebrew tap. No `curl` script. [Our notes](hound/ideas/distribution.md) explain why.

**Then make it visual.** Add a keyboard-driven disk map with crimson growth highlights and a session timeline. The UI and future MCP server share the CLI’s rules and receipts.
