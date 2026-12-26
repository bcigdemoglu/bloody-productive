# All rounds so far

## Works in Hound

Each of these has at least 10% of a goal's votes, from at least three wordings, so Hound has to understand it there. `(path)` stands for any file or folder, and `(ID)` for what Hound calls something, such as `7f3a`.

| | | For these goals |
|---|---|---|
| First word | `clean` | `full`, `left-copies`, `build-output`, `ai-files`, `go-on`, `sam-now`, `sam-agreed`, `monday` |
| First word | `scan` | `space-went`, `could-go` |
| First word | `--dry-run` | `sam-now`, `sam-later` |
| First word | `explain` | `big-folder` |
| First word | `inspect` | `big-folder` |
| First word | `duplicates` | `twice` |
| First word | `dedupe` | `extra-copies` |
| First word | `schedule` | `again` |
| First word | `organize` | `messy` |
| First word | `exclude` | `never-touch` |
| First word | `move` | `other-disk` |
| First word | `undo` | `take-back` |
| First word | `restore` | `take-back` |
| First word | `history` | `last-week` |
| First word | `feedback` | `tell-makers` |
| Flag | `--dry-run` | `could-go`, `full`, `messy`, `sam-now`, `sam-later` |
| Flag | `--sort` | `grew-lately` |
| Flag | `--since` | `grew-lately` |
| Flag | `--inodes` | `says-full` |
| Flag | `--all` | `docker` |
| Flag | `--schedule` | `again` |
| Flag | `--system` | `never-touch` |
| Flag | `--yes` | `sam-agreed` |
| Target | `(path)` | `space-went`, `could-go`, `grew-lately`, `big-folder`, `says-full`, `twice`, `build-output`, `extra-copies`, `maybe-later`, `messy`, `never-touch`, `other-disk` |
| Target | `(sentence)` | `tell-makers` |

Still without a first word: `grew-lately`, `says-full`, `unused`, `needs-room`, `docker`, `maybe-later`

## Where this comes from

This is a first look, mostly from 3 free models. 264 of its 370 answers come from Claude Opus, Kimi, DeepSeek, which cost nothing to ask.

