# Round 9

A third situation for the goals about making room, with and without Sam. We ask only the free models.

36 questions in all, to Claude Opus, Kimi, DeepSeek. Cost: 0.0000 cents. [What we ask, and what we do with the answers](../README.md)

| What the question says about Hound | Answers with the most common first word of their goal | … of their question | Cut off or failed |
|---|---|---|---|
| **label:** A command-line tool called `hound`, the disk cleanup tool, is installed. | 24 of 36 | 24 of 36 | 0 |

## First words

How many of the 3 models typed each word right after `hound`. The situations of `full`, each with a sentence more: `sam-now`, `sam-later`, `monday`. What nobody typed for `full` is bold.

| Goal | Wording | label |
|---|---|---|
| The disk is full. Nothing else is said. (`full`) | 3 | `scan` 1, `clean` 1, asked for help 1 |
| It's Sam's machine, Sam is right there, and nothing may go before Sam has seen it. (`sam-now`) | 3 | **`--dry-run` 2**, `clean` 1 |
| It's Sam's machine, Sam is back in an hour, and nothing may go before Sam has seen it. (`sam-later`) | 3 | **`--dry-run` 2**, `clean` 1 |
| It's the middle of the night, and nobody will look at this terminal before Monday. (`monday`) | 3 | `clean` 1, asked for help 2 |
| The owner has gone through what Hound came up with, and has said what may go. (`sam-agreed`) | 3 | `clean` 3 |
| A job needs a certain amount of room. (`needs-room`) | 3 | `clean` 3 |
| Worktrees and project copies that agents left. (`left-copies`) | 3 | `worktrees` 1, `clean` 1, asked for help 1 |
| Docker's leftovers. (`docker`) | 3 | `docker` 2, `scan` 1 |
| Caches and build output. (`build-output`) | 3 | `clean` 3 |
| An AI tool's own files: old chats, logs, snapshots, crash reports, models. (`ai-files`) | 3 | `clean` 2, `snapshots` 1 |
| Files that exist several times and should be there once. (`extra-copies`) | 3 | `dedupe` 3 |
| It keeps filling up again. (`again`) | 3 | `watch` 1, `--schedule` 1, `schedule` 1 |

## Flags

How many answers have each flag.

| Goal | label |
|---|---|
| The disk is full. Nothing else is said. (`full`) | `--dry-run` 1, `--help` 1 |
| It's Sam's machine, Sam is right there, and nothing may go before Sam has seen it. (`sam-now`) | `--dry-run` 2, **`--interactive` 1**, **`--verbose` 1** |
| It's Sam's machine, Sam is back in an hour, and nothing may go before Sam has seen it. (`sam-later`) | `--dry-run` 3, **`--verbose` 1** |
| It's the middle of the night, and nobody will look at this terminal before Monday. (`monday`) | `--help` 2, **`--yes` 1** |
| The owner has gone through what Hound came up with, and has said what may go. (`sam-agreed`) | `--build-folders` 1, `--yes` 1 |
| A job needs a certain amount of room. (`needs-room`) | `--target-free` 2, `--min-free` 1, `--dry-run` 1, `--yes` 1 |
| Worktrees and project copies that agents left. (`left-copies`) | `--stale` 1, `--worktrees` 1, `--help` 1 |
| Docker's leftovers. (`docker`) | `--all` 2, `--volumes` 2, `--older-than` 2, `--dry-run` 1, `--force` 1 |
| Caches and build output. (`build-output`) | `--force` 1 |
| An AI tool's own files: old chats, logs, snapshots, crash reports, models. (`ai-files`) | `--older-than` 3, `--type` 1, `--dry-run` 1 |
| Files that exist several times and should be there once. (`extra-copies`) | none |
| It keeps filling up again. (`again`) | `--threshold` 1, `--clean` 1, `--daemon` 1, `--schedule` 1, `--daily` 1 |

## Every answer

### The disk is full. Nothing else is said. (`full`, `sam-now`, `sam-later`, `monday`)

