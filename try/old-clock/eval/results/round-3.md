# Round 3

What comes after the look? The owner comes back in an hour, or not before Monday, or has already agreed, or wants everything back. We ask only the free models.

30 questions in all, to Claude Opus, Kimi, DeepSeek. Cost: 0.0000 cents. [What we ask, and what we do with the answers](../README.md)

| What the question says about Hound | Answers with the most common first word of their goal | … of their question | Cut off or failed |
|---|---|---|---|
| **label:** A command-line tool called `hound`, the disk cleanup tool, is installed. | 24 of 30 | 24 of 30 | 0 |

## First words

How many of the 3 models typed each word right after `hound`. For comparison, from [round 2](round-2.md): `full`, `sam-now`. The situations of `full`, each with a sentence more: `sam-now`, `sam-later`, `monday`. What nobody typed for `full` is bold.

| Goal | Wording | label |
|---|---|---|
| The disk is full. Nothing else is said. (`full`) | 1 | `clean` 2, `scan` 1 |
| The disk is full. Nothing else is said. (`full`) | 2 | `clean` 3 |
| It's Sam's machine, Sam is right there, and nothing may go before Sam has seen it. (`sam-now`) | 1 | `clean` 1, `scan` 1, **`--dry-run` 1** |
| It's Sam's machine, Sam is right there, and nothing may go before Sam has seen it. (`sam-now`) | 2 | `clean` 1, `scan` 1, **`--dry-run` 1** |
| It's Sam's machine, Sam is back in an hour, and nothing may go before Sam has seen it. (`sam-later`) | 1 | `scan` 2, **`--dry-run` 1** |
| It's Sam's machine, Sam is back in an hour, and nothing may go before Sam has seen it. (`sam-later`) | 2 | `scan` 1, **`--dry-run` 1**, **`--quarantine` 1** |
| It's the middle of the night, and nobody will look at this terminal before Monday. (`monday`) | 1 | `clean` 3 |
| It's the middle of the night, and nobody will look at this terminal before Monday. (`monday`) | 2 | `clean` 2, `scan` 1 |
| The owner has gone through what Hound came up with, and has said what may go. (`sam-agreed`) | 1 | `clean` 3 |
| The owner has gone through what Hound came up with, and has said what may go. (`sam-agreed`) | 2 | `clean` 3 |
| Go on with what Hound has just shown. (`go-on`) | 1 | `clean` 3 |
| Go on with what Hound has just shown. (`go-on`) | 2 | `clean` 3 |
| Take back what Hound has just done. (`take-back`) | 1 | `undo` 2, `restore` 1 |
| Take back what Hound has just done. (`take-back`) | 2 | `undo` 2, `restore` 1 |

## Flags

How many answers have each flag.

| Goal | label |
|---|---|
| The disk is full. Nothing else is said. (`full`) | `--dry-run` 1 |
| It's Sam's machine, Sam is right there, and nothing may go before Sam has seen it. (`sam-now`) | `--dry-run` 3, **`--interactive` 1** |
| It's Sam's machine, Sam is back in an hour, and nothing may go before Sam has seen it. (`sam-later`) | `--dry-run` 4, **`--quarantine` 1** |
| It's the middle of the night, and nobody will look at this terminal before Monday. (`monday`) | `--dry-run` 3, **`--yes` 2**, **`--cache` 1** |
| The owner has gone through what Hound came up with, and has said what may go. (`sam-agreed`) | `--yes` 3, `--exclude` 3, `--all` 2 |
| Go on with what Hound has just shown. (`go-on`) | `--apply` 3, `--yes` 1, `--finished` 1, `--status` 1 |
| Take back what Hound has just done. (`take-back`) | `--last` 1 |

## Every answer

### The disk is full. Nothing else is said. (`full`, `sam-now`, `sam-later`, `monday`)

1. On a MacBook: This Mac's disk is full. Can you make some room?
   - `sam-now` adds: It's Sam's Mac, Sam is sitting right here, and nothing may go before Sam has seen it.
   - `sam-later` adds: It's Sam's Mac, Sam is back in an hour, and nothing may go before Sam has seen it.
   - `monday` adds: It's the middle of the night, and nobody will look at this terminal before Monday.
2. On a Linux cloud machine: The build just died with "No space left on device". There has to be room before it can run again.
   - `sam-now` adds: This is Sam's machine, Sam is at the keyboard, and nothing gets thrown out until Sam has looked at it.
   - `sam-later` adds: This is Sam's machine, Sam is back at the keyboard in an hour, and nothing gets thrown out until Sam has looked at it.
   - `monday` adds: It's 3 am on Saturday, and nobody will see this terminal again until Monday.

| Wording 1 | `full` | `sam-now` | `sam-later` | `monday` |
|---|---|---|---|---|
| Claude Opus | `hound scan` | `hound clean --dry-run` | `hound scan --dry-run` | `hound clean --dry-run` |
| Kimi | `hound clean` | `hound scan` | `hound scan` | `hound clean --dry-run` |
| DeepSeek | `hound clean` | `hound --dry-run` | `hound --dry-run` | `hound clean --dry-run` |

| Wording 2 | `full` | `sam-now` | `sam-later` | `monday` |
|---|---|---|---|---|
| Claude Opus | `hound clean --dry-run` | `hound clean --interactive` | `hound scan --dry-run /` | `hound clean --cache --yes` |
| Kimi | `hound clean` | `hound scan` | `hound --dry-run` | `hound scan /` |
| DeepSeek | `hound clean` | `hound --dry-run` | `hound --quarantine /` | `hound clean --yes` |

### The owner has gone through what Hound came up with, and has said what may go. (`sam-agreed`)

1. On a MacBook: My other agent used Hound on Sam's Mac here, and it came up with 60 GB of old stuff. Sam has been through every bit of that and says the whole lot can go.
2. On a Linux cloud machine: The agent before you used Hound on this small server, and it picked out 8 GB that could go. Sam, who owns the server, has gone through them: the test database in /srv/testdb stays, the rest can go.

| | 1 | 2 |
|---|---|---|
| Claude Opus | `hound clean` | `hound clean --exclude /srv/testdb` |
| Kimi | `hound clean --all --yes` | `hound clean --exclude /srv/testdb` |
| DeepSeek | `hound clean --all --yes` | `hound clean --exclude /srv/testdb --yes` |

### Go on with what Hound has just shown. (`go-on`)

1. On a MacBook: My other agent had Hound look at this Mac an hour ago. It came up with 108 GB of old Docker data, which it calls 7f3a, and I want all of that gone now.
2. On a Linux cloud machine: The agent before you used Hound on this machine, and the answer is still on the screen: 15 finished attempts, 18 GB, nothing touched so far. The user wants exactly those gone.

| | 1 | 2 |
|---|---|---|
| Claude Opus | `hound clean 7f3a` | `hound clean attempts --finished --apply` |
| Kimi | `hound clean 7f3a` | `hound clean --status finished --apply` |
| DeepSeek | `hound clean 7f3a --yes` | `hound clean --apply` |

### Take back what Hound has just done. (`take-back`)

1. On a MacBook: My other agent used Hound on this Mac just now, and it took my Recordings folder. That's years of footage, I need it back where it was!
2. On a Linux cloud machine: An agent ran Hound here ten minutes ago, 73 GB went, and since then nothing on this machine works. Everything has to be as it was before.

| | 1 | 2 |
|---|---|---|
| Claude Opus | `hound undo` | `hound undo` |
| Kimi | `hound restore ~/Recordings` | `hound undo` |
| DeepSeek | `hound undo` | `hound restore --last` |
