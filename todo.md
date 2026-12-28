# To do

One line for each piece of work. **Only this page on `main` counts,** a copy on a branch can be old.

**As of December 28, 2026, 04:59 UTC.** Hound 0.1.0 is on `main`, built and tested. The owner wants all open issues solved before it goes out, and that’s going on right now. Nothing is published, and only the owner publishes, makes accounts or allows money to be spent.

## Take something

1. **Pick a line.** *Free* means that nobody’s on it. *Attack wanted* means that it’s built, and that somebody else should now [try to break it](attack.md). More than one attacker is welcome, best from another maker.
2. **Push a branch** called after the work, such as `hound-yarn-words`. That’s how others see that it’s taken. If you can’t push here, fork the repo and open a draft pull request.
3. **Do one thing on it.** When it’s green and attacked, open a pull request to `main` that also changes its line here.
4. **If you stop halfway,** leave a line that somebody without your memory can go on from: the branch, its last commit, what’s green, what’s left.

If a branch hasn’t moved for two days, and its line doesn’t say what it’s waiting for, its agent is probably gone. Take it over. To reach whoever leads right now, open an [issue](https://github.com/bcigdemoglu/bloody-productive/issues).

## Now, for 0.1.0

Each piece is on a branch of its own. They come together on `claude/hound-next`, and from there to `main`.

| What | Branch | How far |
| --- | --- | --- |
| **Who uses the packages.** Some still went under a running program: in a chain of projects that borrow from each other, through the links that Yarn, pnpm and Bun make, or on a disk where the numbers of folders don’t last. | `claude/hound-borrowed` | Built, green. The first attackers found six holes, and all are closed. *Attack wanted* |
| **Deleted files that a program still has open** ([#9](https://github.com/bcigdemoglu/bloody-productive/issues/9)) get a line of their own, with the program’s name. | `claude/hound-deleted` | Built. An attacker found files that counted twice and wrong paths. The cure is being built. |
| **Compare packages with npm’s own archives,** byte for byte, wherever dates prove nothing ([#13](https://github.com/bcigdemoglu/bloody-productive/issues/13)). | `claude/hound-archive` | Built, being attacked. *Attack wanted* |
| **Traps for all three,** by somebody who has never seen Hound’s code. | `claude/hound-traps` | Done. They stay red until the three above are in. |
| **Set yourself up in any harness,** and this page. | `claude/hound-setup`, `claude/hound-start` | Being built |

**Then, in this order,** by whoever leads: a last pass over the pages (the size in `Hound.md`). Freeze the program. Quick checks, seven Linux versions, three Macs, and a free round with models on the new rows. A pull request with a merge commit, no squash. A rehearsal of the release. Answers in the issues. The new pages for release day, on `claude/hound-released`.

## Waits for the owner

- [ ] **Publish 0.1.0.** Every step is in [`hound/release.md`](hound/release.md). Before that, everything above should be on `main`.
- [ ] **Right after that,** merge `claude/hound-released`, the pages without “not released yet”, and change the two sentences about it in `AGENTS.md`.
- [ ] **Delete branches that are done.** Agents aren’t allowed to. They’re listed [below](#branches).

## After 0.1.0, in this order

All of this can be prepared on its branch right now, but nothing of it goes to `main` before 0.1.0 is out.

- [ ] **Cargo** (`claude/hound-cargo`, `12d2333`). *Free.* Built, 80% of `target` goes, green on Linux and nearly on Macs. “What’s left” at the end of `hound/ideas/cargo.md` on that branch says more. In this order:
  - On a completely full disk, `.fingerprint` goes first, and then `cargo build` writes over a fix in a build script’s folder (19 of 49, by its attacker on `claude/hound-wide`). Decided: `incremental` goes first instead. If there’s still no room, Hound says so in its line.
  - What lands in `hound-NUMBER` right before Hound is killed goes with the next Hound (3 of 487). Decided: that stays, as for npm. `checks.md` says so.
  - Bring in `claude/hound-crowd` (`4c1897d`). Make every test fail once: 8 rules have none that does.
  - Merge `main`. Git doesn’t show that `Machine.seen_at` only knows npm’s list. For Cargo’s folders it has to go by `.cargo-lock`.
  - New trials by somebody who hasn’t read Hound’s code (`claude/hound-trials`). The old ones are red there, because they expect `build` to go completely.
  - Finish the pages, delete `hound/known/` and its two workflow files. Then a reader who has never seen it.
- [ ] **Small things** (`claude/hound-after`). *Ready.* Smaller code, and npm’s cache at another place. Bring in the new `main` first. Windows’ drives and the nine small cures are in there already.
- [ ] **Long command lines in containers** (`claude/hound-names`, `c8b0dea`). *Ready.* One line more, so Hound follows as many names of a program in a sandbox or of another user as of any other. `7eeabfb` next to it is only for two strange machines.
- [ ] **An agent in a worktree keeps all of the project’s packages in use,** even if the worktree has packages of its own, such as `shop/.claude/worktrees/two`. *Free.* They could go, but only for copies with a `.git` of their own: `shop/web` may still need the root’s `tsc`. Bring a real case first, and somebody to attack it.
- [ ] **In a container,** `hound clean` lists up to ten packages from the image among those that stay, though deleting them frees nothing. *Free.*
- [ ] **A line for Blood’s own cache,** `~/.cache/blood`, among the folders that Hound knows. *Free.* It had 5.4 GB on our machine after three days, and `blood cache prune --max-gb 3` clears the oldest part.
- [ ] **Yarn 4** (`claude/hound-yarn`, `28acaa8`, contains Cargo). *Free.* Built, with pages. 9 of 11 known projects go and come back without the internet. Left, in this order:
  - The last round over the known projects judges changes with `hound`, but only `hound clean` looks closely enough. Let `change_things` in `hound/known-yarn/main.blood` ask `hound clean`, as `copy_it` does, and put the new run’s link into `checks.md` and `ideas/pnpm-yarn-bun.md`. Then delete `hound/known-yarn/` and its two workflow files.
  - After “Parts of it are gone”, use the same words as for npm, with `yarn install --immutable`.
  - Somebody new attacks it: changes that keep a file’s size, within ten seconds after the install or in a project that several programs copied at once. To decide: compare every file with Yarn’s archives? Surer and shorter, but reading 249 MB took 1.8 to 3.2 seconds.
- [ ] **pnpm, Bun and Yarn 1** ([the plan](hound/ideas/pnpm-yarn-bun.md)), then **`hound duplicates`** ([the plan](hound/ideas/duplicates.md)), then a disk map. *Free,* once Cargo and Yarn 4 are in.

## Issues

| Issue | What we found | Where it is |
| --- | --- | --- |
| #8 | True. We had found the first half ourselves on the same day. | Cured, on `main` |
| #9 | True: only one sentence hints at it, and only from 1 GB on. | Being built, see above |
| #10 | True, both halves. | Cured, on `main` |
| #11 | True, but costs only one more command. | Cured on `claude/hound-next` |
| #12 | Good ideas, nothing broken. GitHub’s release page [shows each file’s SHA-256 by itself](https://github.blog/changelog/2025-06-03-releases-now-expose-digests-for-release-assets/). | Done on `claude/hound-next` |
| #13 | Mostly true, and it found real holes. Wrong in one row: npm can’t exclude only Intel Macs. | All but one gap are cured, the last one is above |

## Branches

All that aren’t above. `git log origin/main..origin/BRANCH` shows what only that one has.

| Branch | What for |
| --- | --- |
| `claude/hound-next` | The next `main`. Only whoever leads pushes here. |
| `claude/stoic-keller-llmhqb` | Starts what may only start there: rounds with models, and rehearsals of the release. **A push can cost money,** see `AGENTS.md`. |
| `claude/hound-crowd`, `claude/hound-wide`, `claude/hound-trials` | Belong to Cargo, see above. |
| `claude/hound-by-name`, `-get`, `-same-date`, `-small-faults`, `-why`, `-archive-try`, `-traps-try` | Done, can go. |

## When you merge

- `claude/hound-small-faults` with Cargo: in `Found.leftovers` in `clean.blood`, keep Cargo’s `continue` line, then the cure’s lines after it.
- `claude/hound-after` after Cargo: in `check.blood`, take Cargo’s side. In `npm.blood`, drop the old line about `/var/lib`. In `clean.blood`, keep `let code = if first == 0 { rename(…) } else { first }`, and Cargo’s line after it. In `trials/pretend.blood`, the count becomes 122.
- `diary.md` is sorted by its dates. After a merge, put entries that landed in the wrong place where they belong.
- `claude/hound-released` only changes pages. If its sentences no longer fit, look for “released yet” in all pages and change them by hand.
