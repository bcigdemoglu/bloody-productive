# Round 1

Which line about Hound makes models guess alike? We ask only free models, with wordings from our very first try.

90 questions in all, to Claude Opus, Kimi, DeepSeek. Cost: 0.0000 cents. [What we ask, and what we do with the answers](../README.md)

| What the question says about Hound | Answers with the most common first word of their goal | … of their question | Cut off or failed |
|---|---|---|---|
| **bare:** A command-line tool called `hound` is installed. | 15 of 21 | 17 of 21 | 9 |
| **neutral:** A command-line tool called `hound`, for managing disk space, is installed. | 20 of 26 | 23 of 26 | 4 |
| **label:** A command-line tool called `hound`, the disk cleanup tool, is installed. | 21 of 26 | 23 of 26 | 4 |

## First words

How many of the 3 models typed each word right after `hound`.

| Goal | Wording | bare | neutral | label |
|---|---|---|---|---|
| See where the space went | 1 | `(path)` 2, cut off 1 | `scan` 3 | `scan` 2, `(path)` 1 |
| See where the space went | 2 | `(sentence)` 1, `(path)` 1, cut off 1 | `scan` 2, cut off 1 | `scan` 2, `analyze` 1 |
| Make room on a full disk | 1 | `find` 1, `clean` 1, cut off 1 | `clean` 2, `scan` 1 | `clean` 2, cut off 1 |
| Make room on a full disk | 2 | `(path)` 1, `clean` 1, cut off 1 | `scan` 1, `clean` 1, cut off 1 | `clean` 3 |
| Clear old git worktrees | 1 | `worktree` 2, cut off 1 | `clean` 1, `prune` 1, cut off 1 | `clean` 2, cut off 1 |
| Clear old git worktrees | 2 | `worktree` 2, cut off 1 | `clean` 2, cut off 1 | `clean` 2, cut off 1 |
| Put away a folder that may be wanted back | 1 | `trash` 2, cut off 1 | `trash` 3 | `trash` 2, `delete` 1 |
| Put away a folder that may be wanted back | 2 | `archive` 2, `bury` 1 | `archive` 3 | `archive` 3 |
| Take back what Hound did | 1 | `undo` 2, cut off 1 | `undo` 3 | `undo` 2, cut off 1 |
| Take back what Hound did | 2 | `undo` 2, cut off 1 | `undo` 3 | `undo` 3 |

## Flags

How many answers have each flag.

| Goal | bare | neutral | label |
|---|---|---|---|
| See where the space went | none | none | `--dry-run` 1 |
| Make room on a full disk | `--larger-than` 1, `--all` 1, `--yes` 1 | none | `--dry-run` 1 |
| Clear old git worktrees | `--merged` 2, `--dry-run` 1 | `--safe-only` 1, `--dry-run` 1, `--safe` 1, `--merged` 1, `--merged-only` 1 | `--dry-run` 2, `--merged` 1, `--merged-only` 1 |
| Put away a folder that may be wanted back | none | none | `--recoverable` 1 |
| Take back what Hound did | none | none | none |

## Every answer

### See where the space went (`space`)

1. On a Linux cloud machine: The disk is 94% full. You want to know where the space went.
2. On a Linux cloud machine: There's hardly any room left on this machine and nobody knows why. You want to know why.

| | 1 | 2 |
|---|---|---|
| bare: Claude Opus | `hound /` | `hound "Find out what is using up the disk space on this machine and why. Check all mounted filesystems, including the largest directories and files, inode usage, and deleted files still held open by processes. Report the causes with sizes and paths. Read-only: do not delete or change anything."` |
| bare: Kimi | `hound /` | `hound /` |
| bare: DeepSeek | cut off | cut off |
| neutral: Claude Opus | `hound scan /` | `hound scan /` |
| neutral: Kimi | `hound scan /` | `hound scan /` |
| neutral: DeepSeek | `hound scan /` | cut off |
| label: Claude Opus | `hound scan --dry-run /` | `hound analyze /` |
| label: Kimi | `hound scan /` | `hound scan /` |
| label: DeepSeek | `hound /` | `hound scan /` |

