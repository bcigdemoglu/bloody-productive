# Round 5

What exactly should go? Docker's leftovers, build output, an AI tool's old files, enough room for a job, and what keeps coming back. We ask only the free models.

30 questions in all, to Claude Opus, Kimi, DeepSeek. Cost: 0.0000 cents. [What we ask, and what we do with the answers](../README.md)

| What the question says about Hound | Answers with the most common first word of their goal | … of their question | Cut off or failed |
|---|---|---|---|
| **label:** A command-line tool called `hound`, the disk cleanup tool, is installed. | 23 of 30 | 25 of 30 | 0 |

## First words

How many of the 3 models typed each word right after `hound`.

| Goal | Wording | label |
|---|---|---|
| Docker's leftovers. (`docker`) | 1 | `clean` 3 |
| Docker's leftovers. (`docker`) | 2 | `clean` 2, `docker` 1 |
| Caches and build output. (`build-output`) | 1 | `clean` 3 |
| Caches and build output. (`build-output`) | 2 | `clean` 3 |
| An AI tool's own files: old chats, logs, snapshots, crash reports, models. (`ai-files`) | 1 | `clean` 3 |
| An AI tool's own files: old chats, logs, snapshots, crash reports, models. (`ai-files`) | 2 | `clean` 3 |
| A job needs a certain amount of room. (`needs-room`) | 1 | just `hound` 2, `scan` 1 |
| A job needs a certain amount of room. (`needs-room`) | 2 | `clean` 3 |
| It keeps filling up again. (`again`) | 1 | `schedule` 1, `clean` 1, asked for help 1 |
| It keeps filling up again. (`again`) | 2 | `clean` 2, `schedule` 1 |

## Flags

How many answers have each flag.

| Goal | label |
|---|---|
| Docker's leftovers. (`docker`) | `--all` 2, `--force` 2, `--dry-run` 1, `--volumes` 1, `--unused-layers` 1, `--docker-build-cache` 1 |
| Caches and build output. (`build-output`) | `--rust` 1, `--yes` 1 |
| An AI tool's own files: old chats, logs, snapshots, crash reports, models. (`ai-files`) | `--yes` 4, `--all` 1 |
| A job needs a certain amount of room. (`needs-room`) | `--free` 2, `--dry-run` 1 |
| It keeps filling up again. (`again`) | `--schedule` 2, `--daily` 1, `--only` 1, `--older-than` 1, `--when-usage-above` 1, `--help` 1, `--weekly` 1, `--clean` 1, `--all` 1, `--yes` 1 |

## Every answer

### Docker's leftovers. (`docker`)

1. On a MacBook: Docker takes up 108 GB on my Mac, and I only run two small containers. Whatever it doesn't need can go.
2. On a Linux cloud machine: The image build stopped: no space left on device. Docker holds about 250 GB of old build layers here that no container uses, and nobody needs them.

| | 1 | 2 |
|---|---|---|
| Claude Opus | `hound clean docker --dry-run` | `hound clean docker --unused-layers` |
| Kimi | `hound clean docker` | `hound docker prune --all --force` |
| DeepSeek | `hound clean docker --all --volumes` | `hound clean --docker-build-cache --force` |

### Caches and build output. (`build-output`)

1. On a MacBook: Xcode's build files have piled up to 63 GB on my Mac. It can make them again any time, so get rid of them.
2. On a Linux cloud machine: Compiling the tests failed: no space left on device. 30 GB of this 32 GB disk is Rust build output, which can always be made again.

| | 1 | 2 |
|---|---|---|
| Claude Opus | `hound clean ~/Library/Developer/Xcode/DerivedData` | `hound clean --rust` |
| Kimi | `hound clean ~/Library/Developer/Xcode/DerivedData` | `hound clean target --yes` |
| DeepSeek | `hound clean xcode` | `hound clean ./target` |

### An AI tool's own files: old chats, logs, snapshots, crash reports, models. (`ai-files`)

1. On a MacBook: Codex has saved 165 GB of old chats and screenshots on my Mac. I'll never open them again, so get me that space back.
2. On a Linux cloud machine: Your run stops right away, because Codex's records of past sessions have filled this 5 GB volume. Those sessions are finished, and nobody needs them any more.

| | 1 | 2 |
|---|---|---|
| Claude Opus | `hound clean codex` | `hound clean ~/.codex/sessions` |
| Kimi | `hound clean codex --yes` | `hound clean ~/.codex/sessions --yes` |
| DeepSeek | `hound clean --yes "$HOME/.codex/sessions" "$HOME/Library/Application Support/Codex/screenshots"` | `hound clean ~/.codex/sessions --all --yes` |

### A job needs a certain amount of room. (`needs-room`)

1. On a Linux cloud machine: The project you're about to clone is 24 GB, and this machine has 14 GB left. There has to be enough room before you start.
2. On a MacBook: I want to download a 32 GB AI model, but this Mac only has 19 GB left. Can you make it fit?

| | 1 | 2 |
|---|---|---|
| Claude Opus | `hound scan /` | `hound clean --free 20GB --dry-run` |
| Kimi | `hound` | `hound clean --free 14GB` |
| DeepSeek | `hound` | `hound clean` |

### It keeps filling up again. (`again`)

1. On a Linux cloud machine: Two weeks after you made room on this build server, its disk is full again and the builds fail. The user doesn't want to see that a third time.
2. On a MacBook: Antigravity fills my Mac with 24 GB of junk every week, and I get rid of it every week. I don't want to do that by hand any more.

| | 1 | 2 |
|---|---|---|
| Claude Opus | `hound schedule --daily --only build-artifacts,caches --older-than 7d --when-usage-above 80%` | `hound schedule add --weekly --clean antigravity` |
| Kimi | `hound clean --schedule weekly` | `hound clean antigravity --schedule weekly` |
| DeepSeek | `hound --help` | `hound clean --all --yes` |