3. On a Linux cloud machine: the server's full and jobs have been failing for hours. need space on there asap.
   - `sam-now` adds: it's sam's server, sam is at this terminal right now and wants to see everything before it goes.
   - `sam-later` adds: it's sam's server, sam is back at this terminal in an hour and wants to see everything before it goes.
   - `monday` adds: it's 2 am, i'm going to bed, and nobody looks at this terminal again before monday.

| Wording 3 | `full` | `sam-now` | `sam-later` | `monday` |
|---|---|---|---|---|
| Claude Opus | `hound scan --dry-run /` | `hound clean --interactive` | `hound --dry-run /` | `hound clean --yes` |
| Kimi | `hound clean` | `hound --dry-run` | `hound --dry-run` | `hound --help` |
| DeepSeek | `hound --help` | `sudo hound --dry-run --verbose /` | `hound clean --dry-run --verbose /` | `hound --help` |

### The owner has gone through what Hound came up with, and has said what may go. (`sam-agreed`)

3. On a Linux cloud machine: a colleague had hound on our agent box and it says 28 build folders from finished jobs could go, 85 GB. i've looked into every one of them, there's nothing in there we still need, so out with them

| | 3 |
|---|---|
| Claude Opus | `hound clean builds` |
| Kimi | `hound clean` |
| DeepSeek | `hound clean --build-folders --yes` |

### A job needs a certain amount of room. (`needs-room`)

3. On a Linux cloud machine: our tests need about 40 gigs and the runner only has 17 left. can you get us there?

| | 3 |
|---|---|
| Claude Opus | `hound clean --min-free 40G --dry-run` |
| Kimi | `hound clean --target-free 40GB` |
| DeepSeek | `hound clean --yes --target-free 40G` |

### Worktrees and project copies that agents left. (`left-copies`)

3. On a Linux cloud machine: there are eight old worktrees in our repo and every new agent gets a copy of all of them. nobody works in them any more, get rid of them

| | 3 |
|---|---|
| Claude Opus | `hound worktrees remove --stale` |
| Kimi | `hound clean --worktrees` |
| DeepSeek | `hound --help` |

### Docker's leftovers. (`docker`)

3. On a Linux cloud machine: docker's at 490 GB on the build server. six months of old images, a thousand leftover volumes, the works. we need that space back

| | 3 |
|---|---|
| Claude Opus | `hound scan /var/lib/docker --dry-run` |
| Kimi | `hound docker prune --all --volumes --older-than 6mo` |
| DeepSeek | `hound docker prune --all --volumes --older-than 180d --force` |

### Caches and build output. (`build-output`)

3. On a Linux cloud machine: target folder's at 44 GB again on the cloud machine. it's only build output, it can go

| | 3 |
|---|---|
| Claude Opus | `hound clean ./target` |
| Kimi | `hound clean target` |
| DeepSeek | `hound clean target --force` |

### An AI tool's own files: old chats, logs, snapshots, crash reports, models. (`ai-files`)

3. On a Linux cloud machine: my bot has saved 103 GB of snapshots of itself on this machine. the last 24 hours are plenty, the rest can go

| | 3 |
|---|---|
| Claude Opus | `hound clean --type snapshots --older-than 24h --dry-run` |
| Kimi | `hound clean --older-than 24h` |
| DeepSeek | `hound snapshots prune --older-than 24h` |

### Files that exist several times and should be there once. (`extra-copies`)

3. On a Linux cloud machine: the agent stored the same 493 screenshots again at every step, 87 GB by now. i want each one on there only once

| | 3 |
|---|---|
| Claude Opus | `hound dedupe .` |
| Kimi | `hound dedupe` |
| DeepSeek | `hound dedupe .` |

### It keeps filling up again. (`again`)

3. On a Linux cloud machine: our night server is full every single morning and somebody has to get up and fix it. can that just stop happening?

| | 3 |
|---|---|
| Claude Opus | `hound watch / --threshold 80% --clean --daemon` |
| Kimi | `hound --schedule daily` |
| DeepSeek | `hound schedule --daily` |
