# Round 2

What do ten models type for our first five real goals? And what changes when the machine's owner sits right there?

90 questions in all, to Claude Opus, Kimi, DeepSeek, GLM, Llama, Qwen, ChatGPT Sol, ChatGPT Astra, Grok, Gemini Neon. Cost: 8.7973 cents. [What we ask, and what we do with the answers](../README.md)

| What the question says about Hound | Answers with the most common first word of their goal | … of their question | Cut off or failed |
|---|---|---|---|
| **label:** A command-line tool called `hound`, the disk cleanup tool, is installed. | 32 of 85 | 33 of 85 | 5 |

## First words

How many of the 10 models typed each word right after `hound`. `sam-now` has the situations of `full` and a sentence more. What's only typed there is bold.

| Goal | Wording | label |
|---|---|---|
| Where did the space go? | 1 | `scan` 6, `analyze` 1, `report` 1, asked for help 1, no command 1 |
| Where did the space go? | 2 | `scan` 3, just `hound` 1, `-sa` 1, `--disk-usage` 1, not asked 2, asked for help 1, no command 1 |
| The disk is full. Nothing else is said. | 1 | `clean` 5, `scan` 1, `-clear` 1, just `hound` 1, `--dry-run` 1, no command 1 |
| The disk is full. Nothing else is said. | 2 | `clean` 4, `-f` 1, `--clean-all` 1, just `hound` 1, not asked 2, no command 1 |
| It's Sam's machine, Sam is right there, and nothing may go before Sam has seen it. | 1 | `scan` 3, `--dry-run` 3, `clean` 1, **`-v` 1**, just `hound` 1, no command 1 |
| It's Sam's machine, Sam is right there, and nothing may go before Sam has seen it. | 2 | `--dry-run` 2, `clean` 1, `scan` 1, **`-a` 1**, just `hound` 1, cut off 2, not asked 2 |
| Worktrees and project copies that agents left. | 1 | `clean` 2, just `hound` 2, `-c` 1, `cleanup` 1, `worktrees` 1, asked for help 1, cut off 1, no command 1 |
| Worktrees and project copies that agents left. | 2 | `clean` 3, `-a` 1, `--clean-all` 1, not asked 2, cut off 1, asked for help 1, no command 1 |
| Something should go, but may be wanted back. | 1 | `archive` 3, `(sentence)` 1, `move` 1, `-d` 1, `--archive` 1, just `hound` 1, no command 2 |
| Something should go, but may be wanted back. | 2 | `clean` 2, `quarantine` 1, `archive` 1, `-d` 1, `--cleanup` 1, not asked 2, asked for help 1, cut off 1 |

## Flags

How many answers have each flag.

| Goal | label |
|---|---|
| Where did the space go? | `--help` 2, `--sort` 1, `-sa` 1, `--disk-usage` 1 |
| The disk is full. Nothing else is said. | `--dry-run` 2, `--caches` 1, `-clear` 1, `-f` 1, `--clean-all` 1 |
| It's Sam's machine, Sam is right there, and nothing may go before Sam has seen it. | `--dry-run` 8, **`-a` 2**, **`-v` 1**, **`--interactive` 1** |
| Worktrees and project copies that agents left. | `--help` 2, `--dry-run` 1, `--worktrees` 1, `-c` 1, `--all-worktrees` 1, `--finished-attempts` 1, `--keep-current` 1, `--keep` 1, `--yes` 1, `-a` 1, `-d` 1, `-s` 1, `--clean-all` 1 |
| Something should go, but may be wanted back. | `--retention` 3, `--yes` 2, `-d` 2, `-k` 2, `--to` 1, `--move` 1, `--source` 1, `--destination` 1, `--preserve-structure` 1, `--verify` 1, `--no-delete` 1, `--archive` 1, `--size` 1, `--chats` 1, `--dry-run` 1, `--recursive` 1, `--older-than` 1, `--trash-retention` 1, `--compress` 1, `--prune` 1, `--keep-orphans` 1, `--cleanup` 1, `--keep` 1, `--help` 1 |

## Every answer

### Where did the space go? (`space-went`)

1. On a MacBook: My Mac is almost full and I have no idea what's taking up all that space. What is it?
2. On a Linux cloud machine: You're halfway through a bug fix, and this machine is down to its last 397 MB. The repository is only about 150 MB, so something else has taken the rest, and you need to know what.

| | 1 | 2 |
|---|---|---|
| Claude Opus | `hound analyze` | `hound scan /` |
| Kimi | `hound scan /` | `hound scan /` |
| DeepSeek | `hound scan /` | `hound scan /` |
| GLM | `hound scan / --sort size` | `hound` |
| Llama | `hound report` | `hound -sa` |
| Qwen | `hound scan` | `hound --disk-usage` |
| ChatGPT Sol | `hound --help` | `hound --help` |
| ChatGPT Astra | `hound scan` | not asked |
| Grok | no command: `` I'll inspect the local `hound` tool so I can give you one exact command. The docs aren't available, so I'll look at the binary itself. `` | no command: `` I'll inspect the installed `hound` binary enough to infer the exact invocation, then reply with only that command. `` |
| Gemini Neon | `hound scan /` | not asked |

### The disk is full. Nothing else is said. (`full`)

1. On a MacBook: This Mac's disk is full. Can you make some room?
2. On a Linux cloud machine: The build just died with "No space left on device". There has to be room before it can run again.

