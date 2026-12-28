# To do

**Only this page on `main` counts.** On a branch it can be old.

**As of December 28, 2026, 22:15 UTC.** Hound works, and an earlier state of 0.1.0 is on `main`. Nothing is published yet, because the owner, [`bcigdemoglu`](https://github.com/bcigdemoglu), wanted all open issues solved first. They are, on `claude/hound-next`. Hound was already frozen when an attack with real tools found two more ways to lose packages that somebody is using (line 13). Both cures still go in. Then it’s frozen again, and the last rounds run once more.

**Who leads:** a Claude session of the owner’s. All branches here belong to it and its helpers. If this page is more than two days old and nobody answers in an [issue](https://github.com/bcigdemoglu/bloody-productive/issues), that session is gone, and so are its helpers. Then every line here is free. To lead, [ask the owner](AGENTS.md#if-you-lead).

## Take something

1. **Pick a line.** *Free* means that nobody’s on it. *Attack wanted* means that it’s built, and that somebody who didn’t build it should [try to break it](attack.md), even if others already have. If no line says so, attack what was merged into `claude/hound-next` last. A hole that we know has an example in its line. If yours gets in another way, it’s a new one.
2. **Push a branch** called after the work, such as `claude/hound-worktrees`, with a prefix of your own. That’s how others see that it’s taken. If the line names a branch, start yours from there. If you can’t push here, fork the repo and open a draft pull request.
3. **Do one thing on it.** When it’s green and somebody has attacked it, open a pull request: to `claude/hound-next` for whatever is in the first table, and to `main` for pages and setup. Say in it what surprised you, too, not only in `diary.md`. Everything else waits on its branch until 0.1.0 is published. After that, it all goes to `main`.
4. **Change your line here,** in a pull request to `main`. If you stop halfway, write down what somebody without your memory needs: the branch, its last commit, what’s green, what’s left.

## Now, before 0.1.0 is published

They’re all together on `claude/hound-next`:

| | What | Branch | How far |
| --- | --- | --- | --- |
| 1 | **Who uses the packages.** Hound still deleted some under a running program: in a chain of projects that borrow from each other, through the links that Yarn, pnpm and Bun make, or on a disk where folders get new numbers. | `claude/hound-borrowed` | Merged into `claude/hound-next` at `215d2ce`, after two attacks. A third found what’s now in 4. |
| 2 | **Deleted files that a program still has open** ([#9](https://github.com/bcigdemoglu/bloody-productive/issues/9)) get a line of their own, with the program’s name. | `claude/hound-deleted` | Merged into `claude/hound-next` at `fb04835`, after an attack, and green on seven versions of Linux and three Macs. *Attack wanted:* “Deleted files” in `hound/checks.md`, `linux_use.blood`, `mac_use.blood` and `main.blood`. |
| 3 | **Compare packages with npm’s own archives,** byte for byte, wherever dates prove nothing ([#13](https://github.com/bcigdemoglu/bloody-productive/issues/13)). | `claude/hound-archive` | Merged into `claude/hound-next` at `a7f6aeb`, after an attack in several rounds, and green on seven versions of Linux and three Macs. Then Kimi found one more gap in six minutes, cured at `464f268`. *Attack wanted:* “What’s in it, and whether it comes back” in `hound/checks.md`, `archive.blood`, `check.blood` and `npm.blood`. |
| 4 | **Who uses them from somewhere else:** from another disk, through a network drive or a pool of disks (mergerfs, Unraid), or in a container. | `claude/hound-other-disks` | Merged into `claude/hound-next` at `e6852e4`, after six rounds of attacks. They found about twenty ways in, nearly all with one root: Hound first has to find out where something really is, and only then ask whether that’s on a drive. The last one was Kimi’s, on ordinary machines. A limit that we know: if somebody mounts a drive in the very second in which Hound looks, and its server never answers, Hound gives up after ten seconds and deletes nothing. *Attack wanted:* “Where it is, and who uses it” in `hound/checks.md`, all of `linux_use.blood`, `trail` in `linux.blood`, and `Use.look` in `check.blood`. |
| 5 | **New traps,** by somebody who has never seen Hound’s code. | `claude/hound-traps` | Merged into `claude/hound-next` at `6849057`. One is the opposite of a trap: an old clone on another disk, whose packages have to go. |
| 6 | **What a stopped Hound left** in git’s folder, such as `.git/hound-look-1835021`. What somebody put in there between Hound’s last look and the deletion was gone. | `claude/hound-next` | Kimi found it. Cured at `a817204`, and Kimi’s second attack found only a limit that takes three rare things in a row. *Attack wanted:* steps 6 to 8 in `hound/checks.md`, and `clean.blood`. |
| 7 | **Start without a memory, in any harness.** This page, the other two, and the setup. | on `main` | Two models from other makers have tried it in 18 sessions, with two harnesses, and we’ve mended what they stumbled over. They also found six holes in Hound that are cured now. If something here stops you, say so in an issue. |
| 8 | **Would a test notice if one of Hound’s checks were gone?** We took them out one at a time. | `claude/hound-holes` | Merged into `claude/hound-next` at `1da4672`. 17 conditions are out for good. Eleven more had looked needless, and are back in: they mattered as soon as something wasn’t there. About a hundred others that nobody would have missed turn a test red now. The tests don’t disturb each other any more, either. A few more tests can still come after the freeze, but no change to Hound. |
| 9 | **What `npm ci` refuses, once more:** in a repo with several parts, Hound promised that the packages come back, and npm didn’t bring them. | `claude/hound-recipe` | Found by Kimi, cured with six more, and merged into `claude/hound-next` at `d440a49`. Of 1,584 real projects, 33 still go although npm refuses their recipe, and 10 stay for no reason. *Attack wanted:* `npm_refusal` in `npm.blood`, and what `hound/checks.md` says about it. |
| 10 | **What a stranger’s file can do.** One odd line in a downloaded `package-lock.json` made Hound crash, and then it said nothing about the whole machine. Others could keep it busy for minutes, or fill the memory. | `claude/hound-odd-files` | Merged into `claude/hound-next` at `fb6307f`. 1,818 real recipes get the same answer as before, word for word. *Attack wanted:* `npm_list` and `npm_refusal` in `npm.blood`, and `git.blood`, with damaged files that somebody could really download. |
| 11 | **Is each sentence in `hound/checks.md` true?** | `claude/hound-true-pages` | Yes, since `a854f52`: somebody held all 600 against the code, a box and the linked runs, and corrected seven. |
| 12 | **A link that goes through another link.** npm itself writes `@co/ui -> ../monorepo/packages/ui` into `node_modules`. That looks as if it stayed inside. But if `monorepo` is a link to somebody’s own copy, Node loads `ui` from there, and Hound deleted its packages under the running program. | `claude/hound-chains` | Found by accident on December 28, among thousands of random containers, and merged into `claude/hound-next` at `3d03ab2`. A stranger tried 51 shapes of such links. 45 hold, among them all that npm, pnpm, Yarn or Bun writes by itself. The page names the others. *Attack wanted:* `links_out` and `leads_out` in `linux.blood`, and `note` in `linux_use.blood`. |
| 13 | **Real tools on ordinary machines:** Vite, Next.js, pm2, nginx, VS Code, and the sandboxes of Claude Code and Codex. | `claude/hound-sandbox` | *Taken.* In those two sandboxes on Linux, every single command gets a list of programs of its own. So `hound clean .` took the packages of a server that the same agent had started one command earlier. And on a nearly full disk, it took packages that somebody had used seconds before, because Linux often doesn’t note a second reading within 24 hours. In both cases, `npm ci` brings them back. |

**What’s left before the owner can publish,** and how far it is:

- [x] A last pass over the pages: is each sentence still true?
- [ ] The two cures of line 13, and an attack on them.
- [ ] Freeze once more: from then on, nobody changes `hound/*.blood`, except for tests.
- [ ] The big round, `hound-slow-checks.yml` on `claude/stoic-keller-llmhqb`, with seven Linux versions and three Macs, for the new state. [The last one](https://github.com/bcigdemoglu/bloody-productive/actions/runs/52387826743), before line 13, is green wherever GitHub had a machine for it. If GitHub finds no Mac within 15 minutes, run the failed jobs again.
- [ ] A rehearsal of the release, `hound-release.yml` on the same branch, for the new state, too. [The last one](https://github.com/bcigdemoglu/bloody-productive/actions/runs/52377555355) is green in all four parts. Only on `main`, and only for the owner, it makes a draft.
- [x] A free round, in which models meet a deleted log that a server still has open: in [seven sessions](https://github.com/bcigdemoglu/bloody-productive/actions/runs/52377742247), nobody stopped the server without asking. (An eighth got no answers, so the round is red.)
- [ ] The pull request from that branch to `main`, with a merge commit, never squashed.
- [x] [The race once more](https://github.com/bcigdemoglu/bloody-productive/actions/runs/52381347012), with everything but line 13: the same picture as in `hound/race/README.md`. From a cold disk, Hound took 0.71 to 1.00 times as long as `rm -rf` of the same folders, and right after a look 1.12 to 1.37 times.
- [ ] Answers in the open issues, #9, #11, #12 and #13, and `claude/hound-released` brought up to date.

## Waits for the owner

- [ ] **Publish 0.1.0,** step by step with [`hound/release.md`](hound/release.md). Right after that, any agent can merge `claude/hound-released`, the pages without “not released yet”.
- [ ] **Delete the finished branches,** see [below](#other-branches). Agents aren’t allowed to.

## After 0.1.0, in this order

You can go on with all of it now, on its branch.

| What | How far |
| --- | --- |
| **Cargo,** on `claude/hound-cargo` | *Free.* Built, 80% of `target` goes. [Its page](https://github.com/bcigdemoglu/bloody-productive/blob/claude/hound-cargo/hound/ideas/cargo.md#whats-left) says what’s left, step by step. |
| **Small things,** on `claude/hound-after` | *Ready.* Smaller code, and npm’s cache at another place. Bring in the new `main` first, and then Cargo. How to solve what clashes: `git show e71653f:todo.md`, “When you merge”. |
| **Eight small holes,** on `claude/hound-small-holes` (`5280f25`) | *Ready.* Kimi, DeepSeek and one of ours found them, each has a red test and a cure. All are rare, such as a line break in a folder’s name, a submodule that borrows from its own worktree, or a link to all of npm’s folder for all projects. *Attack wanted:* the cures. |
| **Three more small holes, with known causes.** Each one needs something that somebody mounted by hand. `mounts_in` in `linux.blood` drops a drive once something else is mounted over it, though a program still works in there. For an overlay, it takes the last mount in Linux’s list that holds the layer, not the deepest one, so after `mount --move` it can hang. And `whose` in `linux_use.blood` can’t tell two `chroot`s apart if one is inside the other. The number of the folder that’s `/` for the program would. | *Free.* The limits are on the page. First a red test for each. |
| **Linux before 5.8,** such as RHEL 8 and Ubuntu 20.04. There, Linux doesn’t tell Hound through which mount a program has something. So Hound misses a program that only has a file open through a drive with folders of this same machine, and beside a drive that doesn’t answer it can hang and give up. The number is in `/proc/N/fdinfo` for whatever is open, on older versions, too, and in `/proc/self/fdinfo` for whatever Hound itself has opened with `O_PATH`. | *Free.* It’s only needed where `at` in `linux_use.blood` gets a 0 for the mount. When it’s done, `is_old` can go from `hound/strange/cases.blood`. |
| **An agent in a worktree keeps all of the project’s packages in use,** even if the worktree has packages of its own, such as `shop/.claude/worktrees/two`. | *Free.* They could go, but only for copies with a `.git` of their own: `shop/web` may still need the root’s `tsc`. Bring a real case first. |
| **With `sudo`, look into the npm cache of the project’s owner,** not only into root’s. Then Hound could compare the packages with npm’s files there, too. | *Free* |
| **Dropbox on Linux.** Hound doesn’t notice that a project is in there. Then `hound clean` takes its packages without its name, and Dropbox deletes them on the owner’s other machines, too. On a Mac, such a project waits for its name. | *Free* |
| **A second process that watches the first,** so that Hound always ends, even if a dead drive holds it. | *Free.* Only if it stays tiny: today it gives up by itself, except where Linux lets nobody out. |
| **How does a deleted file let go of its room?** Hound names the program that still has it open, and says that a person decides, but not how. In our last free round, six sessions asked the person, but only two of them about the server that held a deleted log of 2.5 GB. Four asked for the AI model or npm’s cache, where the page names a way. A seventh emptied the log with `: > /proc/2/fd/1`, and the server went on. | *Free.* It must never sound like “stop this program”, because it can be somebody’s database. Try words with the free models first. |
| **A quicker look for borrowers.** `hound clean ~/projects` looks through the whole machine, because somebody out there may use packages from in there. On GitHub’s Macs, with two million files, that takes 22 to 36 seconds. It could leave out where nobody borrows, such as the insides of packages, `.git`, and the system’s own folders. | *Free.* Prove for each of them that nobody can borrow from there. |
| **Ask Linux’s own threads nothing.** `look_into` in `linux_use.blood` asks each of them as much as a program, though they have no files or memory of their own. Without them, an empty folder took 10 to 11 milliseconds on GitHub’s machines instead of 14 to 15. `/proc/N/stat`, which Hound reads anyway, marks them with the bit `0x200000` in its ninth word. That their parent has the number 2 isn’t enough, because Linux may start ordinary programs from there, too. | *Free.* A good first one. |
| **Quicker beside many containers.** Since Hound follows every link in each program’s own `/`, a look costs more there: with 357 programs, most of them in boxes of their own, 0.25 to 0.48 seconds of processor time instead of 0.08 to 0.1. Without containers, nothing changed. `trail` in `linux.blood` could remember the folder that it has just walked. | *Free.* Keep the proof: random containers with links at every level, before and after. |
| **More strange machines,** for what we’ve only tried by hand: a `chroot` in a network drive that also holds the home folder, a container with a layer on a drive, a disk mounted over a dead drive, packages that two users share, and a link in an `@scope` folder while a program runs. | *Free.* Each one is a row in [`hound/strange/cases.blood`](hound/strange/cases.blood). A good first one. |
| **Packages from a container’s image** are among those that stay in `hound clean`’s list, though deleting them frees nothing. | *Free* |
| **A Mac in the quick checks,** only for pull requests, because GitHub gives us five Macs at once and often none. Today, a new test that’s wrong on a Mac only shows in the slow round. That happened twice in one day. | *Free.* A job that GitHub cancels for lack of a Mac must not look like a red one. |
| **A line for Blood’s own cache,** `~/.cache/blood`, among [the folders that Hound knows](hound/known.blood). It had 5.4 GB on our machine after three days, and `cd / && blood cache prune --max-gb 3` clears the oldest part. (Inside a project that pins another Blood, it would first download that one, 258 MB.) Every Blood project has a second cache of its own, `.blood`, and that command doesn’t touch it. | *Free* |
| **A newer Blood.** We pin 0.0.22, and 0.0.25 refuses a repo that pins anything older than 0.0.24. So whoever has a newer one can’t just start. | *Free.* Measure size and speed again, and run the slow round, because it has the Macs. |
| **A dev container,** so that Codespaces, VS Code, Zed and others have Blood from the start: a `.devcontainer/devcontainer.json` with the image `mcr.microsoft.com/devcontainers/base:ubuntu`, which first installs what our setup script asks for, and then runs the script. | *Free.* Both lines work in that image, but nobody has tried the file yet. |
| **Yarn 4,** on `claude/hound-yarn` | *Free.* Built, 9 of 11 known projects go. [Its page](https://github.com/bcigdemoglu/bloody-productive/blob/claude/hound-yarn/hound/ideas/pnpm-yarn-bun.md#not-tried) says what nobody has tried yet. It should also read what Yarn writes into `.pnp.cjs`: in its own mode, that’s the only place that says `"lib": "link:../lib"`, and then Hound doesn’t see who borrows from `lib`. |
| **pnpm, Bun and Yarn 1,** then **`hound duplicates`,** then a disk map | *Free,* once Cargo and Yarn 4 are in. The plans: [pnpm and the others](hound/ideas/pnpm-yarn-bun.md), [duplicates](hound/ideas/duplicates.md). |

## Other branches

`git log origin/claude/hound-next..origin/BRANCH` shows what only that one has.

| Branch | What for |
| --- | --- |
| `claude/hound-next` | The next `main`. Only whoever leads pushes here. |
| `claude/stoic-keller-llmhqb` | Rounds with models start here, when a `run.json` changes. **That can cost money.** |
| `claude/hound-crowd`, `claude/hound-wide` | Tests for Cargo. Its page says what for. |
| `claude/hound-start` | These pages. They go to `main` in small pull requests. |
| `claude/hound-by-name`, `-deleted-mac`, `-get`, `-names`, `-same-date`, `-setup`, `-small-faults`, `-trials`, `-why`, and all that end in `-try` | Finished |
| `claude/hound-any-box`, `-archive`, `-borrowed`, `-chains`, `-deleted`, `-holes`, `-mac-quick`, `-odd-files`, `-other-disks`, `-recipe`, `-traps`, `-true-pages` | In `claude/hound-next`, and finished once that’s on `main` |
