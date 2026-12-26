# Cargo’s part of `target`

**Hound deletes most of four folders that Cargo makes. This is why it’s these four, and what we found out on the way.** What it checks before that is [on another page](../checks.md#whats-different-with-cargo). We tried all this on 25 and 26 December 2026 with Cargo 1.97, 1.99 and 1.101, on Linux and the last two on macOS 15.

## Why these four

They lie right beside a `.cargo-lock`, such as in `target/debug` or `target/<system>/release`:

| | Cargo up to 1.99 | Since 1.100 |
|---|---|---|
| Compiled packages | `deps/` | `build/<package>/<code>/out/` |
| Build scripts, compiled | `build/<package>-<code>/` | the same |
| What such a script writes when it runs. **This stays.** | `build/<package>-<code>/out/` | `build/<package>/<code>/out/`, with a `run/` beside it |
| Cargo’s notes | `.fingerprint/` | `build/<package>/<code>/fingerprint/` |
| The compiler’s notes about your own code | `incremental/` | `incremental/` |

After an update to 1.100, the old ones stay there, and nobody uses them. One project grew from 125 to 248 MB that way.

- **They’re most of `target`.** Hound took 80% of it in 12 known projects, 10 of 12.4 GB, from 60% (fd) to 91% (zoxide, hyperfine). 26 worktrees of one project took [105 GB](https://github.com/rust-lang/cargo/issues/16804).
- **All 12 came back without the internet,** as quickly as the first time: in 10 seconds (ripgrep) to 2 minutes (gitui). So did two new Tauri projects ([measured](https://github.com/bcigdemoglu/bloody-productive/actions/runs/51973181616)).
- **Each folder can go, stay or come back alone,** and so can any part of them. We tried every mix of missing folders, and 3,035 random mixes of missing files.
- **But not what a build script wrote.** With only a few of those files gone, Cargo believed its own notes that all was there. `cargo build` failed, and trying again didn’t help. So they stay, all of them. That’s 2% of `target` in those projects, but a third in fd, whose script compiles a library written in C.
- **And not in any order.** If `query-cache.bin` is gone from `incremental` and `dep-graph.bin` is still there, the compiler itself crashes at every build until somebody deletes that folder.

**Hound doesn’t look into Cargo’s cache.** Cargo needs its packages there even with a full `target`, so what could be built before can be built after. In 600 cases of random damage, such a check said no 130 times and never prevented a loss. It would mostly keep the oldest projects, because Cargo deletes packages that nobody used for three months.

**Names are the best sign that a file is Cargo’s.** We built one project in every way we could think of, and killed 73 of 260 builds halfway. In the end, Hound knew the names of all but two of 6,951 files, and those two were from a test.

**Cargo only shares its lock,** so Hound has to ask for it alone (`LOCK_EX`). It belongs to the opened file, not to the program. If Hound opened it twice, it would lock itself out. Since version 1.96, there’s a second one, `.cargo-build-lock`. With `target-dir = "dist"` and `build-dir = "target"`, Cargo builds in `target` and only asks for that one there, though the first may still lie beside it.

**We tested the words on the screen** on nine AI agents who knew nothing about Hound: `"cargo build" makes it again`, and once below the list, `Finished Rust programs stay. "cargo build" needs the internet only if it did before.`

## A seam for more tools

Most checks hold for every kind of folder: who uses it, whose it is, where it lies, what git has, and the quiet week. They’re in `check.blood`. What only one tool knows is in `npm.blood` and `cargo.blood`, and each new tool has to answer this:

| | npm | Cargo | Yarn 1 |
|---|---|---|---|
| Its mark | `.package-lock.json` inside | `.cargo-lock` beside it | `.yarn-integrity` inside |
| What git must have | `package.json`, `package-lock.json` | `Cargo.toml` | `package.json`, `yarn.lock` |
| What isn’t its own | what its list doesn’t name | names without a code, and what a build script wrote | its list has no places, so each `package.json` has to say what it is |
| What somebody changed | shows in the dates | shows only where a build script wrote | shows in the dates, but compiled packages can look changed, too |
| Offline? | look into its cache | don’t look | look into its cache |
| What else its command changes | the project’s parts, `yarn.lock` | what build scripts wrote | the project’s parts |
| Its locks | none | `.cargo-lock`, `.cargo-build-lock` | none |
| Where it goes | from `.git` | from beside its locks, and `build` from its place | from `.git` |

The seam itself is one function. `Case.walk` goes through a folder, checks what holds for everybody, and hands each thing it finds to a block that knows the tool.

## What’s still open

- **Never tried:** Windows, a `target` that’s used from inside a container, and network drives. By its code, Cargo takes no lock on NFS, and Hound leaves a `target` alone if it can’t have the lock.
- **One of the four by itself.** If somebody types `hound clean target/debug/deps` and stops it right after the move, the same line doesn’t find the rest any more. `hound clean target` does.

## What’s left

**This part is for whoever goes on from here, and goes away before the merge.** The code is written: `cargo.blood`, and what `check.blood` and `clean.blood` ask it. Hound got 272 lines and 36 KB bigger, of at most 350 and 60. Not all of it is proven yet, and these pages are a draft.

**How to check it:** `blood check` and `blood lint *.blood` in `hound/` and in `hound/strange/`, and `blood test --timeout 240` in `hound/`, with the version of Blood that `.github/install-blood.sh` gets. A push that touches the code starts “Hound checks”, “Hound trials” and “Hound with Cargo on a Mac”. The checks and the Mac have to be green. The trials are red here, but only because of point 6. Pages alone start nothing.

What’s left, in this order:

1. **Decide about [the large round](https://github.com/bcigdemoglu/bloody-productive/actions/runs/51985132876),** which is red on 5 of 8 machines. Its test, `hound/strange/build.blood`, is only on `claude/hound-wide`, and the newest commit there has all its numbers. Nothing of this is mended:
   - Three files got lost: seeds 90200000 (round 88), 92300000 (round 1080) and 95100000 (round 630). That’s 3 of 487 rounds in which something landed, Hound was killed in the middle, and another one came. `Cleaning.run` deletes what a stopped Hound had begun to delete without another look. [The other page](../checks.md) says so about npm’s packages, too. Is that good enough?
   - On completely full disks, 19 of 49 times (all four seeds that end in 200000): somebody changed a file in a build script’s folder when Hound had already deleted `.fingerprint` and was in the middle of `deps`. Hound stopped and said that parts of `deps` are gone. It didn’t say that `cargo build` will now write over that file, and it did. This draft says so on the other page. Would other words be enough, or does Hound need another order there?
   - The compiler crashed once: seed 92100000, round 680. Hound had deleted nothing there. But `cargo clean` was in the same folder just when Hound moved it, didn’t find a file any more and stopped halfway. The rest is the crash from above.
   - In gVisor, something arrived twice while Hound was deleting (seed 97300014). The test only allows that once, which is too strict. Three disks didn’t fit on GitHub’s machine.
2. **Bring in `claude/hound-crowd`.** On this branch, the test `late` never gets to `build`, because that doesn’t move any more. There, it does. One of its jobs on x64 hit its limit of ten minutes once.
3. **See every test fail once,** with a mistake on purpose. We made 86 in what’s new for Cargo, and `blood test` missed these eight:
   - a name may go on after its code (`deps/app-4b46ee53813a05a7x.d`)
   - any folder in `incremental` that starts with `s-` counts as the compiler’s
   - so does any that starts with `rustc` or `rmeta`, however long its name is
   - a lock that can’t be opened counts as taken by Hound
   - the biggest folder doesn’t go first
   - Hound keeps Cargo’s locks after a project is done
   - a `build` with nothing in it that can go gets a line after a cleaning
   - links called `target` don’t count (a strange machine may notice, not tried)

   No file in `cargo_tests.blood` ends with `.dylib`, `.wasm`, `.s`, `.ll`, `.bc` or `.mir`. And in `hound/strange`, we haven’t seen these fail yet: the three machines for Cargo in `obstacles`, `build_meanwhile`, Cargo’s part of `stop.blood`, and `rust_projects` in `mac.blood`.
4. **Get the Mac green.** Four tests failed there because `tee` writes in another order on a Mac. `d6475fb` should mend that, but it hasn’t run there yet.
5. **Merge `main` once 0.1.0 is in.** `check.blood`, `clean.blood` and `main.blood` clash. Git can’t warn you about these, and the tests may stay green:
   - `Machine.seen_at` goes by npm’s list. For Cargo’s folders, it would always say that they’re nowhere else. It needs the `.cargo-lock` beside them instead.
   - `/var/lib` and `other_system` at the end of npm’s part of the check have to move to the part for both kinds. The line about `/var/lib` that’s there already can go.
   - `m.mounts` holds three things for each place now. The path is `at.2`.
   - `claude/hound-yarn` builds on `cargo.blood` and `npm.blood`, so tell them what changed.
6. **The trials** (`hound/trials`) still expect that all of `build` goes. Their author has to change that:
   - Folders in which a build script ran stay as they are: `build/NAME-CODE` with an `out`, `build/NAME/CODE` with a `run`. The folders around them stay, too, with a new date. That’s about `CARGOS` and `Case.parts` in `cases.blood`, the comparison in `trials.blood`, and the careful cleaner in `pretend.blood`.
   - `Trials.bring_back` only builds if `build` itself is gone, which doesn’t happen any more.
   - `updated` makes a `build/itoa-0123456789abcdef/output` without an `out`. Cargo always makes that first.
   - If Hound is killed in the middle of `build`, the rest waits for an hour.
   - Three traps would be new: a file in a script’s `out` that’s newer than its `root-output`, a `node_modules` in such an `out`, and a cleaner that takes these folders.
7. **Run “Hound slow checks” once on this branch,** with its three Macs and seven older versions of Linux.
8. **Finish the pages:** `Hound.md`, `hound/checks.md`, `hound/install.md`, `README.md`, `hound/npm/package.json`, the diary and this one. Then delete `hound/known/`, `.github/workflows/hound-known.yml` and `.github/workflows/hound-cargo-mac.yml`, and let somebody read it all who has never seen it.
