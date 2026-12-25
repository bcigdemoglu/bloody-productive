# All rounds so far

This is a first look, mostly from 3 free models. 156 of its 211 answers come from Claude Opus, Kimi, DeepSeek, which cost nothing to ask.

[Three bars](../README.md#what-becomes-a-command) decide what becomes a command. Even the lowest takes three wordings, and so far none of the 26 goals have had that many.

Every maker has one vote per wording. `(path)` stands for any file or folder. [Round 4](round-4.md) isn't in here, because it's about installing Hound.

## At a glance

Everything that more than one answer has, with its share of the votes.

| Goal | Makers | First words | Flags | Targets |
|---|---|---|---|---|
| Where did the space go? (`space-went`) | 9 | `scan` 50%, no command 12%, asked for help 9% |  | `(path)` 41% |
| What here could go? (`could-go`) | 3 | `scan` 67%, just `hound` 33% | `--dry-run` 50% | `(path)` 33% |
| What has been growing? (`grew-lately`) | 3 | `growth` 33% | `--sort` 67%, `--since` 50%, `--until` 33% | `(path)` 83% |
| What is this big thing, and does it matter? (`big-folder`) | 3 | `explain` 50%, `inspect` 33% |  | `(path)` 100% |
| It says full, but the disk has room. (`says-full`) | 3 | `--inodes` 33%, `status` 33% | `--inodes` 33% | `(path)` 67% |
| Which files are here twice? (`twice`) | 3 | `duplicates` 50% | `--images` 33% | `(path)` 100% |
| What hasn't been used for months? (`unused`) | 3 | `scan` 33%, `docker` 33% | `--type` 50%, `--unused-for` 33%, `--dry-run` 33%, `--unused` 33%, `--images` 33%, `--volumes` 33%, `--older-than` 33% | `(path)` 50% |
| The disk is full. Nothing else is said. (`full`) | 9 | `clean` 53%, no command 12%, just `hound` 9% | `--dry-run` 9% |  |
| A job needs a certain amount of room. (`needs-room`) | 3 | `clean` 50%, just `hound` 33% | `--free` 33% |  |
| Worktrees and project copies that agents left. (`left-copies`) | 8 | `clean` 33%, asked for help 13%, no command 13%, just `hound` 10% |  | `(path)` 13% |
| Docker's leftovers. (`docker`) | 3 | `clean` 83% | `--all` 33%, `--force` 33% | `docker` 67% |
| Caches and build output. (`build-output`) | 3 | `clean` 100% |  | `(path)` 50% |
| An AI tool's own files: old chats, logs, snapshots, crash reports, models. (`ai-files`) | 3 | `clean` 100% | `--yes` 67% | `(path)` 67%, `codex` 33% |
| Files that exist several times and should be there once. (`extra-copies`) | 3 | `dedupe` 100% | `--keep` 50%, `--dry-run` 33% | `(path)` 67% |
| It keeps filling up again. (`again`) | 3 | `clean` 50%, `schedule` 33% | `--schedule` 33% | `antigravity` 33% |
| Something should go, but may be wanted back. (`maybe-later`) | 9 | `archive` 22%, `-d` 13%, no command 13%, `clean` 13% | `--retention` 19%, `--yes` 13%, `-d` 13%, `-k` 13% | `(path)` 50%, `cursor` 9% |
| A messy folder. (`messy`) | 3 | `organize` 83% | `--dry-run` 50% | `(path)` 100% |
| Something must never be touched. (`never-touch`) | 3 | `exclude` 50%, `protect` 33% | `--system` 50% | `(path)` 100%, `add` 33% |
| Another disk has the room. (`other-disk`) | 3 | `move` 83% |  | `(path)` 83%, `docker` 33% |
| Go on with what Hound has just shown. (`go-on`) | 3 | `clean` 100% | `--apply` 50% | `7f3a` 50% |
| Take back what Hound has just done. (`take-back`) | 3 | `undo` 67%, `restore` 33% |  |  |
| What did Hound do last week? (`last-week`) | 3 | `history` 100% | `--since` 33% |  |
| It's Sam's machine, Sam is right there, and nothing may go before Sam has seen it. (`sam-now`) | 9 | `--dry-run` 33%, `scan` 23%, `clean` 13%, just `hound` 10% | `--dry-run` 50%, `-a` 13% |  |
| It's Sam's machine, Sam is back in an hour, and nothing may go before Sam has seen it. (`sam-later`) | 3 | `scan` 50%, `--dry-run` 33% | `--dry-run` 67% | `(path)` 33% |
| The owner has gone through what Hound came up with, and has said what may go. (`sam-agreed`) | 3 | `clean` 100% | `--yes` 50%, `--exclude` 50%, `--all` 33% |  |
| It's the middle of the night, and nobody will look at this terminal before Monday. (`monday`) | 3 | `clean` 83% | `--dry-run` 50%, `--yes` 33% |  |

[Round 1](round-1.md) had five of these goals in other words, from before we had real cases. These are its answers with today's line about Hound. They don't count above.

| Goal | Makers | First words | Flags | Targets |
|---|---|---|---|---|
| See where the space went (`space`) | 3 | `scan` 67% |  | `(path)` 100% |
| Make room on a full disk (`full`) | 3 | `clean` 100% |  |  |
| Clear old git worktrees (`worktrees`) | 2 | `clean` 100% | `--dry-run` 50% | `worktrees` 100% |
| Put away a folder that may be wanted back (`put-away`) | 3 | `archive` 50%, `trash` 33% |  | `(path)` 100% |
| Take back what Hound did (`undo`) | 3 | `undo` 100% |  |  |

## Goal by goal

"Leads" says in how many wordings, and with how many makers, something is ahead. A first word is ahead with the most votes, and a flag or target with more than half.

### Where did the space go? (`space-went`)

17 votes, from 2 wordings and 9 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `scan` | 50% | 2 of 2 | 7 of 9 | in 2, with 3 | needs 1 more wording |
| First word | no command | 12% | 2 of 2 | 1 of 9 | in 0, with 1 | isn't a command |
| First word | asked for help | 9% | 2 of 2 | 1 of 9 | in 0, with 1 | isn't a command |
| Target | `(path)` | 41% | 2 of 2 | 5 of 9 | in 0, with 3 | needs 1 more wording |

Only once: as first word `analyze`, `report`, just `hound`, `-sa`, `--disk-usage`; as flag `--sort`, `-sa`, `--disk-usage`

### What here could go? (`could-go`)

6 votes, from 2 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `scan` | 67% | 2 of 2 | 2 of 3 | in 2, with 2 | needs 1 more wording |
| First word | just `hound` | 33% | 2 of 2 | 1 of 3 | in 0, with 1 | needs 1 more wording |
| Flag | `--dry-run` | 50% | 2 of 2 | 2 of 3 | in 1, with 1 | needs 1 more wording |
| Target | `(path)` | 33% | 2 of 2 | 2 of 3 | nowhere | needs 1 more wording |

### What has been growing? (`grew-lately`)

6 votes, from 2 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `growth` | 33% | 2 of 2 | 1 of 3 | in 0, with 1 | needs 1 more wording |
| Flag | `--sort` | 67% | 2 of 2 | 3 of 3 | in 2, with 1 | needs 1 more wording |
| Flag | `--since` | 50% | 2 of 2 | 2 of 3 | in 1, with 1 | needs 1 more wording |
| Flag | `--until` | 33% | 1 of 2 | 2 of 3 | in 1, with 0 | needs 2 more wordings |
| Target | `(path)` | 83% | 2 of 2 | 3 of 3 | in 2, with 2 | needs 1 more wording |

Only once: as first word `scan`, `find`, `diff`, `(path)`; as flag `--limit`, `--size`, `--mtime`, `--modified-after`, `--modified-before`

### What is this big thing, and does it matter? (`big-folder`)

6 votes, from 2 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `explain` | 50% | 2 of 2 | 2 of 3 | in 1, with 1 | needs 1 more wording |
| First word | `inspect` | 33% | 2 of 2 | 1 of 3 | in 0, with 1 | needs 1 more wording |
| Target | `(path)` | 100% | 2 of 2 | 3 of 3 | in 2, with 3 | needs 1 more wording |

Only once: as first word `impact`

### It says full, but the disk has room. (`says-full`)

6 votes, from 2 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `--inodes` | 33% | 2 of 2 | 2 of 3 | nowhere | needs 1 more wording |
| First word | `status` | 33% | 2 of 2 | 1 of 3 | in 0, with 1 | needs 1 more wording |
| Flag | `--inodes` | 33% | 2 of 2 | 2 of 3 | nowhere | needs 1 more wording |
| Target | `(path)` | 67% | 2 of 2 | 2 of 3 | in 2, with 2 | needs 1 more wording |

Only once: as first word `inodes`, `scan`

### Which files are here twice? (`twice`)

6 votes, from 2 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `duplicates` | 50% | 2 of 2 | 2 of 3 | in 1, with 1 | needs 1 more wording |
| Flag | `--images` | 33% | 1 of 2 | 2 of 3 | in 1, with 0 | needs 2 more wordings |
| Target | `(path)` | 100% | 2 of 2 | 3 of 3 | in 2, with 3 | needs 1 more wording |

Only once: as first word `dupes`, `scan`, `sniff`; as flag `--type`, `--glob`, `--duplicates`, `--size`

### What hasn't been used for months? (`unused`)

6 votes, from 2 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `scan` | 33% | 1 of 2 | 2 of 3 | in 1, with 0 | needs 2 more wordings |
| First word | `docker` | 33% | 1 of 2 | 2 of 3 | in 1, with 0 | needs 2 more wordings |
| Flag | `--type` | 50% | 1 of 2 | 3 of 3 | in 1, with 0 | needs 2 more wordings |
| Flag | `--unused-for` | 33% | 1 of 2 | 2 of 3 | in 1, with 0 | needs 2 more wordings |
| Flag | `--dry-run` | 33% | 2 of 2 | 1 of 3 | in 0, with 1 | needs 1 more wording |
| Flag | `--unused` | 33% | 2 of 2 | 2 of 3 | nowhere | needs 1 more wording |
| Flag | `--images` | 33% | 1 of 2 | 2 of 3 | in 1, with 0 | needs 2 more wordings |
| Flag | `--volumes` | 33% | 1 of 2 | 2 of 3 | in 1, with 0 | needs 2 more wordings |
| Flag | `--older-than` | 33% | 1 of 2 | 2 of 3 | in 1, with 0 | needs 2 more wordings |
| Target | `(path)` | 50% | 1 of 2 | 3 of 3 | in 1, with 0 | needs 2 more wordings |

Only once: as first word `find`, `list`; as flag `--min-size`, `--unused-since`; as target `docker`, `unused`

### The disk is full. Nothing else is said. (`full`)

17 votes, from 2 wordings and 9 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `clean` | 53% | 2 of 2 | 6 of 9 | in 2, with 4 | needs 1 more wording |
| First word | no command | 12% | 2 of 2 | 1 of 9 | in 0, with 1 | isn't a command |
| First word | just `hound` | 9% | 2 of 2 | 1 of 9 | in 0, with 1 | under 10% |
| Flag | `--dry-run` | 9% | 2 of 2 | 2 of 9 | nowhere | under 10% |

Only once: as first word `scan`, `-clear`, `-f`, `--clean-all`, `--dry-run`; as flag `--caches`, `-clear`, `-f`, `--clean-all`

### A job needs a certain amount of room. (`needs-room`)

6 votes, from 2 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `clean` | 50% | 1 of 2 | 3 of 3 | in 1, with 0 | needs 2 more wordings |
| First word | just `hound` | 33% | 1 of 2 | 2 of 3 | in 1, with 0 | needs 2 more wordings |
| Flag | `--free` | 33% | 1 of 2 | 2 of 3 | in 1, with 0 | needs 2 more wordings |

Only once: as first word `scan`; as flag `--dry-run`; as target `(path)`

### Worktrees and project copies that agents left. (`left-copies`)

15 votes, from 2 wordings and 8 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `clean` | 33% | 2 of 2 | 3 of 8 | in 2, with 2 | needs 1 more wording |
| First word | asked for help | 13% | 2 of 2 | 2 of 8 | in 0, with 1 | isn't a command |
| First word | no command | 13% | 2 of 2 | 1 of 8 | in 0, with 1 | isn't a command |
| First word | just `hound` | 10% | 1 of 2 | 2 of 8 | in 0, with 1 | needs 2 more wordings |
| Target | `(path)` | 13% | 2 of 2 | 2 of 8 | nowhere | needs 1 more wording |

Only once: as first word `-c`, `cleanup`, `-a`, `--clean-all`, `worktrees`; as flag `--dry-run`, `--worktrees`, `-c`, `--all-worktrees`, `--finished-attempts`, `--keep-current`, `--keep`, `--yes`, `-a`, `-d`, `-s`, `--clean-all`

### Docker's leftovers. (`docker`)

6 votes, from 2 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `clean` | 83% | 2 of 2 | 3 of 3 | in 2, with 2 | needs 1 more wording |
| Flag | `--all` | 33% | 2 of 2 | 2 of 3 | nowhere | needs 1 more wording |
| Flag | `--force` | 33% | 1 of 2 | 2 of 3 | in 1, with 0 | needs 2 more wordings |
| Target | `docker` | 67% | 2 of 2 | 3 of 3 | in 1, with 1 | needs 1 more wording |

Only once: as first word `docker`; as flag `--dry-run`, `--volumes`, `--unused-layers`, `--docker-build-cache`; as target `prune`

### Caches and build output. (`build-output`)

6 votes, from 2 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `clean` | 100% | 2 of 2 | 3 of 3 | in 2, with 3 | needs 1 more wording |
| Target | `(path)` | 50% | 2 of 2 | 3 of 3 | in 1, with 0 | needs 1 more wording |

Only once: as flag `--rust`, `--yes`; as target `xcode`, `target`

### An AI tool's own files: old chats, logs, snapshots, crash reports, models. (`ai-files`)

6 votes, from 2 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `clean` | 100% | 2 of 2 | 3 of 3 | in 2, with 3 | needs 1 more wording |
| Flag | `--yes` | 67% | 2 of 2 | 2 of 3 | in 2, with 2 | needs 1 more wording |
| Target | `(path)` | 67% | 2 of 2 | 3 of 3 | in 1, with 1 | needs 1 more wording |
| Target | `codex` | 33% | 1 of 2 | 2 of 3 | in 1, with 0 | needs 2 more wordings |

Only once: as flag `--all`

### Files that exist several times and should be there once. (`extra-copies`)

6 votes, from 2 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `dedupe` | 100% | 2 of 2 | 3 of 3 | in 2, with 3 | needs 1 more wording |
| Flag | `--keep` | 50% | 1 of 2 | 3 of 3 | in 1, with 0 | needs 2 more wordings |
| Flag | `--dry-run` | 33% | 2 of 2 | 1 of 3 | in 0, with 1 | needs 1 more wording |
| Target | `(path)` | 67% | 2 of 2 | 3 of 3 | in 1, with 1 | needs 1 more wording |

Only once: as flag `--images`, `--created-by`, `--path`, `--glob`, `--delete`, `--min-size`

### It keeps filling up again. (`again`)

6 votes, from 2 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `clean` | 50% | 2 of 2 | 2 of 3 | in 1, with 1 | needs 1 more wording |
| First word | `schedule` | 33% | 2 of 2 | 1 of 3 | in 0, with 1 | needs 1 more wording |
| Flag | `--schedule` | 33% | 2 of 2 | 1 of 3 | in 0, with 1 | needs 1 more wording |
| Target | `antigravity` | 33% | 1 of 2 | 2 of 3 | in 1, with 0 | needs 2 more wordings |

Only once: as first word asked for help; as flag `--daily`, `--only`, `--older-than`, `--when-usage-above`, `--weekly`, `--clean`, `--all`, `--yes`; as target `add`

### Something should go, but may be wanted back. (`maybe-later`)

16 votes, from 2 wordings and 9 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `archive` | 22% | 2 of 2 | 4 of 9 | in 1, with 0 | needs 1 more wording |
| First word | `-d` | 13% | 2 of 2 | 1 of 9 | in 0, with 1 | needs 1 more wording |
| First word | no command | 13% | 1 of 2 | 2 of 9 | in 0, with 2 | isn't a command |
| First word | `clean` | 13% | 1 of 2 | 2 of 9 | in 1, with 0 | needs 2 more wordings |
| Flag | `--retention` | 19% | 1 of 2 | 3 of 9 | nowhere | needs 2 more wordings |
| Flag | `--yes` | 13% | 2 of 2 | 1 of 9 | in 0, with 1 | needs 1 more wording |
| Flag | `-d` | 13% | 2 of 2 | 1 of 9 | in 0, with 1 | needs 1 more wording |
| Flag | `-k` | 13% | 2 of 2 | 1 of 9 | in 0, with 1 | needs 1 more wording |
| Target | `(path)` | 50% | 2 of 2 | 6 of 9 | in 1, with 2 | needs 1 more wording |
| Target | `cursor` | 9% | 1 of 2 | 2 of 9 | nowhere | under 10% |

Only once: as first word `(sentence)`, `move`, `--archive`, `quarantine`, `--cleanup`, asked for help, just `hound`; as flag `--to`, `--move`, `--source`, `--destination`, `--preserve-structure`, `--verify`, `--no-delete`, `--archive`, `--size`, `--recursive`, `--older-than`, `--trash-retention`, `--compress`, `--prune`, `--keep-orphans`, `--cleanup`, `--keep`, `--chats`, `--dry-run`; as target `(sentence)`, `cursor-chats`

### A messy folder. (`messy`)

6 votes, from 2 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `organize` | 83% | 2 of 2 | 3 of 3 | in 2, with 2 | needs 1 more wording |
| Flag | `--dry-run` | 50% | 2 of 2 | 2 of 3 | in 1, with 1 | needs 1 more wording |
| Target | `(path)` | 100% | 2 of 2 | 3 of 3 | in 2, with 3 | needs 1 more wording |

Only once: as first word `scan`; as flag `--by-type`, `--data`, `--models`, `--trackers`

### Something must never be touched. (`never-touch`)

6 votes, from 2 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `exclude` | 50% | 2 of 2 | 3 of 3 | in 1, with 0 | needs 1 more wording |
| First word | `protect` | 33% | 2 of 2 | 2 of 3 | nowhere | needs 1 more wording |
| Flag | `--system` | 50% | 2 of 2 | 2 of 3 | in 1, with 1 | needs 1 more wording |
| Target | `(path)` | 100% | 2 of 2 | 3 of 3 | in 2, with 3 | needs 1 more wording |
| Target | `add` | 33% | 2 of 2 | 1 of 3 | in 0, with 1 | needs 1 more wording |

Only once: as first word `config`; as flag `--global`

### Another disk has the room. (`other-disk`)

6 votes, from 2 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `move` | 83% | 2 of 2 | 3 of 3 | in 2, with 2 | needs 1 more wording |
| Target | `(path)` | 83% | 2 of 2 | 3 of 3 | in 2, with 2 | needs 1 more wording |
| Target | `docker` | 33% | 1 of 2 | 2 of 3 | in 1, with 0 | needs 2 more wordings |

Only once: as first word `docker`; as flag `--symlink`, `--to`; as target `move`

### Go on with what Hound has just shown. (`go-on`)

6 votes, from 2 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `clean` | 100% | 2 of 2 | 3 of 3 | in 2, with 3 | needs 1 more wording |
| Flag | `--apply` | 50% | 1 of 2 | 3 of 3 | in 1, with 0 | needs 2 more wordings |
| Target | `7f3a` | 50% | 1 of 2 | 3 of 3 | in 1, with 0 | needs 2 more wordings |

Only once: as flag `--yes`, `--finished`, `--status`; as target `attempts`

### Take back what Hound has just done. (`take-back`)

6 votes, from 2 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `undo` | 67% | 2 of 2 | 3 of 3 | in 2, with 1 | needs 1 more wording |
| First word | `restore` | 33% | 2 of 2 | 2 of 3 | nowhere | needs 1 more wording |

Only once: as flag `--last`; as target `(path)`

### What did Hound do last week? (`last-week`)

6 votes, from 2 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `history` | 100% | 2 of 2 | 3 of 3 | in 2, with 3 | needs 1 more wording |
| Flag | `--since` | 33% | 2 of 2 | 1 of 3 | in 0, with 1 | needs 1 more wording |

Only once: as flag `--verbose`

### It's Sam's machine, Sam is right there, and nothing may go before Sam has seen it. (`sam-now`)

15 votes, from 2 wordings and 9 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `--dry-run` | 33% | 2 of 2 | 3 of 9 | in 2, with 3 | needs 1 more wording |
| First word | `scan` | 23% | 2 of 2 | 3 of 9 | in 0, with 2 | needs 1 more wording |
| First word | `clean` | 13% | 2 of 2 | 1 of 9 | in 0, with 1 | needs 1 more wording |
| First word | just `hound` | 10% | 2 of 2 | 1 of 9 | in 0, with 1 | needs 1 more wording |
| Flag | `--dry-run` | 50% | 2 of 2 | 6 of 9 | in 1, with 4 | needs 1 more wording |
| Flag | `-a` | 13% | 2 of 2 | 1 of 9 | in 0, with 1 | needs 1 more wording |

Only once: as first word `-v`, no command, `-a`; as flag `-v`, `--interactive`

### It's Sam's machine, Sam is back in an hour, and nothing may go before Sam has seen it. (`sam-later`)

6 votes, from 2 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `scan` | 50% | 2 of 2 | 2 of 3 | in 1, with 1 | needs 1 more wording |
| First word | `--dry-run` | 33% | 2 of 2 | 2 of 3 | nowhere | needs 1 more wording |
| Flag | `--dry-run` | 67% | 2 of 2 | 3 of 3 | in 2, with 1 | needs 1 more wording |
| Target | `(path)` | 33% | 1 of 2 | 2 of 3 | in 1, with 0 | needs 2 more wordings |

Only once: as first word `--quarantine`; as flag `--quarantine`

### The owner has gone through what Hound came up with, and has said what may go. (`sam-agreed`)

6 votes, from 2 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `clean` | 100% | 2 of 2 | 3 of 3 | in 2, with 3 | needs 1 more wording |
| Flag | `--yes` | 50% | 2 of 2 | 2 of 3 | in 1, with 1 | needs 1 more wording |
| Flag | `--exclude` | 50% | 1 of 2 | 3 of 3 | in 1, with 0 | needs 2 more wordings |
| Flag | `--all` | 33% | 1 of 2 | 2 of 3 | in 1, with 0 | needs 2 more wordings |

### It's the middle of the night, and nobody will look at this terminal before Monday. (`monday`)

6 votes, from 2 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `clean` | 83% | 2 of 2 | 3 of 3 | in 2, with 2 | needs 1 more wording |
| Flag | `--dry-run` | 50% | 1 of 2 | 3 of 3 | in 1, with 0 | needs 2 more wordings |
| Flag | `--yes` | 33% | 1 of 2 | 2 of 3 | in 1, with 0 | needs 2 more wordings |

Only once: as first word `scan`; as flag `--cache`; as target `(path)`
