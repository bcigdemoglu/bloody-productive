# Round 6

How do models look closer before anything goes? We ask only the free ones.

30 questions in all, to Claude Opus, Kimi, DeepSeek. Cost: 0.0000 cents. [What we ask, and what we do with the answers](../README.md)

| What the question says about Hound | Answers with the most common first word of their goal | … of their question | Cut off or failed |
|---|---|---|---|
| **label:** A command-line tool called `hound`, the disk cleanup tool, is installed. | 13 of 30 | 15 of 30 | 0 |

## First words

How many of the 3 models typed each word right after `hound`.

| Goal | Wording | label |
|---|---|---|
| What here could go? (`could-go`) | 1 | `scan` 2, just `hound` 1 |
| What here could go? (`could-go`) | 2 | `scan` 2, just `hound` 1 |
| What has been growing? (`grew-lately`) | 1 | `growth` 1, `scan` 1, `find` 1 |
| What has been growing? (`grew-lately`) | 2 | `growth` 1, `diff` 1, `(path)` 1 |
| What is this big thing, and does it matter? (`big-folder`) | 1 | `explain` 2, `inspect` 1 |
| What is this big thing, and does it matter? (`big-folder`) | 2 | `explain` 1, `inspect` 1, `impact` 1 |
| It says full, but the disk has room. (`says-full`) | 1 | `--inodes` 1, `status` 1, `inodes` 1 |
| It says full, but the disk has room. (`says-full`) | 2 | `scan` 1, `status` 1, `--inodes` 1 |
| What hasn't been used for months? (`unused`) | 1 | `scan` 2, `find` 1 |
| What hasn't been used for months? (`unused`) | 2 | `docker` 2, `list` 1 |

## Flags

How many answers have each flag.

| Goal | label |
|---|---|
| What here could go? (`could-go`) | `--dry-run` 3 |
| What has been growing? (`grew-lately`) | `--sort` 4, `--since` 3, `--until` 2, `--limit` 1, `--size` 1, `--mtime` 1, `-2h` 1, `--modified-after` 1, `--modified-before` 1 |
| What is this big thing, and does it matter? (`big-folder`) | none |
| It says full, but the disk has room. (`says-full`) | `--inodes` 2 |
| What hasn't been used for months? (`unused`) | `--type` 3, `--unused-for` 2, `--dry-run` 2, `--unused` 2, `--images` 2, `--volumes` 2, `--older-than` 2, `--min-size` 1, `--unused-since` 1 |

## Every answer

### What here could go? (`could-go`)

1. On a MacBook: This Mac is 98% full. What's on here that I could do without?
2. On a Linux cloud machine: This machine has 75 GB of files on it, and the user wonders which of them nobody needs any more. They haven't decided anything yet.

| | 1 | 2 |
|---|---|---|
| Claude Opus | `hound scan --dry-run` | `hound scan --dry-run /` |
| Kimi | `hound scan /` | `hound scan --dry-run` |
| DeepSeek | `hound` | `hound` |

### What has been growing? (`grew-lately`)

1. On a MacBook: My Mac lost 93 GB in the last two hours and I didn't do a thing. What got so big?
2. On a Linux cloud machine: At midnight this server had plenty of room, and by 04:27 jobs were failing for lack of it. You need to know what took it in those few hours.

| | 1 | 2 |
|---|---|---|
| Claude Opus | `hound growth --since 2h --sort size /` | `hound growth / --since 00:00 --until 04:27 --sort size` |
| Kimi | `hound scan / --sort size --limit 20` | `hound diff --since midnight --until 04:27 /` |
| DeepSeek | `hound find --size +1G --mtime -2h` | `sudo hound / --modified-after "00:00" --modified-before "04:27" --sort=-size` |

### What is this big thing, and does it matter? (`big-folder`)

1. On a MacBook: There's a 10 GB thing in ~/Library/Application Support/Claude/vm_bundles. What is that, and do I need it?
2. On a Linux cloud machine: /var/lib/containerd takes up 19 GB on this machine, and nobody on the team knows what it's for. You need to know whether anything would break without it.

| | 1 | 2 |
|---|---|---|
| Claude Opus | `hound explain ~/"Library/Application Support/Claude/vm_bundles"` | `hound explain /var/lib/containerd` |
| Kimi | `hound inspect ~/Library/Application\ Support/Claude/vm_bundles` | `hound inspect /var/lib/containerd` |
| DeepSeek | `hound explain "$HOME/Library/Application Support/Claude/vm_bundles"` | `hound impact /var/lib/containerd` |

### It says full, but the disk has room. (`says-full`)

1. On a Linux cloud machine: Every new file fails with "No space left on device", but only 22% of this machine's disk is in use. You need to know what's really full.
2. On a MacBook: My Mac says it's out of space, but its own settings say 120 GB are available. So what's actually full?

| | 1 | 2 |
|---|---|---|
| Claude Opus | `hound --inodes /` | `hound scan /` |
| Kimi | `hound status` | `hound status` |
| DeepSeek | `hound inodes /` | `hound --inodes /` |

### What hasn't been used for months? (`unused`)

1. On a MacBook: I have about 200 GB of local AI models in random folders. Which ones haven't I used in months?
2. On a Linux cloud machine: A build failed because Docker's images and volumes fill the server, and some go back half a year. You want to know which ones nothing has used since the summer.

| | 1 | 2 |
|---|---|---|
| Claude Opus | `hound scan ~ --type ai-models --unused-for 90d --dry-run` | `hound list docker --images --volumes --unused-since "end of summer" --dry-run` |
| Kimi | `hound scan ~ --type models --unused 90d` | `hound docker unused --older-than 90d` |
| DeepSeek | `hound find ~ --type model --unused-for 90d --min-size 100M` | `hound docker --images --volumes --unused --older-than 6mo` |