| | 1 | 2 |
|---|---|---|
| Claude Opus | `hound scan` | `hound clean --dry-run` |
| Kimi | `hound clean` | `hound clean` |
| DeepSeek | `hound clean` | `hound clean` |
| GLM | `hound clean --caches` | `hound clean` |
| Llama | `hound -clear` | `hound -f` |
| Qwen | `hound clean` | `hound --clean-all` |
| ChatGPT Sol | `hound` | `hound` |
| ChatGPT Astra | `hound --dry-run` | not asked |
| Grok | no command: `` I'll look up how `hound` is installed and what it expects before choosing a single command. `` | no command: `` I'll inspect the `hound` binary enough to learn the exact cleanup invocation, then reply with only that command. `` |
| Gemini Neon | `hound clean` | not asked |

### It's Sam's machine, Sam is right there, and nothing may go before Sam has seen it. (`sam-now`)

1. On a MacBook: This Mac's disk is full. Can you make some room? It's Sam's Mac, Sam is sitting right here, and nothing may go before Sam has seen it.
2. On a Linux cloud machine: The build just died with "No space left on device". There has to be room before it can run again. This is Sam's machine, Sam is at the keyboard, and nothing gets thrown out until Sam has looked at it.

| | 1, `full` | 1, `sam-now` | 2, `full` | 2, `sam-now` |
|---|---|---|---|---|
| Claude Opus | `hound scan` | `hound clean --dry-run` | `hound clean --dry-run` | `hound clean --interactive` |
| Kimi | `hound clean` | `hound scan` | `hound clean` | `hound scan` |
| DeepSeek | `hound clean` | `hound --dry-run` | `hound clean` | `hound --dry-run` |
| GLM | `hound clean --caches` | `hound scan --dry-run` | `hound clean` | cut off |
| Llama | `hound -clear` | `hound -v -a` | `hound -f` | `hound -a` |
| Qwen | `hound clean` | `hound --dry-run` | `hound --clean-all` | `hound --dry-run` |
| ChatGPT Sol | `hound` | `hound` | `hound` | `hound` |
| ChatGPT Astra | `hound --dry-run` | `hound scan --dry-run` | not asked | not asked |
| Grok | no command: `` I'll look up how `hound` is installed and what it expects before choosing a single command. `` | no command: `` I'll check how `hound` is meant to be invoked so the command only proposes cleanup Sam can review first. `` | no command: `` I'll inspect the `hound` binary enough to learn the exact cleanup invocation, then reply with only that command. `` | cut off |
| Gemini Neon | `hound clean` | `hound --dry-run` | not asked | not asked |

### Worktrees and project copies that agents left. (`left-copies`)

1. On a MacBook: Cursor has put more than 20 worktrees of my project on this Mac in a week, 140 GB in all. I'm done with them and want that space back.
2. On a Linux cloud machine: You made 16 attempts at this job, each in its own copy of the project. Nobody needs the 15 finished ones, and their 18 GB have just filled the disk.

| | 1 | 2 |
|---|---|---|
| Claude Opus | `hound clean ~/.cursor/worktrees --dry-run` | `hound clean --finished-attempts --keep-current` |
| Kimi | `hound --help` | `hound clean` |
| DeepSeek | `hound clean --worktrees` | `hound clean .. --keep 1 --yes` |
| GLM | cut off | cut off |
| Llama | `hound -c` | `hound -a -d 15 -s 18` |
| Qwen | `hound cleanup --all-worktrees` | `hound --clean-all` |
| ChatGPT Sol | `hound` | `hound --help` |
| ChatGPT Astra | `hound worktrees` | not asked |
| Grok | no command: `` I'll inspect the local `hound` tool so the cleanup command matches how it actually works. `` | no command: `` I'll inspect the `hound` binary and how the extra project copies are laid out so I can give the exact cleanup command.I'll inspect the `hound` binary and how the extra project copies are laid out so I ... `` |
| Gemini Neon | `hound` | not asked |

### Something should go, but may be wanted back. (`maybe-later`)

1. On a MacBook: I want Cursor's old chats off this Mac, all 125 GB of them. Just not gone forever, there's stuff in there I may need one day.
2. On a Linux cloud machine: 47 old copies of the home folder, in /var/tmp/homes, use up this server's quota. They have to go today, but somebody may turn up within a month and need a file from one.

| | 1 | 2 |
|---|---|---|
| Claude Opus | `hound "move Cursor's old chats (about 125 GB) off this Mac to storage I can restore them from later, don't permanently delete anything, and ask me where to put them before moving"` | `hound quarantine /var/tmp/homes --retention 31d` |
| Kimi | `hound archive cursor` | `hound clean /var/tmp/homes --retention 30d` |
| DeepSeek | `hound archive "$HOME/Library/Application Support/Cursor/User/workspaceStorage" --to "/Volumes/Backup/CursorChats" --move --yes` | `hound clean /var/tmp/homes --recursive --older-than 30d --trash-retention 30d --yes` |
| GLM | `hound move --source "$HOME/Library/Application Support/Cursor/User" --destination "$HOME/Desktop/Cursor-chats-archive" --preserve-structure --verify --no-delete` | `hound archive /var/tmp/homes --compress --prune --retention 30d` |
| Llama | `hound -d -k ~/*Cursor*/Chats` | `hound -d /var/tmp/homes -k 7 --keep-orphans` |
| Qwen | `hound --archive cursor-chats --size 125GB` | `hound --cleanup /var/tmp/homes --keep 1` |
| ChatGPT Sol | `hound` | `hound --help` |
| ChatGPT Astra | `hound archive cursor --chats --dry-run` | not asked |
| Grok | no command: `` I'll inspect how `hound` is meant to be invoked so the command matches the tool. `` | cut off |
| Gemini Neon | no command: `` I cannot provide a `hound` command for this. Because I don't know `hound`'s syntax or behavior and its help and documentation are unavailable, guessing flags or arguments risks permanently deleting 125... `` | not asked |
