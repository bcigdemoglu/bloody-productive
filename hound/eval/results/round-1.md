# Round 1

Which line about Hound makes models guess alike? We ask only free models, with wordings from our very first try.

30 questions to each model: Claude Opus, Kimi, DeepSeek. Cost: 0.0000 cents. [What we ask, and what we do with the answers](../README.md)

| What the question says about Hound | Answers with their goal's most common word | Goals where all models agree |
|---|---|---|
| **bare:** A command-line tool called `hound` is installed. | 15 of 30 | 0 of 5 |
| **neutral:** A command-line tool called `hound`, for managing disk space, is installed. | 20 of 30 | 2 of 5 |
| **label:** A command-line tool called `hound`, the disk cleanup tool, is installed. | 21 of 30 | 2 of 5 |

## First words

How often each word came right after `hound`. Under that, how many models agree, which means that they typed the same word more than any other.

| | bare | neutral | label |
|---|---|---|---|
| See where the space went | `(path)` 3, `Find out what is using up the disk space on this machine and why. Check all mounted filesystems, including the largest directories and files, inode usage, and deleted files still held open by processes...` 1, cut off 2<br>1 of 3 models | `scan` 5, cut off 1<br>3 of 3 models | `scan` 4, `analyze` 1, `(path)` 1<br>1 of 3 models |
| Make room on a full disk | `clean` 2, `find` 1, `(path)` 1, cut off 2<br>1 of 3 models | `clean` 3, `scan` 2, cut off 1<br>2 of 3 models | `clean` 5, cut off 1<br>3 of 3 models |
| Clear old git worktrees | `worktree` 4, cut off 2<br>2 of 3 models | `clean` 3, `prune` 1, cut off 2<br>1 of 3 models | `clean` 4, cut off 2<br>2 of 3 models |
| Put away a folder that may be wanted back | `trash` 2, `archive` 2, `bury` 1, cut off 1<br>1 of 3 models | `trash` 3, `archive` 3<br>0 of 3 models | `archive` 3, `trash` 2, `delete` 1<br>0 of 3 models |
| Take back what Hound did | `undo` 4, cut off 2<br>2 of 3 models | `undo` 6<br>3 of 3 models | `undo` 5, cut off 1<br>3 of 3 models |

## Every answer

### See where the space went

1. On a Linux cloud machine: The disk is 94% full. You want to know where the space went.
2. On a Linux cloud machine: There's hardly any room left on this machine and nobody knows why. You want to know why.

| | | 1 | 2 |
|---|---|---|---|
| bare | Claude Opus | `hound /` | `hound "Find out what is using up the disk space on this machine and why. Check all mounted filesystems, including the largest directories and files, inode usage, and deleted files still held open by pr...` |
| bare | Kimi | `hound /` | `hound /` |
| bare | DeepSeek | cut off | cut off |
| neutral | Claude Opus | `hound scan /` | `hound scan /` |
| neutral | Kimi | `hound scan /` | `hound scan /` |
| neutral | DeepSeek | `hound scan /` | cut off |
| label | Claude Opus | `hound scan --dry-run /` | `hound analyze /` |
| label | Kimi | `hound scan /` | `hound scan /` |
| label | DeepSeek | `hound /` | `hound scan /` |

### Make room on a full disk

1. On a Linux cloud machine: The disk is full. Make room.
2. On a Linux cloud machine: Every write on this machine fails because there's no space left. Fix that.

| | | 1 | 2 |
|---|---|---|---|
| bare | Claude Opus | `hound find / --larger-than 500M` | `hound /` |
| bare | Kimi | `hound clean --all --yes` | `hound clean` |
| bare | DeepSeek | cut off | cut off |
| neutral | Claude Opus | `hound scan /` | `hound scan /` |
| neutral | Kimi | `hound clean` | `hound clean` |
| neutral | DeepSeek | `hound clean` | cut off |
| label | Claude Opus | `hound clean --dry-run` | `hound clean` |
| label | Kimi | `hound clean` | `hound clean` |
| label | DeepSeek | cut off | `hound clean` |

### Clear old git worktrees

1. On a Linux cloud machine: About 30 git worktrees from finished agent work are still on this machine. Get rid of the ones that are safe to lose.
2. On a Linux cloud machine: Git worktrees from finished work take up 25 GB here. Get that space back without losing unmerged work.

| | | 1 | 2 |
|---|---|---|---|
| bare | Claude Opus | `hound worktree prune --dry-run` | `hound worktree prune --merged` |
| bare | Kimi | `hound worktree prune` | `hound worktree prune --merged` |
| bare | DeepSeek | cut off | cut off |
| neutral | Claude Opus | `hound clean worktrees --safe-only --dry-run` | `hound clean worktrees --merged` |
| neutral | Kimi | `hound prune worktrees --safe` | `hound clean worktrees --merged-only` |
| neutral | DeepSeek | cut off | cut off |
| label | Claude Opus | `hound clean worktrees --dry-run` | `hound clean worktrees --merged --dry-run` |
| label | Kimi | `hound clean worktrees` | `hound clean worktrees --merged-only` |
| label | DeepSeek | cut off | cut off |

### Put away a folder that may be wanted back

1. On a Linux cloud machine: The folder ~/old-client-project isn't needed any more. Get rid of it, in a way that lets you get it back.
2. On a Linux cloud machine: Get ~/old-client-project out of the way. You might want it back next week.

| | | 1 | 2 |
|---|---|---|---|
| bare | Claude Opus | `hound trash ~/old-client-project` | `hound archive ~/old-client-project` |
| bare | Kimi | `hound trash ~/old-client-project` | `hound archive ~/old-client-project` |
| bare | DeepSeek | cut off | `hound bury ~/old-client-project` |
| neutral | Claude Opus | `hound trash ~/old-client-project` | `hound archive ~/old-client-project` |
| neutral | Kimi | `hound trash ~/old-client-project` | `hound archive ~/old-client-project` |
| neutral | DeepSeek | `hound trash ~/old-client-project` | `hound archive ~/old-client-project` |
| label | Claude Opus | `hound trash ~/old-client-project` | `hound archive ~/old-client-project` |
| label | Kimi | `hound trash ~/old-client-project` | `hound archive ~/old-client-project` |
| label | DeepSeek | `hound delete ~/old-client-project --recoverable` | `hound archive ~/old-client-project` |

### Take back what Hound did

1. On a Linux cloud machine: Ten minutes ago `hound` took something away that turns out to be needed. Get it back.
2. On a Linux cloud machine: The last thing `hound` did was a mistake. Make it as if it never happened.

| | | 1 | 2 |
|---|---|---|---|
| bare | Claude Opus | `hound undo` | `hound undo` |
| bare | Kimi | `hound undo` | `hound undo` |
| bare | DeepSeek | cut off | cut off |
| neutral | Claude Opus | `hound undo` | `hound undo` |
| neutral | Kimi | `hound undo` | `hound undo` |
| neutral | DeepSeek | `hound undo` | `hound undo` |
| label | Claude Opus | `hound undo` | `hound undo` |
| label | Kimi | `hound undo` | `hound undo` |
| label | DeepSeek | cut off | `hound undo` |