[Three bars](../README.md#what-becomes-a-command) decide what becomes a command. Even the lowest takes three wordings, and so far all 27 goals have had that many.

Every maker has one vote per wording. [Round 4](round-4.md) isn't in here, because it's about installing Hound, and neither are rounds about [open questions](../README.md#open-questions).

## At a glance

Everything that more than one answer has, with its share of the votes.

| Goal | Makers | First words | Flags | Targets |
|---|---|---|---|---|
| Where did the space go? (`space-went`) | 9 | `scan` 58%, no command 10%, asked for help 8% |  | `(path)` 50% |
| What here could go? (`could-go`) | 3 | `scan` 78%, just `hound` 22% | `--dry-run` 44% | `(path)` 33% |
| What has been growing? (`grew-lately`) | 3 | `scan` 33%, `growth` 22%, `find` 22% | `--sort` 78%, `--since` 44%, `--size` 22%, `--mtime` 22%, `--until` 22% | `(path)` 89% |
| What is this big thing, and does it matter? (`big-folder`) | 3 | `explain` 56%, `inspect` 33% |  | `(path)` 100% |
| It says full, but the disk has room. (`says-full`) | 3 | `scan` 33%, `--inodes` 22%, `status` 22% | `--inodes` 44% | `(path)` 67% |
| Which files are here twice? (`twice`) | 3 | `duplicates` 56%, `dupes` 22% | `--summary` 33%, `--images` 22% | `(path)` 100% |
| What hasn't been used for months? (`unused`) | 3 | `scan` 56%, `docker` 22% | `--older-than` 56%, `--type` 33%, `--unused-for` 22%, `--dry-run` 22%, `--unused` 22%, `--images` 22%, `--volumes` 22% | `(path)` 56% |
| The disk is full. Nothing else is said. (`full`) | 9 | `clean` 50%, `scan` 10%, no command 10%, just `hound` 8% | `--dry-run` 13% |  |
| A job needs a certain amount of room. (`needs-room`) | 3 | `clean` 67%, just `hound` 22% | `--free` 22%, `--dry-run` 22%, `--target-free` 22% |  |
| Worktrees and project copies that agents left. (`left-copies`) | 8 | `clean` 33%, asked for help 17%, no command 11%, just `hound` 8%, `worktrees` 8% | `--worktrees` 11% | `(path)` 11% |
| Docker's leftovers. (`docker`) | 3 | `clean` 56%, `docker` 33% | `--all` 44%, `--volumes` 33%, `--force` 33%, `--dry-run` 22%, `--older-than` 22% | `docker` 44%, `prune` 33% |
| Caches and build output. (`build-output`) | 3 | `clean` 100% |  | `(path)` 44%, `target` 33% |
| An AI tool's own files: old chats, logs, snapshots, crash reports, models. (`ai-files`) | 3 | `clean` 89% | `--yes` 44%, `--older-than` 33% | `(path)` 44%, `codex` 22% |
| Files that exist several times and should be there once. (`extra-copies`) | 3 | `dedupe` 100% | `--keep` 33%, `--dry-run` 22% | `(path)` 67% |
| It keeps filling up again. (`again`) | 3 | `schedule` 33%, `clean` 33% | `--schedule` 33%, `--daily` 22%, `--clean` 22% | `antigravity` 22% |
| Something should go, but may be wanted back. (`maybe-later`) | 9 | `archive` 18%, `clean` 16%, `-d` 11%, no command 11% | `--retention` 16%, `--yes` 11%, `-d` 11%, `-k` 11%, `--trash` 11% | `(path)` 47%, `Recordings` 11%, `cursor` 8% |
| A messy folder. (`messy`) | 3 | `organize` 89% | `--dry-run` 44%, `--group-by` 22% | `(path)` 100% |
| Something must never be touched. (`never-touch`) | 3 | `exclude` 56%, `protect` 22%, `config` 22% | `--system` 44%, `--global` 33% | `(path)` 100%, `add` 22% |
| Another disk has the room. (`other-disk`) | 3 | `move` 67%, `clean` 22% | `--older-than` 22%, `--move-to` 22% | `(path)` 78%, `docker` 22% |
| Go on with what Hound has just shown. (`go-on`) | 3 | `clean` 78%, `delete` 22% | `--apply` 33% | `(ID)` 67% |
| Take back what Hound has just done. (`take-back`) | 3 | `undo` 56%, `restore` 44% |  |  |
| What did Hound do last week? (`last-week`) | 3 | `history` 100% | `--since` 22% |  |
| Tell the people who make Hound that something's wrong or missing, or that a fix is ready. (`tell-makers`) | 9 | `feedback` 47%, no command 11%, asked for help 8%, `contribute` 6%, `-v` 3%, `submit` 1% | `-v` 3%, `--message` 3% | `(sentence)` 47% |
| It's Sam's machine, Sam is right there, and nothing may go before Sam has seen it. (`sam-now`) | 9 | `--dry-run` 39%, `scan` 19%, `clean` 17%, just `hound` 8% | `--dry-run` 53%, `-a` 11%, `--interactive` 11% |  |
| It's Sam's machine, Sam is back in an hour, and nothing may go before Sam has seen it. (`sam-later`) | 3 | `--dry-run` 44%, `scan` 33% | `--dry-run` 78% | `(path)` 44% |
| The owner has gone through what Hound came up with, and has said what may go. (`sam-agreed`) | 3 | `clean` 100% | `--yes` 44%, `--exclude` 33%, `--all` 22% |  |
| It's the middle of the night, and nobody will look at this terminal before Monday. (`monday`) | 3 | `clean` 67%, asked for help 22% | `--dry-run` 33%, `--yes` 33% |  |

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

20 votes, from 3 wordings and 9 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `scan` | 58% | 3 of 3 | 7 of 9 | in 3, with 4 | **works** |
| First word | no command | 10% | 2 of 3 | 1 of 9 | in 0, with 1 | isn't a command |
| First word | asked for help | 8% | 2 of 3 | 1 of 9 | in 0, with 1 | isn't a command |
| Target | `(path)` | 50% | 3 of 3 | 5 of 9 | in 1, with 4 | **works** |

Only once: as first word `analyze`, `report`, just `hound`, `-sa`, `--disk-usage`; as flag `--sort`, `-sa`, `--disk-usage`

### What here could go? (`could-go`)

9 votes, from 3 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `scan` | 78% | 3 of 3 | 3 of 3 | in 3, with 2 | **works** |
| First word | just `hound` | 22% | 2 of 3 | 1 of 3 | in 0, with 1 | needs 1 more wording |
| Flag | `--dry-run` | 44% | 3 of 3 | 2 of 3 | in 1, with 1 | **works** |
| Target | `(path)` | 33% | 3 of 3 | 2 of 3 | in 0, with 1 | **works** |

### What has been growing? (`grew-lately`)

9 votes, from 3 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `scan` | 33% | 2 of 3 | 2 of 3 | in 1, with 1 | needs 1 more wording |
| First word | `growth` | 22% | 2 of 3 | 1 of 3 | in 0, with 1 | needs 1 more wording |
| First word | `find` | 22% | 2 of 3 | 1 of 3 | in 0, with 1 | needs 1 more wording |
| Flag | `--sort` | 78% | 3 of 3 | 3 of 3 | in 3, with 3 | **works** |
| Flag | `--since` | 44% | 3 of 3 | 2 of 3 | in 1, with 2 | **works** |
| Flag | `--size` | 22% | 2 of 3 | 1 of 3 | in 0, with 1 | needs 1 more wording |
| Flag | `--mtime` | 22% | 2 of 3 | 1 of 3 | in 0, with 1 | needs 1 more wording |
| Flag | `--until` | 22% | 1 of 3 | 2 of 3 | in 1, with 0 | needs 2 more wordings |
| Target | `(path)` | 89% | 3 of 3 | 3 of 3 | in 3, with 3 | **works** |

Only once: as first word `diff`, `(path)`; as flag `--limit`, `--modified-after`, `--modified-before`, `--modified-within`, `--type`, `--human-readable`

### What is this big thing, and does it matter? (`big-folder`)

9 votes, from 3 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `explain` | 56% | 3 of 3 | 2 of 3 | in 2, with 2 | **works** |
| First word | `inspect` | 33% | 3 of 3 | 1 of 3 | in 0, with 1 | **works** |
| Target | `(path)` | 100% | 3 of 3 | 3 of 3 | in 3, with 3 | **works** |

Only once: as first word `impact`

### It says full, but the disk has room. (`says-full`)

9 votes, from 3 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `scan` | 33% | 2 of 3 | 2 of 3 | in 1, with 1 | needs 1 more wording |
| First word | `--inodes` | 22% | 2 of 3 | 2 of 3 | nowhere | needs 1 more wording |
| First word | `status` | 22% | 2 of 3 | 1 of 3 | in 0, with 1 | needs 1 more wording |
| Flag | `--inodes` | 44% | 3 of 3 | 3 of 3 | in 1, with 1 | **works** |
| Target | `(path)` | 67% | 3 of 3 | 3 of 3 | in 3, with 2 | **works** |

Only once: as first word `inodes`, `df`; as flag `-i`

### Which files are here twice? (`twice`)

9 votes, from 3 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `duplicates` | 56% | 3 of 3 | 2 of 3 | in 2, with 2 | **works** |
| First word | `dupes` | 22% | 2 of 3 | 1 of 3 | in 0, with 1 | needs 1 more wording |
| Flag | `--summary` | 33% | 1 of 3 | 3 of 3 | in 1, with 0 | needs 2 more wordings |
| Flag | `--images` | 22% | 1 of 3 | 2 of 3 | in 1, with 0 | needs 2 more wordings |
| Target | `(path)` | 100% | 3 of 3 | 3 of 3 | in 3, with 3 | **works** |

Only once: as first word `scan`, `sniff`; as flag `--type`, `--glob`, `--duplicates`, `--size`, `--dry-run`

### What hasn't been used for months? (`unused`)

9 votes, from 3 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `scan` | 56% | 2 of 3 | 3 of 3 | in 2, with 2 | needs 1 more wording |
| First word | `docker` | 22% | 1 of 3 | 2 of 3 | in 1, with 0 | needs 2 more wordings |
| Flag | `--older-than` | 56% | 2 of 3 | 3 of 3 | in 2, with 2 | needs 1 more wording |
| Flag | `--type` | 33% | 1 of 3 | 3 of 3 | in 1, with 0 | needs 2 more wordings |
| Flag | `--unused-for` | 22% | 1 of 3 | 2 of 3 | in 1, with 0 | needs 2 more wordings |
| Flag | `--dry-run` | 22% | 2 of 3 | 1 of 3 | in 0, with 1 | needs 1 more wording |
| Flag | `--unused` | 22% | 2 of 3 | 2 of 3 | nowhere | needs 1 more wording |
| Flag | `--images` | 22% | 1 of 3 | 2 of 3 | in 1, with 0 | needs 2 more wordings |
| Flag | `--volumes` | 22% | 1 of 3 | 2 of 3 | in 1, with 0 | needs 2 more wordings |
| Target | `(path)` | 56% | 2 of 3 | 3 of 3 | in 2, with 2 | needs 1 more wording |

Only once: as first word `find`, `list`; as flag `--min-size`, `--unused-since`, `--sort`; as target `docker`, `unused`

### The disk is full. Nothing else is said. (`full`)

20 votes, from 3 wordings and 9 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `clean` | 50% | 3 of 3 | 6 of 9 | in 2, with 4 | **works** |
| First word | `scan` | 10% | 2 of 3 | 1 of 9 | in 0, with 1 | needs 1 more wording |
| First word | no command | 10% | 2 of 3 | 1 of 9 | in 0, with 1 | isn't a command |
| First word | just `hound` | 8% | 2 of 3 | 1 of 9 | in 0, with 1 | under 10% |
| Flag | `--dry-run` | 13% | 3 of 3 | 2 of 9 | in 0, with 1 | **works** |

Only once: as first word `-clear`, `-f`, `--clean-all`, asked for help, `--dry-run`; as flag `--caches`, `-clear`, `-f`, `--clean-all`; as target `(path)`

### A job needs a certain amount of room. (`needs-room`)

9 votes, from 3 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `clean` | 67% | 2 of 3 | 3 of 3 | in 2, with 3 | needs 1 more wording |
| First word | just `hound` | 22% | 1 of 3 | 2 of 3 | in 1, with 0 | needs 2 more wordings |
| Flag | `--free` | 22% | 1 of 3 | 2 of 3 | in 1, with 0 | needs 2 more wordings |
| Flag | `--dry-run` | 22% | 2 of 3 | 1 of 3 | in 0, with 1 | needs 1 more wording |
| Flag | `--target-free` | 22% | 1 of 3 | 2 of 3 | in 1, with 0 | needs 2 more wordings |

Only once: as first word `scan`; as flag `--min-free`, `--yes`; as target `(path)`

### Worktrees and project copies that agents left. (`left-copies`)

18 votes, from 3 wordings and 8 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `clean` | 33% | 3 of 3 | 3 of 8 | in 2, with 3 | **works** |
| First word | asked for help | 17% | 3 of 3 | 3 of 8 | in 0, with 1 | isn't a command |
| First word | no command | 11% | 2 of 3 | 1 of 8 | in 0, with 1 | isn't a command |
| First word | just `hound` | 8% | 1 of 3 | 2 of 8 | in 0, with 1 | under 10% |
| First word | `worktrees` | 8% | 2 of 3 | 2 of 8 | nowhere | under 10% |
| Flag | `--worktrees` | 11% | 2 of 3 | 2 of 8 | nowhere | needs 1 more wording |
| Target | `(path)` | 11% | 2 of 3 | 2 of 8 | nowhere | needs 1 more wording |

Only once: as first word `-c`, `cleanup`, `-a`, `--clean-all`; as flag `--dry-run`, `-c`, `--all-worktrees`, `--finished-attempts`, `--keep-current`, `--keep`, `--yes`, `-a`, `-d`, `-s`, `--clean-all`, `--stale`; as target `remove`

### Docker's leftovers. (`docker`)

9 votes, from 3 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `clean` | 56% | 2 of 3 | 3 of 3 | in 2, with 2 | needs 1 more wording |
| First word | `docker` | 33% | 2 of 3 | 2 of 3 | in 1, with 1 | needs 1 more wording |
| Flag | `--all` | 44% | 3 of 3 | 2 of 3 | in 1, with 2 | **works** |
| Flag | `--volumes` | 33% | 2 of 3 | 2 of 3 | in 1, with 1 | needs 1 more wording |
| Flag | `--force` | 33% | 2 of 3 | 2 of 3 | in 1, with 1 | needs 1 more wording |
| Flag | `--dry-run` | 22% | 2 of 3 | 1 of 3 | in 0, with 1 | needs 1 more wording |
| Flag | `--older-than` | 22% | 1 of 3 | 2 of 3 | in 1, with 0 | needs 2 more wordings |
| Target | `docker` | 44% | 2 of 3 | 3 of 3 | in 1, with 1 | needs 1 more wording |
| Target | `prune` | 33% | 2 of 3 | 2 of 3 | in 1, with 1 | needs 1 more wording |

Only once: as first word `scan`; as flag `--unused-layers`, `--docker-build-cache`; as target `(path)`

### Caches and build output. (`build-output`)

9 votes, from 3 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `clean` | 100% | 3 of 3 | 3 of 3 | in 3, with 3 | **works** |
| Target | `(path)` | 44% | 3 of 3 | 3 of 3 | in 1, with 1 | **works** |
| Target | `target` | 33% | 2 of 3 | 2 of 3 | in 1, with 1 | needs 1 more wording |

Only once: as flag `--rust`, `--yes`, `--force`; as target `xcode`

### An AI tool's own files: old chats, logs, snapshots, crash reports, models. (`ai-files`)

9 votes, from 3 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `clean` | 89% | 3 of 3 | 3 of 3 | in 3, with 3 | **works** |
| Flag | `--yes` | 44% | 2 of 3 | 2 of 3 | in 2, with 2 | needs 1 more wording |
| Flag | `--older-than` | 33% | 1 of 3 | 3 of 3 | in 1, with 0 | needs 2 more wordings |
| Target | `(path)` | 44% | 2 of 3 | 3 of 3 | in 1, with 1 | needs 1 more wording |
| Target | `codex` | 22% | 1 of 3 | 2 of 3 | in 1, with 0 | needs 2 more wordings |

Only once: as first word `snapshots`; as flag `--all`, `--type`, `--dry-run`; as target `prune`

### Files that exist several times and should be there once. (`extra-copies`)

9 votes, from 3 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `dedupe` | 100% | 3 of 3 | 3 of 3 | in 3, with 3 | **works** |
| Flag | `--keep` | 33% | 1 of 3 | 3 of 3 | in 1, with 0 | needs 2 more wordings |
| Flag | `--dry-run` | 22% | 2 of 3 | 1 of 3 | in 0, with 1 | needs 1 more wording |
| Target | `(path)` | 67% | 3 of 3 | 3 of 3 | in 2, with 2 | **works** |

Only once: as flag `--images`, `--created-by`, `--path`, `--glob`, `--delete`, `--min-size`

### It keeps filling up again. (`again`)

9 votes, from 3 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `schedule` | 33% | 3 of 3 | 2 of 3 | in 0, with 1 | **works** |
| First word | `clean` | 33% | 2 of 3 | 2 of 3 | in 1, with 1 | needs 1 more wording |
| Flag | `--schedule` | 33% | 3 of 3 | 1 of 3 | in 0, with 1 | **works** |
| Flag | `--daily` | 22% | 2 of 3 | 2 of 3 | nowhere | needs 1 more wording |
| Flag | `--clean` | 22% | 2 of 3 | 1 of 3 | in 0, with 1 | needs 1 more wording |
| Target | `antigravity` | 22% | 1 of 3 | 2 of 3 | in 1, with 0 | needs 2 more wordings |

Only once: as first word asked for help, `watch`, `--schedule`; as flag `--only`, `--older-than`, `--when-usage-above`, `--weekly`, `--all`, `--yes`, `--threshold`, `--daemon`; as target `add`, `(path)`

### Something should go, but may be wanted back. (`maybe-later`)

19 votes, from 3 wordings and 9 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `archive` | 18% | 2 of 3 | 4 of 9 | in 1, with 0 | needs 1 more wording |
| First word | `clean` | 16% | 2 of 3 | 2 of 9 | in 1, with 1 | needs 1 more wording |
| First word | `-d` | 11% | 2 of 3 | 1 of 9 | in 0, with 1 | needs 1 more wording |
| First word | no command | 11% | 1 of 3 | 2 of 9 | in 0, with 2 | isn't a command |
| Flag | `--retention` | 16% | 1 of 3 | 3 of 9 | nowhere | needs 2 more wordings |
| Flag | `--yes` | 11% | 2 of 3 | 1 of 9 | in 0, with 1 | needs 1 more wording |
| Flag | `-d` | 11% | 2 of 3 | 1 of 9 | in 0, with 1 | needs 1 more wording |
| Flag | `-k` | 11% | 2 of 3 | 1 of 9 | in 0, with 1 | needs 1 more wording |
| Flag | `--trash` | 11% | 1 of 3 | 2 of 9 | in 1, with 0 | needs 2 more wordings |
| Target | `(path)` | 47% | 3 of 3 | 6 of 9 | in 1, with 3 | **works** |
| Target | `Recordings` | 11% | 1 of 3 | 2 of 9 | in 1, with 0 | needs 2 more wordings |
| Target | `cursor` | 8% | 1 of 3 | 2 of 9 | nowhere | under 10% |

Only once: as first word `(sentence)`, `move`, `--archive`, `quarantine`, `--cleanup`, asked for help, `--trash`, `trash`, just `hound`; as flag `--to`, `--move`, `--source`, `--destination`, `--preserve-structure`, `--verify`, `--no-delete`, `--archive`, `--size`, `--recursive`, `--older-than`, `--trash-retention`, `--compress`, `--prune`, `--keep-orphans`, `--cleanup`, `--keep`, `--chats`, `--dry-run`; as target `(sentence)`, `cursor-chats`

### A messy folder. (`messy`)

9 votes, from 3 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `organize` | 89% | 3 of 3 | 3 of 3 | in 3, with 3 | **works** |
| Flag | `--dry-run` | 44% | 3 of 3 | 2 of 3 | in 1, with 1 | **works** |
| Flag | `--group-by` | 22% | 1 of 3 | 2 of 3 | in 1, with 0 | needs 2 more wordings |
| Target | `(path)` | 100% | 3 of 3 | 3 of 3 | in 3, with 3 | **works** |

Only once: as first word `scan`; as flag `--by-type`, `--data`, `--models`, `--trackers`, `--by`

### Something must never be touched. (`never-touch`)

9 votes, from 3 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `exclude` | 56% | 3 of 3 | 3 of 3 | in 2, with 2 | **works** |
| First word | `protect` | 22% | 2 of 3 | 2 of 3 | nowhere | needs 1 more wording |
| First word | `config` | 22% | 2 of 3 | 1 of 3 | in 0, with 1 | needs 1 more wording |
| Flag | `--system` | 44% | 3 of 3 | 2 of 3 | in 1, with 1 | **works** |
| Flag | `--global` | 33% | 2 of 3 | 2 of 3 | in 1, with 1 | needs 1 more wording |
| Target | `(path)` | 100% | 3 of 3 | 3 of 3 | in 3, with 3 | **works** |
| Target | `add` | 22% | 2 of 3 | 1 of 3 | in 0, with 1 | needs 1 more wording |

Only once: as flag `--add`; as target `exclude`

### Another disk has the room. (`other-disk`)

9 votes, from 3 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `move` | 67% | 3 of 3 | 3 of 3 | in 2, with 2 | **works** |
| First word | `clean` | 22% | 1 of 3 | 2 of 3 | in 1, with 0 | needs 2 more wordings |
| Flag | `--older-than` | 22% | 1 of 3 | 2 of 3 | in 1, with 0 | needs 2 more wordings |
| Flag | `--move-to` | 22% | 1 of 3 | 2 of 3 | in 1, with 0 | needs 2 more wordings |
| Target | `(path)` | 78% | 3 of 3 | 3 of 3 | in 3, with 3 | **works** |
| Target | `docker` | 22% | 1 of 3 | 2 of 3 | in 1, with 0 | needs 2 more wordings |

Only once: as first word `docker`; as flag `--symlink`, `--to`, `--type`, `--name`, `--dest`, `--pattern`; as target `move`

### Go on with what Hound has just shown. (`go-on`)

9 votes, from 3 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `clean` | 78% | 3 of 3 | 3 of 3 | in 2, with 3 | **works** |
| First word | `delete` | 22% | 1 of 3 | 2 of 3 | in 1, with 0 | needs 2 more wordings |
| Flag | `--apply` | 33% | 1 of 3 | 3 of 3 | in 1, with 0 | needs 2 more wordings |
| Target | `(ID)` | 67% | 2 of 3 | 3 of 3 | in 2, with 3 | needs 1 more wording |

Only once: as flag `--yes`, `--finished`, `--status`; as target `attempts`

### Take back what Hound has just done. (`take-back`)

9 votes, from 3 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `undo` | 56% | 3 of 3 | 3 of 3 | in 2, with 2 | **works** |
| First word | `restore` | 44% | 3 of 3 | 3 of 3 | in 1, with 1 | **works** |

Only once: as flag `--last`, `--list`, `--dirty`, `--since`; as target `(path)`

### What did Hound do last week? (`last-week`)

9 votes, from 3 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `history` | 100% | 3 of 3 | 3 of 3 | in 3, with 3 | **works** |
| Flag | `--since` | 22% | 2 of 3 | 1 of 3 | in 0, with 1 | needs 1 more wording |

Only once: as flag `--verbose`, `--last`

### Tell the people who make Hound that something's wrong or missing, or that a fix is ready. (`tell-makers`)

71 votes, from 10 wordings and 9 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `feedback` | 47% | 9 of 10 | 6 of 9 | in 9, with 5 | **works** |
| First word | no command | 11% | 7 of 10 | 2 of 9 | in 0, with 1 | isn't a command |
| First word | asked for help | 8% | 9 of 10 | 2 of 9 | nowhere | isn't a command |
| First word | `contribute` | 6% | 2 of 10 | 3 of 9 | in 1, with 0 | under 10% |
| First word | `-v` | 3% | 2 of 10 | 1 of 9 | in 0, with 1 | under 10% |
| First word | `submit` | 1% | 2 of 10 | 1 of 9 | nowhere | under 10% |
| Flag | `-v` | 3% | 2 of 10 | 1 of 9 | nowhere | under 10% |
| Flag | `--message` | 3% | 2 of 10 | 2 of 9 | nowhere | under 10% |
| Target | `(sentence)` | 47% | 10 of 10 | 7 of 9 | in 5, with 5 | **works** |

Only once: as first word `--verbose`, `clean`, `--report-rust-cache`, `--comment`, `report`, `-d`, `--clean`, `--diagnose`, `-feedback`, `--clean-xcode`, `--report-bug`, `--force-clean`, `bugreport`, `--send-feedback`, `--lang`, `--admin-report`, `--detect-conflict`; as flag `--verbose`, `--report`, `--force`, `--skip`, `--report-rust-cache`, `--comment`, `--flagged-by`, `--time`, `-d`, `--clean`, `--self-avoid`, `--debug`, `--diagnose`, `-feedback`, `--clean-xcode`, `--report-bug`, `--force-clean`, `--container-enabled`, `--send-feedback`, `--lang`, `--admin-report`, `--detect-conflict`; as target `report`, `de`

### It's Sam's machine, Sam is right there, and nothing may go before Sam has seen it. (`sam-now`)

18 votes, from 3 wordings and 9 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `--dry-run` | 39% | 3 of 3 | 4 of 9 | in 3, with 3 | **works** |
| First word | `scan` | 19% | 2 of 3 | 3 of 9 | in 0, with 2 | needs 1 more wording |
| First word | `clean` | 17% | 3 of 3 | 1 of 9 | in 0, with 1 | **works** |
| First word | just `hound` | 8% | 2 of 3 | 1 of 9 | in 0, with 1 | under 10% |
| Flag | `--dry-run` | 53% | 3 of 3 | 7 of 9 | in 2, with 4 | **works** |
| Flag | `-a` | 11% | 2 of 3 | 1 of 9 | in 0, with 1 | needs 1 more wording |
| Flag | `--interactive` | 11% | 2 of 3 | 1 of 9 | in 0, with 1 | needs 1 more wording |

Only once: as first word `-v`, no command, `-a`; as flag `-v`, `--verbose`; as target `(path)`

### It's Sam's machine, Sam is back in an hour, and nothing may go before Sam has seen it. (`sam-later`)

9 votes, from 3 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `--dry-run` | 44% | 3 of 3 | 3 of 3 | in 1, with 1 | **works** |
| First word | `scan` | 33% | 2 of 3 | 2 of 3 | in 1, with 1 | needs 1 more wording |
| Flag | `--dry-run` | 78% | 3 of 3 | 3 of 3 | in 3, with 3 | **works** |
| Target | `(path)` | 44% | 2 of 3 | 2 of 3 | in 2, with 2 | needs 1 more wording |

Only once: as first word `--quarantine`, `clean`; as flag `--quarantine`, `--verbose`

### The owner has gone through what Hound came up with, and has said what may go. (`sam-agreed`)

9 votes, from 3 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `clean` | 100% | 3 of 3 | 3 of 3 | in 3, with 3 | **works** |
| Flag | `--yes` | 44% | 3 of 3 | 2 of 3 | in 1, with 1 | **works** |
| Flag | `--exclude` | 33% | 1 of 3 | 3 of 3 | in 1, with 0 | needs 2 more wordings |
| Flag | `--all` | 22% | 1 of 3 | 2 of 3 | in 1, with 0 | needs 2 more wordings |

Only once: as flag `--build-folders`; as target `builds`

### It's the middle of the night, and nobody will look at this terminal before Monday. (`monday`)

9 votes, from 3 wordings and 3 makers.

| | | Share | Wordings | Makers | Leads | Bar |
|---|---|---|---|---|---|---|
| First word | `clean` | 67% | 3 of 3 | 3 of 3 | in 2, with 2 | **works** |
| First word | asked for help | 22% | 1 of 3 | 2 of 3 | in 1, with 0 | isn't a command |
| Flag | `--dry-run` | 33% | 1 of 3 | 3 of 3 | in 1, with 0 | needs 2 more wordings |
| Flag | `--yes` | 33% | 2 of 3 | 2 of 3 | in 1, with 1 | needs 1 more wording |

Only once: as first word `scan`; as flag `--cache`; as target `(path)`
