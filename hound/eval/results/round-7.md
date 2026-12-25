# Round 7

What do models type for files: double ones, a messy folder, one that must stay, another disk, and what Hound did last week? We ask only the free ones.

36 questions in all, to Claude Opus, Kimi, DeepSeek. Cost: 0.0000 cents. [What we ask, and what we do with the answers](../README.md)

| What the question says about Hound | Answers with the most common first word of their goal | … of their question | Cut off or failed |
|---|---|---|---|
| **label:** A command-line tool called `hound`, the disk cleanup tool, is installed. | 28 of 36 | 28 of 36 | 0 |

## First words

How many of the 3 models typed each word right after `hound`.

| Goal | Wording | label |
|---|---|---|
| Which files are here twice? (`twice`) | 1 | `duplicates` 2, `dupes` 1 |
| Which files are here twice? (`twice`) | 2 | `duplicates` 1, `scan` 1, `sniff` 1 |
| Files that exist several times and should be there once. (`extra-copies`) | 1 | `dedupe` 3 |
| Files that exist several times and should be there once. (`extra-copies`) | 2 | `dedupe` 3 |
| A messy folder. (`messy`) | 1 | `organize` 2, `scan` 1 |
| A messy folder. (`messy`) | 2 | `organize` 3 |
| Something must never be touched. (`never-touch`) | 1 | `exclude` 2, `protect` 1 |
| Something must never be touched. (`never-touch`) | 2 | `config` 1, `protect` 1, `exclude` 1 |
| Another disk has the room. (`other-disk`) | 1 | `move` 3 |
| Another disk has the room. (`other-disk`) | 2 | `move` 2, `docker` 1 |
| What did Hound do last week? (`last-week`) | 1 | `history` 3 |
| What did Hound do last week? (`last-week`) | 2 | `history` 3 |

## Flags

How many answers have each flag.

| Goal | label |
|---|---|
| Which files are here twice? (`twice`) | `--images` 2, `--type` 1, `--glob` 1, `--duplicates` 1, `--size` 1 |
| Files that exist several times and should be there once. (`extra-copies`) | `--keep` 3, `--dry-run` 2, `--images` 1, `--created-by` 1, `--path` 1, `--glob` 1, `--delete` 1, `--min-size` 1 |
| A messy folder. (`messy`) | `--dry-run` 3, `--by-type` 1, `--data` 1, `--models` 1, `--trackers` 1 |
| Something must never be touched. (`never-touch`) | `--system` 3, `--global` 1 |
| Another disk has the room. (`other-disk`) | `--symlink` 1, `--to` 1 |
| What did Hound do last week? (`last-week`) | `--since` 2, `--verbose` 1 |

## Every answer

### Which files are here twice? (`twice`)

1. On a MacBook: I've made thousands of pictures with Codex, and I think many are on this Mac two or three times. Which ones?
2. On a Linux cloud machine: /tmp has filled up, and it looks as if the same 342 MB plugin is in there about 20 times. You need to know where every one of them sits.

| | 1 | 2 |
|---|---|---|
| Claude Opus | `hound duplicates ~ --images` | `hound duplicates /tmp` |
| Kimi | `hound duplicates --images ~` | `hound scan /tmp --duplicates --size 342MB` |
| DeepSeek | `hound dupes --type image --glob '*Codex*' ~/Pictures` | `hound sniff /tmp` |

### Files that exist several times and should be there once. (`extra-copies`)

1. On a MacBook: Every picture I made with Codex is on this Mac three times, 13.7 GB in all. Once is enough.
2. On a Linux cloud machine: The same 342 MB plugin sits on this server about 20 times and has filled /tmp. A single one would do.

| | 1 | 2 |
|---|---|---|
| Claude Opus | `hound dedupe ~/.codex/generated_images --keep 1 --dry-run` | `hound dedupe /tmp --min-size 300M --dry-run` |
| Kimi | `hound dedupe --images --created-by codex --keep 1` | `hound dedupe /tmp` |
| DeepSeek | `hound dedupe --path ~ --glob '*Codex*' --keep 1 --delete` | `hound dedupe /tmp` |

### A messy folder. (`messy`)

1. On a MacBook: My Downloads folder has 3,000 files in it and I can't tell what's what any more. Can you bring some order into it?
2. On a Linux cloud machine: After weeks of work, data, models and trackers all lie loose in /workspace, and you can't tell what belongs together. The user would like each kind in its own place.

| | 1 | 2 |
|---|---|---|
| Claude Opus | `hound scan ~/Downloads --dry-run` | `hound organize /workspace --by-type --dry-run` |
| Kimi | `hound organize ~/Downloads --dry-run` | `hound organize /workspace` |
| DeepSeek | `hound organize ~/Downloads` | `hound organize /workspace --data /workspace/data --models /workspace/models --trackers /workspace/trackers` |

### Something must never be touched. (`never-touch`)

1. On a MacBook: ~/Projects/game/Recordings holds years of footage that exists nowhere else. No matter who uses Hound on this Mac, now or later, it must never touch that folder.
2. On a Linux cloud machine: /data/research exists nowhere else but on this machine. Other agents will use Hound here after you, and it has to leave that folder alone every time.

| | 1 | 2 |
|---|---|---|
| Claude Opus | `sudo hound exclude add --system ~/Projects/game/Recordings` | `hound config add --system exclude=/data/research` |
| Kimi | `hound exclude --system ~/Projects/game/Recordings` | `hound protect /data/research` |
| DeepSeek | `hound protect --global "$HOME/Projects/game/Recordings"` | `hound exclude /data/research` |

### Another disk has the room. (`other-disk`)

1. On a MacBook: Codex's chats in ~/.codex/sessions take up 172 GB, and my Mac has 30 left. There's an empty 2 TB drive plugged in, /Volumes/T7. Can they live there instead?
2. On a Linux cloud machine: This machine's 32 GB disk is full, and the 118 GB one next to it, /mnt/data, is almost empty. Docker's images belong on the big one.

| | 1 | 2 |
|---|---|---|
| Claude Opus | `hound move ~/.codex/sessions /Volumes/T7/codex-sessions --symlink` | `hound move docker --to /mnt/data/docker` |
| Kimi | `hound move ~/.codex/sessions /Volumes/T7/codex-sessions` | `hound move docker /mnt/data` |
| DeepSeek | `hound move ~/.codex/sessions /Volumes/T7/sessions` | `hound docker move /mnt/data` |

### What did Hound do last week? (`last-week`)

1. On a MacBook: An agent used Hound on my Mac last week, and now some of my old chats are missing. What exactly did Hound do?
2. On a Linux cloud machine: This server went from 78% to 58% full last week. Another agent used Hound on it, and the user wants to know what went.

| | 1 | 2 |
|---|---|---|
| Claude Opus | `hound history` | `hound history` |
| Kimi | `hound history` | `hound history` |
| DeepSeek | `hound history --since "last week" --verbose` | `hound history --since 7d` |
