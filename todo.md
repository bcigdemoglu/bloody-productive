# What’s being done, and what’s left

For whoever takes over: one line per piece of work, the most urgent first. The newest version is always on the branch `claude/hound-next` (`git show origin/claude/hound-next:todo.md`). Whoever finishes, starts or drops something changes its line. Read `AGENTS.md` and `diary.md` first.

**As of December 26, 2026, 22:49 UTC.** Hound 0.1.0 is built and tested, but nothing is published. Only the owner publishes, makes accounts or allows money to be spent.

## 1. Now: the last changes for 0.1.0, on `claude/hound-next`

What goes in: only what loses something, breaks what a page promises, or sends somebody the wrong way. Everything else waits for the next version.

- [x] Words, pages and commands that can be followed to the letter. Services’ folders in `/var/lib` under other names. Folders of another system (OrbStack). Workspaces.
- [x] **Issue #8, first half:** where `/` is an overlay, its layer can be seen a second time (Fly, Jules, AgentCore, and exactly the machine in the issue). Cured up to `5427711`, with a strange machine for each. Docker and BuildKit without root, Docker on a Synology, and disks that a cluster shares are in there, too.
- [x] **Issue #8, second half:** what came with the image counted as if it could be freed. If `/` is an overlay, whatever is older than that gets left out now, and `hound` says so.
- [x] A hole in that: `hound clean` didn’t see a link in a project from the image any more, as after `npm link`, and deleted the packages behind it under a running server. Now only `hound` leaves out the image, and `hound clean` goes through everything.
- [x] **Issue #10:** programs that have only mapped a file, and a place with a broken name in the mount list.
- [x] A tool that was started with its path, and that has only a link to another project’s packages: `hound clean` on that project deleted them under it.
- [x] A program in a container that names its script by its whole path, such as `node /app/server.js`: Hound only looked for that in its own `/`. It didn’t see it if the container got a folder further up.
- [x] **Issue #13, a hole:** if somebody had changed `package.json` but not `package-lock.json`, `npm ci` failed, but Hound still deleted. Now such a project waits, and Hound says that `npm install` fixes it. Tried on 785 projects from GitHub: 14 rightly wait, 2 for no reason.
- [x] **Issue #13, our words:** corrected, row by row (`e965541`).
- [x] **The race has a fair row,** `rm -rf` on exactly the folders that Hound deletes: 6.8 seconds from a cold disk, Hound 6.0. Right after a look, it’s 2.9 and 3.5. That’s the middle of two races on twelve machines (runs 51997880520 and 52011781383).
- [x] Issue #11, one word: Hound knows `/opt/ms-playwright` now, and `/opt/pw-browsers`, too, both with Playwright’s command.
- [ ] **Frozen at `2d5f0e7`.** Nothing new goes in any more, unless somebody loses work or Hound says that nobody uses something, and somebody does. A second pair of eyes has checked `11db1bb`: it holds. After that, only the test machines changed (`fc8a695`). The slow round 52010813023 is green on seven Linux versions, macOS 15 and 27; macOS 26 is still waiting for a machine.
- [x] A riddle in the first try of that round, on Linux 4.19: `hound clean` in a container left packages alone for no reason. Two projects had the same date down to the last digit, and if one of them is mounted on its own from an overlay, `seen_at` in `check.blood` takes the other one for it. Nothing gets lost, but about 1 in 50 trials is red for nothing. Cured on `claude/hound-same-date`: only what’s on another disk can be the same, because Linux gives every overlay a disk number of its own.
- [ ] **Folder numbers that don’t last:** if `/` is an overlay whose layers are on two disks (Fly, Jules, the machine in issue #8), a folder gets a new number once it drops out of Linux’s cache. By force, `hound clean` then deleted packages that another project used through a link to one of them (1 in 340 cleanings, up to 32 in 300). All other ways held, if the program was there before Hound. Being cured on `claude/hound-by-name`: go by the path as well as by the number, and either one is enough. `main` has the same gap. **It has to be closed before anybody publishes.**
- [ ] **Pull request 15** brings all that to `main`, with a merge commit, no squash, once macOS 26 is green. The two cures above come right after it, in a pull request of their own. Then the rehearsal of the release (`hound-release.yml` by hand on `claude/stoic-keller-llmhqb`), then renew `claude/hound-released`. If macOS gets no machine within 15 minutes, run the failed job again.

## 2. Waiting for the owner

- [ ] Publish 0.1.0: every step is in `hound/release.md`. Before that, all of part 1 should be on `main`.
- [ ] Right after publishing: merge `claude/hound-released` (the pages without “not released yet”), and change the two sentences about it in `AGENTS.md`.
- [ ] Delete finished branches. We aren’t allowed to. `git branch -r --merged origin/main` lists those whose work is all on `main`. These were only for trying something: `claude/hound-mac-try`, `-mac-wide`, `-race-try`, `-speed`, `-wide-arm`, `-wsl-room`, `-wsl-room-2`, `-wsl-try`, `hound-ci-try`.

## 3. After 0.1.0, in this order

- [ ] **Cargo** (`claude/hound-cargo`, `12d2333`): built, 80% of `target` goes, green on Linux and nearly on Macs. “What’s left” at the end of `hound/ideas/cargo.md` on that branch says more. In this order:
  - On a completely full disk, `.fingerprint` goes first, and then `cargo build` writes over a fix in a build script’s folder (19 of 49, by its tester on `claude/hound-wide`). Decided: `incremental` goes first instead. If there’s still no room, Hound says so in its line.
  - What lands in `hound-NUMBER` right before Hound is killed goes with the next Hound (3 of 487). Decided: that stays, as for npm. `checks.md` says so.
  - Bring in `claude/hound-crowd` (`4c1897d`). Make every test fail once: 8 rules have none that does.
  - Merge `main`. Git doesn’t show that `Machine.seen_at` only knows npm’s list. For Cargo’s folders it has to go by `.cargo-lock`.
  - New trials by somebody who hasn’t read Hound’s code (`claude/hound-trials`). The old ones are red there, because they expect `build` to go completely.
  - Finish the pages, delete `hound/known/` and its two workflow files. Then a reader who has never seen it.
- [ ] **Small things, ready on `claude/hound-after`** (tested together): smaller code, Windows’ drives in WSL 2, npm’s cache at another place. Bring in `claude/hound-small-faults` (nine small cures) and the new `main` first.
- [ ] **Long command lines in containers, ready on `claude/hound-names`** (`c8b0dea`, tested on its own): one line more, so Hound follows as many names of a program in a sandbox or of another user as of any other. `7eeabfb` next to it is only for two strange machines.
- [ ] In a container, `hound clean` lists up to ten packages from the image among those that stay, though deleting them frees nothing.
- [ ] **Deleted files that a program still has open** (issue #9): show them with the program and their size.
- [ ] **“Look closer” leads into caches that say nothing** (issue #11), such as npm’s: cured on `claude/hound-small-faults`, not on `main` yet.
- [ ] **Yarn 4** (`claude/hound-yarn`, `28acaa8`, contains Cargo): built, with pages. 9 of 11 known projects go and come back without the internet. Left, in this order:
  - The last round over the known projects judges changes with `hound`, but only `hound clean` looks closely enough. Let `change_things` in `hound/known-yarn/main.blood` ask `hound clean`, as `copy_it` does, and put the new run’s link into `checks.md` and `ideas/pnpm-yarn-bun.md`. Then delete `hound/known-yarn/` and its two workflow files.
  - After “Parts of it are gone”, use the same words as for npm, with `yarn install --immutable`. In `Hound.md`, “under 900 KB” is no longer true with Yarn.
  - Somebody new attacks it: changes that keep a file’s size, within ten seconds after the install or in a project that several programs copied at once. To decide: compare every file with Yarn’s archives? Surer and shorter, but reading 249 MB took 1.8 to 3.2 seconds.
- [ ] npm: an edit within ten minutes after its package was installed can get lost if another `npm install` follows (issue #13). The sure cure is comparing with npm’s archive.
- [ ] npm: a change that was made before the project was copied with `cp -r`. Yarn’s part has a trick for it.
- [ ] Homebrew on Linux, `.deb` files and a container image (issue #12): see `hound/ideas/distribution.md`.
- [ ] pnpm and Bun, Yarn 1 (`hound/ideas/pnpm-yarn-bun.md`), then `hound duplicates` (`hound/ideas/duplicates.md`), then a disk map.

## 4. Issues

| Issue | What we found | Where it is |
| --- | --- | --- |
| #8 | True. We had found the first half ourselves on the same day | Part 1 |
| #9 | True: only one sentence hints at it, and only from 1 GB on | Part 3 |
| #10 | True, both halves | Cured, part 1 |
| #11 | True, but costs only one more command | The one word is in, the rest is ready on `claude/hound-small-faults` |
| #12 | Good ideas, nothing broken. GitHub’s release page shows each file’s SHA-256 by itself | Part 3 |
| #13 | Mostly true, and it found a real hole. Wrong in one row: npm can’t exclude only Intel Macs | Part 1 |

## 5. When you merge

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
