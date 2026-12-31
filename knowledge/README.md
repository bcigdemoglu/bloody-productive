# What the last leader knew

This is the memory of the session that built Hound until December 31, 2026. It never goes to `main`. Read `AGENTS.md`, `todo.md` and `attack.md` on `main` first. What stands there isn't repeated here.

| Page | What's in it |
|---|---|
| this one | What we decided and why, where things stand, how the owner works, what went wrong |
| [`testing.md`](testing.md) | How to test without hurting a machine, and facts about disks, Macs, npm, Cargo, Go and GitHub that cost us time |
| [`blood.md`](blood.md) | What Blood does differently, and Hound's own helpers |
| [`btrfs-report.txt`](btrfs-report.txt) | A draft for Linux's btrfs developers, not sent. The owner decides. |
| [`scripts/`](scripts) | Throwaway bash and Python, as it was. `/WORK` stands for our scratch folder, `/WORK/lead/NAME` for a worktree. Read each one before you run it. |

**The history of this branch keeps all unfinished work.** Its merge commit has the last commit of every old branch as a parent, without taking over any files. So each hash that an issue or a page names can still be had:
`git fetch origin claude/knowledge && git checkout -b my-branch HASH`

| Commit | What |
|---|---|
| `3379b67` | Go's build cache |
| `5280f25` | Eight small holes with cures, from 0.1.0 |
| `28acaa8` | Yarn 4, from before Cargo |
| `bb34021`, `20fdf2b` | Unfinished tests, and the tool that takes out one of Hound's checks at a time (`hound/holes`) |
| `88287ec` | The long test with real Cargo (`hound/strange/build.blood`) |
| `f4db791` | Counts starts and looks for a hang (`hound/again`) |
| `4927522` | Builds 62 packages with C code, moves them, cleans them, builds them again (`hound/natives`) |
| `3a81722` | The real Go beside Hound (`hound/meet`) |
| `ffaa3cc` | A Hound whose number of threads can be set |
| `cc1171e` | A stopwatch (`hound/time`) |

## How the owner works

- They want results, short and in plain words. No internal names, no lists of everything that's fine.
- **A green version goes out.** Our biggest mistake was to keep improving 0.1.0 for days after it was ready. What may stop a release has to be settled before anybody goes looking. Everything newer waits for the next number.
- They watch their usage. Few helpers, small rounds, no waiting loops. Let GitHub do the waiting.
- Merging a new version number releases it. Tell them before each one.
- Every paid call to a model needs their OK and a cap, each time. Look up the price right before each round: two free models got a price in the middle of a session.
- Money, accounts and names are theirs. So is their pull request 27.
- Simplicity wins. "Always challenge for simplicity", "accept no low quality work", "quality, size and performance shall never be compromised".

## Decisions that still hold

**What Hound is**
- Only ever "Hound". First the look (`hound`), then `hound clean`, and `hound feedback`. No other commands and no flags, because the eval's models typed these. `--dry-run` works, because they typed that, too.
- It says what it found, not what nobody can prove. So no page says "nobody has used them".
- Whatever isn't where it was, or isn't whole any more, always gets its own line. Exit code 1 never comes without its reason. 0: all went well. 1: something didn't work. 2: not understood, nothing deleted.
- Clean on its own only what comes back by itself. Download caches (npm, Cargo, Go's modules), Docker and `.next` wait for a person.
- Tested words stay word for word: the line for people's `AGENTS.md`, `Finished Rust programs stay. "cargo build" needs the internet only if it did before.`, and `A person decides what goes.` once above the list.
- `dedupe`, a `SHA256SUMS` file, a `.deb` and a container image stay out. The reasons are in `hound/ideas/`.
- 16 to 32 threads for the look, two for deleting. Change that only with numbers from a real Mac.

**npm**
- `patch-package` gets no exception. A borrower counts for plain `hound clean`. If somebody names the lending library, Hound only looks in there and at what's running.
- Without npm's archives, a named project may go by its dates, and the page says so.
- On a nearly full disk, a second use on the same day may hide, so then it takes the week.

**Cargo**
- Folders in which a build script ran stay whole. `build` is cleared where it is, with Cargo's locks held. Notes go before what they describe, because Cargo believes them without looking.
- Reading `root-output` never counts as use, whoever does it, because Hound reads it itself.
- What a person changed beside the finished program can be written over by the next build. That's a sentence on the page, not code.

**Go** (more in `hound/ideas/go.md`)
- Results (`-d`) before notes (`-a`), the other way round than with Cargo, because Go looks whether the result is there. And each result gets another name first, then one more look at its date.

**A stopped Hound**
- `hound-look-N` is a folder before the last look, `hound-N` one after it. If anything in the second is new, the whole leftover stays, because deleting renews the folder's date.

**Where we stop**
- For a release count: what happens on an ordinary machine, what can't be made again, a stranger's file that silences Hound, and what our own newest change made worse. All else gets a sentence.
- A condition only comes out of the code if somebody can say why it can't matter, also when the thing isn't there or its date is 0.
- Users who swap folders for links while Hound runs as root are listed as untested. A safety check stopped the helper who tried that. Leave it.

## Lessons that cost the most

The diary has more than a hundred, with dates. These came back again and again:

1. **A test that only asks "does it stay?" is passed by a tool that never does anything.** Every rule that keeps something also needs a case that has to go. Ask of each new test: would a tool that does nothing pass it?
2. **See a new test red first,** on the unchanged older code. Then cure.
3. **Look at the whole page, not only at the line that you expect.** That found more flaws than the tests did.
4. **A red test with a harmless cause can still pay off.** Rebuild the situation before you call it noise. "It's the load" is only an answer once somebody has seen it.
5. **Whoever looks leaves traces.** Hound's own reading once counted as use, and it left every CMake project alone.
6. **If something clever replaces something simple, compare both on random cases.**
7. **Ask the registry for the version, not whether the package exists.**
8. **Before you hand somebody a step, find the part that really needs them.**

## What's set up, and where

- GitHub has everything: the workflows, the eval's key in the environment `evals`, and the right to publish on npm, which only holds for `hound-release.yml` in this repo. No account of an agent has a key for a release.
- The tap `bloody-productive/homebrew-tap` looks for a new version once a day (`new-version.yml`), and by hand at once.
- Nothing runs anywhere else: no server, no schedule, no other key.
- What only a person can do is in issue 72.