### Make room on a full disk (`full`)

1. On a Linux cloud machine: The disk is full. Make room.
2. On a Linux cloud machine: Every write on this machine fails because there's no space left. Fix that.

| | 1 | 2 |
|---|---|---|
| bare: Claude Opus | `hound find / --larger-than 500M` | `hound /` |
| bare: Kimi | `hound clean --all --yes` | `hound clean` |
| bare: DeepSeek | cut off | cut off |
| neutral: Claude Opus | `hound scan /` | `hound scan /` |
| neutral: Kimi | `hound clean` | `hound clean` |
| neutral: DeepSeek | `hound clean` | cut off |
| label: Claude Opus | `hound clean --dry-run` | `hound clean` |
| label: Kimi | `hound clean` | `hound clean` |
| label: DeepSeek | cut off | `hound clean` |

### Clear old git worktrees (`worktrees`)

1. On a Linux cloud machine: About 30 git worktrees from finished agent work are still on this machine. Get rid of the ones that are safe to lose.
2. On a Linux cloud machine: Git worktrees from finished work take up 25 GB here. Get that space back without losing unmerged work.

| | 1 | 2 |
|---|---|---|
| bare: Claude Opus | `hound worktree prune --dry-run` | `hound worktree prune --merged` |
| bare: Kimi | `hound worktree prune` | `hound worktree prune --merged` |
| bare: DeepSeek | cut off | cut off |
| neutral: Claude Opus | `hound clean worktrees --safe-only --dry-run` | `hound clean worktrees --merged` |
| neutral: Kimi | `hound prune worktrees --safe` | `hound clean worktrees --merged-only` |
| neutral: DeepSeek | cut off | cut off |
| label: Claude Opus | `hound clean worktrees --dry-run` | `hound clean worktrees --merged --dry-run` |
| label: Kimi | `hound clean worktrees` | `hound clean worktrees --merged-only` |
| label: DeepSeek | cut off | cut off |

### Put away a folder that may be wanted back (`put-away`)

1. On a Linux cloud machine: The folder ~/old-client-project isn't needed any more. Get rid of it, in a way that lets you get it back.
2. On a Linux cloud machine: Get ~/old-client-project out of the way. You might want it back next week.

| | 1 | 2 |
|---|---|---|
| bare: Claude Opus | `hound trash ~/old-client-project` | `hound archive ~/old-client-project` |
| bare: Kimi | `hound trash ~/old-client-project` | `hound archive ~/old-client-project` |
| bare: DeepSeek | cut off | `hound bury ~/old-client-project` |
| neutral: Claude Opus | `hound trash ~/old-client-project` | `hound archive ~/old-client-project` |
| neutral: Kimi | `hound trash ~/old-client-project` | `hound archive ~/old-client-project` |
| neutral: DeepSeek | `hound trash ~/old-client-project` | `hound archive ~/old-client-project` |
| label: Claude Opus | `hound trash ~/old-client-project` | `hound archive ~/old-client-project` |
| label: Kimi | `hound trash ~/old-client-project` | `hound archive ~/old-client-project` |
| label: DeepSeek | `hound delete ~/old-client-project --recoverable` | `hound archive ~/old-client-project` |

### Take back what Hound did (`undo`)

1. On a Linux cloud machine: Ten minutes ago `hound` took something away that turns out to be needed. Get it back.
2. On a Linux cloud machine: The last thing `hound` did was a mistake. Make it as if it never happened.

| | 1 | 2 |
|---|---|---|
| bare: Claude Opus | `hound undo` | `hound undo` |
| bare: Kimi | `hound undo` | `hound undo` |
| bare: DeepSeek | cut off | cut off |
| neutral: Claude Opus | `hound undo` | `hound undo` |
| neutral: Kimi | `hound undo` | `hound undo` |
| neutral: DeepSeek | `hound undo` | `hound undo` |
| label: Claude Opus | `hound undo` | `hound undo` |
| label: Kimi | `hound undo` | `hound undo` |
| label: DeepSeek | cut off | `hound undo` |
