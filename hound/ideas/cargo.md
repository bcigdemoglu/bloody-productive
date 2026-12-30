# Cargo’s part of `target`

**Hound deletes most of four folders that Cargo makes. This is why it’s these four, and what we found out on the way.** What it checks before that is [on another page](../checks.md#whats-different-with-cargo). We tried all this in the last week of December 2026 with Cargo 1.97, 1.99 and 1.101, on Linux and the last two on macOS 15.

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
- **All 12 came back without the internet,** as quickly as the first time: in 10 seconds (ripgrep) to 2 minutes (gitui). So did two new Tauri projects ([measured](https://github.com/bloody-productive/bloody-productive/actions/runs/52725048261)).
- **Each folder can go, stay or come back alone,** and so can any part of them. We tried every mix of missing folders, and 3,035 random mixes of missing files.
- **But not what a build script wrote.** With only a few of those files gone, Cargo believed its own notes that all was there. `cargo build` failed, and trying again didn’t help. So they stay, all of them. That’s 2% of `target` in those projects, but a third in fd, whose script compiles a library written in C.
- **A build script runs again after Hound, in a folder that’s already full.** Nearly all can do that: 62 packages with code in C or C++ came back in the same place, at the first try. But CMake only goes on where it started. So after somebody had moved the project, 20 of 24 packages that use it failed ([measured](https://github.com/bloody-productive/bloody-productive/actions/runs/52767204373)). Now Hound leaves them alone there.
- **And not in any order.** If `query-cache.bin` is gone from `incremental` and `dep-graph.bin` is still there, the compiler itself crashes at every build until somebody deletes that folder.

**Hound doesn’t look into Cargo’s cache.** Cargo needs its packages there even with a full `target`, so it needs no others after Hound. In 600 cases of random damage, such a check said no 130 times and never prevented a loss. It would mostly keep the oldest projects, because Cargo deletes packages that nobody used for three months.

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
- **One hang that we can’t explain.** In [a large round with real Cargo](https://github.com/bloody-productive/bloody-productive/actions/runs/52739742107), one of 16 little disks never got to its end, on an ARM machine and with btrfs. Since then, the test says by itself who waits for what, and it hasn’t had to: not in [the next one](https://github.com/bloody-productive/bloody-productive/actions/runs/52753649189) with the same start, not in [31,608 more rounds on 20 such disks](https://github.com/bloody-productive/bloody-productive/actions/runs/52764943787), and not in [1.5 million starts of Hound 0.1.1](https://github.com/bloody-productive/bloody-productive/actions/runs/52764785747) on Linux and Macs.

## What’s left

**This part is for whoever goes on from here, and goes away before the merge.** The code is written, and it has everything that’s new in 0.1.1, and npm’s cache at another place. On December 30, all small tests, strange machines, kills and trials were green, here and on GitHub, [the slow checks](https://github.com/bloody-productive/bloody-productive/actions/runs/52752423714) on three Macs and seven older versions of Linux among them. After that came two small cures: Hound now leaves a project alone if it has moved since CMake ran there, or if somebody has mended what a build script told Cargo. The first one had a flaw of its own, on Linux: Hound read Cargo’s note for it, took that for somebody at work, and left every project with CMake alone. That’s cured, too.

**How to check it:** [the table in `attack.md`](../../attack.md) says how to start each test. Also `blood check` and `blood lint *.blood` in `hound/strange/` and `hound/trials/`. A push that touches the code starts “Hound checks” and “Hound trials”. “Hound slow checks” has the Macs and the older versions of Linux, and somebody has to start it by hand on this branch.

1. **All of it again with the two cures.** Done so far: small tests, strange machines and kills on one machine, and [62 packages with C or C++](https://github.com/bloody-productive/bloody-productive/actions/runs/52779649950), which all come back now, moved or not. Hound took at least a megabyte from each of them where it was made, or that wouldn’t prove much.
2. **Finish the pages:** `Hound.md`, `hound/checks.md`, `hound/install.md`, `README.md`, `hound/npm/package.json`, the diary and this one. Then let [the known projects](https://github.com/bloody-productive/bloody-productive/actions/workflows/hound-known.yml) run once more, delete `hound/known/` and `.github/workflows/hound-known.yml`, and let somebody read it all who has never seen it.
