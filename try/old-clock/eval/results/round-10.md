# Round 10

A third situation for the goals about files and undo. We ask only the free models.

21 questions in all, to Claude Opus, Kimi, DeepSeek. Cost: 0.0000 cents. [What we ask, and what we do with the answers](../README.md)

| What the question says about Hound | Answers with the most common first word of their goal | … of their question | Cut off or failed |
|---|---|---|---|
| **label:** A command-line tool called `hound`, the disk cleanup tool, is installed. | 15 of 21 | 15 of 21 | 0 |

## First words

How many of the 3 models typed each word right after `hound`.

| Goal | Wording | label |
|---|---|---|
| Something should go, but may be wanted back. (`maybe-later`) | 3 | `--trash` 1, `trash` 1, `clean` 1 |
| A messy folder. (`messy`) | 3 | `organize` 3 |
| Something must never be touched. (`never-touch`) | 3 | `exclude` 2, `config` 1 |
| Another disk has the room. (`other-disk`) | 3 | `clean` 2, `move` 1 |
| Go on with what Hound has just shown. (`go-on`) | 3 | `delete` 2, `clean` 1 |
| Take back what Hound has just done. (`take-back`) | 3 | `restore` 2, `undo` 1 |
| What did Hound do last week? (`last-week`) | 3 | `history` 3 |

## Flags

How many answers have each flag.

| Goal | label |
|---|---|
| Something should go, but may be wanted back. (`maybe-later`) | `--trash` 2 |
| A messy folder. (`messy`) | `--group-by` 2, `--dry-run` 1, `--by` 1 |
| Something must never be touched. (`never-touch`) | `--global` 2, `--system` 1, `--add` 1 |
| Another disk has the room. (`other-disk`) | `--older-than` 2, `--move-to` 2, `--type` 1, `--name` 1, `--dest` 1, `--pattern` 1 |
| Go on with what Hound has just shown. (`go-on`) | none |
| Take back what Hound has just done. (`take-back`) | `--list` 1, `--dirty` 1, `--since` 1 |
| What did Hound do last week? (`last-week`) | `--last` 1 |

## Every answer

### Something should go, but may be wanted back. (`maybe-later`)

3. On a MacBook: You're out of room, and this game project has 25 GB of old footage in Recordings. The user thinks it can go but isn't sure, and they'd want it back if they're wrong.

| | 3 |
|---|---|
| Claude Opus | `hound --trash ./Recordings` |
| Kimi | `hound trash Recordings` |
| DeepSeek | `hound clean Recordings --trash` |

### A messy folder. (`messy`)

3. On a Linux cloud machine: payroll, invoices and menus for six cafes, all thrown into ~/office. can you get that into some kind of shape, a folder per cafe maybe

| | 3 |
|---|---|
| Claude Opus | `hound organize ~/office --group-by cafe --dry-run` |
| Kimi | `hound organize ~/office --by cafe` |
| DeepSeek | `hound organize ~/office --group-by cafe` |

### Something must never be touched. (`never-touch`)

3. On a Linux cloud machine: /srv/payroll is sacred. hound has to stay out of there from now on, whoever starts it

| | 3 |
|---|---|
| Claude Opus | `sudo hound config --system --add exclude /srv/payroll` |
| Kimi | `hound exclude --global /srv/payroll` |
| DeepSeek | `hound exclude --global /srv/payroll` |

### Another disk has the room. (`other-disk`)

3. On a Linux cloud machine: /tmp is tiny on this box and always full, /workspace has tons of space. can the old test folders go there instead?

| | 3 |
|---|---|
| Claude Opus | `hound move /tmp --type d --name '*test*' --older-than 7d --dest /workspace/old-tests` |
| Kimi | `hound clean --move-to /workspace/hound-archive` |
| DeepSeek | `hound clean /tmp --older-than 7d --pattern '*test*' --move-to /workspace` |

### Go on with what Hound has just shown. (`go-on`)

3. On a Linux cloud machine: another session had hound on this box 10 minutes ago. it says nobody needs these 73 GB and put b41e next to that. looks right to me, get rid of it

| | 3 |
|---|---|
| Claude Opus | `hound clean b41e` |
| Kimi | `hound delete b41e` |
| DeepSeek | `hound delete b41e` |

### Take back what Hound has just done. (`take-back`)

3. On a Linux cloud machine: somebody had hound on this box an hour ago and it took six worktrees. two of them had work in there that's nowhere else, i need them back

| | 3 |
|---|---|
| Claude Opus | `hound restore --list` |
| Kimi | `hound undo` |
| DeepSeek | `hound restore --dirty --since 1h` |

### What did Hound do last week? (`last-week`)

3. On a Linux cloud machine: the team went over the build server with hound last week and got 254 GB back. what was that, exactly?

| | 3 |
|---|---|
| Claude Opus | `hound history` |
| Kimi | `hound history --last 1` |
| DeepSeek | `hound history` |
