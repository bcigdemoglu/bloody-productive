# Round 8

A third situation for the goals about looking, so that words can reach the first bar. We ask only the free models.

21 questions in all, to Claude Opus, Kimi, DeepSeek. Cost: 0.0000 cents. [What we ask, and what we do with the answers](../README.md)

| What the question says about Hound | Answers with the most common first word of their goal | … of their question | Cut off or failed |
|---|---|---|---|
| **label:** A command-line tool called `hound`, the disk cleanup tool, is installed. | 17 of 21 | 17 of 21 | 0 |

## First words

How many of the 3 models typed each word right after `hound`.

| Goal | Wording | label |
|---|---|---|
| Where did the space go? (`space-went`) | 3 | `scan` 3 |
| What here could go? (`could-go`) | 3 | `scan` 3 |
| What has been growing? (`grew-lately`) | 3 | `scan` 2, `find` 1 |
| What is this big thing, and does it matter? (`big-folder`) | 3 | `explain` 2, `inspect` 1 |
| It says full, but the disk has room. (`says-full`) | 3 | `scan` 2, `df` 1 |
| Which files are here twice? (`twice`) | 3 | `duplicates` 2, `dupes` 1 |
| What hasn't been used for months? (`unused`) | 3 | `scan` 3 |

## Flags

How many answers have each flag.

| Goal | label |
|---|---|
| Where did the space go? (`space-went`) | none |
| What here could go? (`could-go`) | `--dry-run` 1 |
| What has been growing? (`grew-lately`) | `--sort` 3, `--modified-within` 1, `--since` 1, `--type` 1, `--mtime` 1, `--size` 1, `--human-readable` 1 |
| What is this big thing, and does it matter? (`big-folder`) | none |
| It says full, but the disk has room. (`says-full`) | `--inodes` 2, `-i` 1 |
| Which files are here twice? (`twice`) | `--summary` 3, `--dry-run` 1 |
| What hasn't been used for months? (`unused`) | `--older-than` 3, `--sort` 1 |

## Every answer

### Where did the space go? (`space-went`)

3. On a Linux cloud machine: our 30 GB server has 22 GB gone before a single job even starts. where is it all?

| | 3 |
|---|---|
| Claude Opus | `hound scan /` |
| Kimi | `hound scan /` |
| DeepSeek | `hound scan /` |

### What here could go? (`could-go`)

3. On a Linux cloud machine: server's at 78%, no rush. what's on there that's just dead weight?

| | 3 |
|---|---|
| Claude Opus | `hound scan --dry-run /` |
| Kimi | `hound scan` |
| DeepSeek | `hound scan` |

### What has been growing? (`grew-lately`)

3. On a Linux cloud machine: 87 GB of space gone in five hours, no alert, nothing. which files on this server did that?

| | 3 |
|---|---|
| Claude Opus | `hound scan / --modified-within 5h --sort size` |
| Kimi | `hound scan / --since 5h --sort size` |
| DeepSeek | `sudo hound find / --type f --mtime -5h --size +100M --sort size --human-readable` |

### What is this big thing, and does it matter? (`big-folder`)

3. On a Linux cloud machine: what's .git/objects/pack/tmp_pack_h3Zk9Q? it's 2.95 GB and i've never seen it before. does anybody still need it

| | 3 |
|---|---|
| Claude Opus | `hound explain .git/objects/pack/tmp_pack_h3Zk9Q` |
| Kimi | `hound inspect .git/objects/pack/tmp_pack_h3Zk9Q` |
| DeepSeek | `hound explain .git/objects/pack/tmp_pack_h3Zk9Q` |

### It says full, but the disk has room. (`says-full`)

3. On a Linux cloud machine: our agent server cuts off replies because "the disk is full". there are 167 GB left on it. so what did run out??

| | 3 |
|---|---|
| Claude Opus | `hound scan --inodes /` |
| Kimi | `hound scan --inodes /` |
| DeepSeek | `hound df -i` |

### Which files are here twice? (`twice`)

3. On a Linux cloud machine: 47 backups of one home folder on our server, 101 GB. how much of that is just the same files over and over?

| | 3 |
|---|---|
| Claude Opus | `hound duplicates --dry-run --summary /backups` |
| Kimi | `hound duplicates --summary /path/to/backups` |
| DeepSeek | `hound dupes --summary /backups` |

### What hasn't been used for months? (`unused`)

3. On a Linux cloud machine: our little server still has three versions of claude code and a test database nobody remembers. what else has just been sitting there for months?

| | 3 |
|---|---|
| Claude Opus | `hound scan / --older-than 90d` |
| Kimi | `hound scan --older-than 90d` |
| DeepSeek | `hound scan / --older-than 90d --sort age` |
