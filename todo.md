# What’s being done, and what’s left

For whoever takes over: one line per piece of work, the most urgent first. The newest version is always on the branch `claude/hound-next` (`git show origin/claude/hound-next:todo.md`). Whoever finishes, starts or drops something changes its line. Read `AGENTS.md` and `diary.md` first.

**As of December 28, 2026, 01:16 UTC.** Hound 0.1.0 is built and tested, but nothing is published. Only the owner publishes, makes accounts or allows money to be spent.

## 1. Now: the last changes for 0.1.0, on `claude/hound-next`

On December 28, the owner asked for all open issues to be solved before the release. So these go in, each built by one agent and attacked by another. After that, nothing new.

- [x] **Pull request 15 is on `main`** (`bd7564e`): issues #8 and #10, most of #13, every piece of Hound’s advice tried to the letter, and a fair race. Its slow round is green on seven Linux versions and on macOS 15, 26 and 27.
- [x] **Merged into `claude/hound-next` since then** (`e2c4c7e`): two projects with the same date down to the last digit. The nine small cures, with the rest of issue #11. Windows’ drives in WSL 2, where Hound could delete under a running program. A test machine that couldn’t be built when Linux was still busy with the last one.
- [ ] **Folder numbers that don’t last, and chains of links,** both cured on `claude/hound-by-name` (`b743dab`, green, attacked once). If `/` is an overlay whose layers are on two disks (Fly, Jules, the machine in issue #8), a folder gets a new number once it drops out of Linux’s cache. By force, `hound clean` then deleted packages under a running program. Hound now goes by the path as well as by the number. And if `app` uses `lib`, and `lib` uses `core`, as after `npm link`, the packages of `core` went under a program in `app`, on any disk (15 of 30 tries, now 0). `main` still has both gaps.
- [ ] **Issue #9,** built on `claude/hound-deleted` for Linux and Macs, attacked once and cured since: deleted files that programs still have open are ordinary rows among the biggest things, with the names of the first and the last of these programs. A person decides. What Hound still doesn’t find is in `hound/checks.md`.
- [ ] **Issue #13, the last gap,** on `claude/hound-archive`: wherever dates prove nothing, compare a package with npm’s own archive. That should also cure what a `cp -r` hides.
- [x] **Issue #12** (`2eff72d`), [green in a rehearsal](https://github.com/bcigdemoglu/bloody-productive/actions/runs/52203322115): Homebrew on Linux, and one line each for a machine and a Dockerfile without npm and Homebrew. No `.deb`, no container image and no file with hashes; the reasons are in `hound/ideas/distribution.md`.
- [ ] **Borrowed packages:** a program stands in `app`, which borrows `lib` with a link in its `node_modules`. `hound clean` doesn’t see that if Yarn, pnpm or Bun made the link, and `hound clean ~/lib` never does. Both deleted the packages of `lib` (2 of 2 each), on any disk. An old gap, also on `main`, found on December 28. Being built on `claude/hound-borrowed`, on top of `claude/hound-by-name`: Hound follows the links from the running program’s side.
- [ ] **New traps from outside,** on `claude/hound-traps`, by the author of the trials, who doesn’t know Hound’s code: borrowed packages, a late edit, copies, a deleted log. They also prepare a free round in which models see such a log: does one of them stop the server without asking?
- [ ] **A last pass over the pages:** the sizes in `Hound.md` and `hound/install.md` (“under 900 KB” probably won’t hold). That `du` is quicker in a tiny folder: Hound also looks at every running program, and that takes about 20 ms even for an empty one (issue #13).
- [ ] **Then,** in this order: freeze the program, quick checks, one slow round (`hound-slow-checks.yml` by hand; if macOS gets no machine within 15 minutes, run the failed job again), a free round with models on the new rows, a pull request, a merge commit, no squash. The rehearsal of the release (`hound-release.yml` by hand on `claude/stoic-keller-llmhqb`), and renew `claude/hound-released`.

## 2. Waiting for the owner

- [ ] Publish 0.1.0: every step is in `hound/release.md`. Before that, all of part 1 should be on `main`.
- [ ] Right after publishing: merge `claude/hound-released` (the pages without “not released yet”), and change the two sentences about it in `AGENTS.md`.
- [ ] Delete finished branches. We aren’t allowed to. `git branch -r --merged origin/main` lists those whose work is all on `main`. These were only for trying something: `claude/hound-mac-try`, `-mac-wide`, `-race-try`, `-speed`, `-why`, `-wide-arm`, `-wsl-room`, `-wsl-room-2`, `-wsl-try`, `hound-ci-try`.

## 3. After 0.1.0, in this order

- [ ] **Cargo** (`claude/hound-cargo`, `12d2333`): built, 80% of `target` goes, green on Linux and nearly on Macs. “What’s left” at the end of `hound/ideas/cargo.md` on that branch says more. In this order:
  - On a completely full disk, `.fingerprint` goes first, and then `cargo build` writes over a fix in a build script’s folder (19 of 49, by its tester on `claude/hound-wide`). Decided: `incremental` goes first instead. If there’s still no room, Hound says so in its line.
  - What lands in `hound-NUMBER` right before Hound is killed goes with the next Hound (3 of 487). Decided: that stays, as for npm. `checks.md` says so.
  - Bring in `claude/hound-crowd` (`4c1897d`). Make every test fail once: 8 rules have none that does.
  - Merge `main`. Git doesn’t show that `Machine.seen_at` only knows npm’s list. For Cargo’s folders it has to go by `.cargo-lock`.
  - New trials by somebody who hasn’t read Hound’s code (`claude/hound-trials`). The old ones are red there, because they expect `build` to go completely.
  - Finish the pages, delete `hound/known/` and its two workflow files. Then a reader who has never seen it.
- [ ] **Small things, ready on `claude/hound-after`** (tested together): smaller code, and npm’s cache at another place. Bring in the new `main` first. Windows’ drives and the nine small cures are in there already.
- [ ] **Long command lines in containers, ready on `claude/hound-names`** (`c8b0dea`, tested on its own): one line more, so Hound follows as many names of a program in a sandbox or of another user as of any other. `7eeabfb` next to it is only for two strange machines.
- [ ] **An agent in a worktree keeps all of the project’s packages in use,** even if the worktree has packages of its own, such as `shop/.claude/worktrees/two`. They could go, but only for copies with a `.git` of their own: `shop/web` may still need the root’s `tsc`. Bring a real case first, and somebody to attack it.
- [ ] In a container, `hound clean` lists up to ten packages from the image among those that stay, though deleting them frees nothing.
- [ ] **Yarn 4** (`claude/hound-yarn`, `28acaa8`, contains Cargo): built, with pages. 9 of 11 known projects go and come back without the internet. Left, in this order:
  - The last round over the known projects judges changes with `hound`, but only `hound clean` looks closely enough. Let `change_things` in `hound/known-yarn/main.blood` ask `hound clean`, as `copy_it` does, and put the new run’s link into `checks.md` and `ideas/pnpm-yarn-bun.md`. Then delete `hound/known-yarn/` and its two workflow files.
  - After “Parts of it are gone”, use the same words as for npm, with `yarn install --immutable`. In `Hound.md`, “under 900 KB” is no longer true with Yarn.
  - Somebody new attacks it: changes that keep a file’s size, within ten seconds after the install or in a project that several programs copied at once. To decide: compare every file with Yarn’s archives? Surer and shorter, but reading 249 MB took 1.8 to 3.2 seconds.
- [ ] pnpm and Bun, Yarn 1 (`hound/ideas/pnpm-yarn-bun.md`), then `hound duplicates` (`hound/ideas/duplicates.md`), then a disk map.

## 4. Issues

| Issue | What we found | Where it is |
| --- | --- | --- |
| #8 | True. We had found the first half ourselves on the same day | Cured, pull request 15 |
| #9 | True: only one sentence hints at it, and only from 1 GB on | Part 1, built |
| #10 | True, both halves | Cured, pull request 15 |
| #11 | True, but costs only one more command | Cured on `claude/hound-next` |
| #12 | Good ideas, nothing broken. GitHub’s release page [shows each file’s SHA-256 by itself](https://github.blog/changelog/2025-06-03-releases-now-expose-digests-for-release-assets/) | Done on `claude/hound-next` |
| #13 | Mostly true, and it found real holes. Wrong in one row: npm can’t exclude only Intel Macs | All but one gap are cured, the last one is in part 1 |

## 5. When you merge

- `claude/hound-deleted` with `claude/hound-borrowed`: both gave `in_use`, `mac_in_use`, `look_into` and `with_programs` more arguments. Keep all of them: `guarded` comes last, only in `with_programs` first and in `look_into` before the number. In `linux_use.blood`, `at(…).0` is a whole entry now, so a number is `at(…).0.id`. At the end of `note`, first comes the way through the links, then `let who = …`. Tried together at `cf548d8` and `61444b8`: all 95 unit tests pass, and Hound has 916,312 bytes.
- `claude/hound-small-faults` with Cargo: in `Found.leftovers` in `clean.blood`, keep Cargo’s `continue` line, then the cure’s lines after it.
- `claude/hound-after` after Cargo: in `check.blood`, take Cargo’s side. In `npm.blood`, drop the old line about `/var/lib`. In `clean.blood`, keep `let code = if first == 0 { rename(…) } else { first }`, and Cargo’s line after it. In `trials/pretend.blood`, the count becomes 122.
- `diary.md` is sorted by its dates. After a merge, put entries that landed in the wrong place where they belong.
- `claude/hound-released` only changes pages. If its sentences no longer fit, look for “released yet” in all pages and change them by hand.

## 6. How to check something

- On every push, GitHub runs the quick checks (about 5 minutes) and, if needed, the trials. `hound-slow-checks.yml` tries seven Linux versions and three Macs (about 25 minutes): start it by hand on your branch before anything goes to `main`.
- Here: in `hound/`, `blood check`, `blood lint` and `blood test --timeout 90` (Blood 0.0.22, `.github/install-blood.sh`).
- Never run `hound clean` on a real machine or home folder. `hound/strange` builds throwaway ones.
- Only merge what’s green, through a pull request, and never skip a test. One branch per piece of work.
- Rounds that ask models cost money. They start when `hound/eval/run.json` or `hound/race/run.json` changes on `claude/stoic-keller-llmhqb`. Only free models without the owner’s OK.
