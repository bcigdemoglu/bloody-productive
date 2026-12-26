# Cargo’s part of `target`

**Rust’s build folders come right after Hound’s first release. Until then, it leaves them alone.** This is what we found out with scripts on 25 and 26 December 2026, on Linux with Cargo 1.97 and 1.101, and how we’d build it.

The code so far is in commit [62e2f3c](https://github.com/bcigdemoglu/bloody-productive/blob/62e2f3c/hound/cargo.blood): `hound/cargo.blood`, 47 lines, and its tests, which passed on Linux and on a Mac ([measured](https://github.com/bcigdemoglu/bloody-productive/actions/runs/51851271556)). It finds the folders, checks the names in there and takes Cargo’s lock. We took it out because nothing used it yet.

## What can go

Four folders, and only right beside a `.cargo-lock`, such as in `target/debug` or `target/<system>/release`:

| | Cargo up to 1.99 | Since 1.100 |
|---|---|---|
| Compiled packages | `deps/` | `build/<package>/<code>/out/` |
| Build scripts and what they make | `build/<package>-<code>/` | the same, and `run/` |
| Cargo’s notes | `.fingerprint/` | `build/<package>/<code>/fingerprint/` |
| The compiler’s notes about your own code | `incremental/` | `incremental/` |

After an update to 1.100, the old ones stay there, and nobody uses them. One project grew from 125 to 248 MB that way.

- **They’re 82% of `target`** in 12 known projects: 10.2 of 12.5 GB, from 71% (Starship) to 91% (fd). 26 worktrees of one project took [105 GB](https://github.com/rust-lang/cargo/issues/16804).
- **All 12 projects came back without the internet**, in 10 seconds (ripgrep) to 4 minutes (gitui) on four busy cores. We built each one, deleted these folders, cut off the network and built again. 10 programs were the same to the last byte, and the other two contain the time of their build. The tests of five projects ended as before.
- **Each folder can go, stay or come back alone.** We tried every mix of missing ones.
- **But never leave half of one.** With only a few files gone from `build`, Cargo believed its own notes that all was there. `cargo build` failed, and trying again didn’t help.
- **Some always stay:** in the old layout, `deps` of a project that makes a C library, because `liball.so` has no code in its name. With `build.build-dir`, or a `target` that several projects share, all of them.

## What Hound has to check

| Check | Without it |
|---|---|
| Git has the `Cargo.toml` beside `target` and nothing inside it, and `target/CACHEDIR.TAG` says that Cargo made it. `Cargo.lock` may be missing. | A folder called `target` can be anything, and git can have a build. |
| Nothing but those four goes. | `cargo clean` also takes finished programs and the benchmark history in `target/criterion`. Another cleaner [could take a Solana program’s key](https://github.com/appandflow/stim/issues/6043) out of `target/deploy`, and a new build makes a different one. |
| Hound has that `.cargo-lock` for itself alone. | It would pull files away from a running build. The lock is free while tests or programs run, but those show up as programs. |
| Reading counts as use in there, too. | `cargo run` and `cargo test` write nothing when there’s nothing to build. A project that’s used every day would look untouched. |
| Every name in there is one that Cargo gives. | A file that somebody put in there by hand would be lost. |

**It doesn’t look into Cargo’s cache.** Cargo needs its packages there even with a full `target`, so what could be built before can be built after. In 600 cases of random damage, such a check said no 130 times and never prevented a loss. It would only keep the oldest projects, because Cargo deletes packages that nobody used for three months.

**What it can’t see:**
- What a build needs from outside, such as a download, a database or a C compiler. We took each of them away, and what had still worked with a full `target` failed. Of 1,618 packages in command-line tools, none downloads anything. Of 94 bigger projects, up to 13 have one that can.
- A file missing in a package that Cargo has unpacked, 7 of the 600 cases. Whoever deletes everything called `target` gets there, because the package `cc` has a folder with that name.
- A finished program that loads something from these folders. It stops until the next `cargo build`.
- What a test wrote beside its own program, since 1.100.

## How it goes

[Like npm’s](../checks.md#how-a-folder-goes), except for this:

- **Hound takes the lock with the check, and keeps it until the last look is over.** Cargo only shares it, so Hound has to ask for it alone (`LOCK_EX`), without waiting. Then `cargo build` says “Blocking waiting for file lock on artifact directory”, and waits for minutes if it has to. It has that file open, so Hound sees it, wherever somebody started it, and puts everything back. Only a build that comes during the last look has to start over. If Hound let go right after the move, a build would make new folders, and the old ones couldn’t go back.
- **The four share one lock.** It belongs to the opened file, not to the program. So if Hound opens `.cargo-lock` twice, it locks itself out. A copy of the handle works (`F_DUPFD_CLOEXEC`).
- **For files in `target`, go by the date of writing,** not of change. `deps` and `build` share files with `incremental` and with the finished programs. When one name goes, the other gets a new date of change, and the project looks used because of Hound itself. And the walk through the project mustn’t overwrite the dates that the look at these folders has noted.
- **We’d move them aside in `target/debug`,** not into `.git`. Cargo didn’t mind a strange folder there, and `cargo clean` takes it along. It also works where a sandbox protects `.git`, as Codex’s does on a Mac.
- **On a completely full disk,** where nothing can move, npm’s packages go one by one. Here, Cargo’s notes have to go first, `.fingerprint` and every `fingerprint` in `build`. After that, Cargo made whatever was missing again, 18 of 18 times in a tiny project.
- **On the screen,** each one says `"cargo build" makes it again`. Below the list, it says once: `Finished Rust programs stay. "cargo build" needs the internet only if it did before.` We tested the words on nine AI agents who knew nothing about Hound.

`hound/trials/` already has a dozen Rust projects for this. Once Hound can do it, the trials fail until `Cargo` is off the list `NOT_THERE_YET`.

## A seam for more tools

Two thirds of `check.blood` hold for every kind of folder: who uses it, whose it is, where it lies, what git has, and the quiet week. So does a new rule: in a project that somebody named, git’s `index` doesn’t count as use, because just typing `git status` rewrites it. The rest is npm’s. Each tool has to answer this:

| | npm | Cargo | Yarn 1 |
|---|---|---|---|
| Its mark | `.package-lock.json` inside | `.cargo-lock` beside it | `.yarn-integrity` inside |
| What git must have | `package.json`, `package-lock.json` | `Cargo.toml` | `package.json`, `yarn.lock` |
| What isn’t its own | what its list doesn’t name | names without a code | its list has no places, so each `package.json` has to say what it is |
| What somebody changed | shows in the dates | doesn’t show | shows in the dates, but compiled packages can look changed, too |
| Offline? | look into its cache | don’t look | look into its cache |
| What else its command changes | the project’s parts, `yarn.lock` | nothing | the project’s parts |
| Its lock | none | `.cargo-lock` | none |

**The smallest seam is one function:** the walk through a folder. It checks what holds for everybody, and hands each thing it finds to a block that knows the tool. npm’s block moves to `npm.blood`, and Cargo’s is one line. We tried it in a throwaway copy, and all tests of the check still passed.

**It’s more code, not less.** The seam takes 17 lines, and Cargo’s check 13 more. Without a seam it’s only 9, but the check then asks in eight places whether npm made the folder. We’d still take the seam, because one of those questions is quickly forgotten. When we left it out of just [one of npm’s checks](https://github.com/bcigdemoglu/bloody-productive/commit/5b05662), Rust folders stayed in a project whose web part uses Yarn, because `npm ci` wouldn’t work there.

`clean.blood` needs less: a name for each folder instead of the constant, the lock, and other words where it says `npm ci`.

**Yarn 1 fits.** It would share npm’s block for `node_modules`, and bring a list, a recipe and a cache of its own. But find out first what it’s worth. On XFS and btrfs, its packages share their room with its cache: deleting 440 MB gave back 21 and 58 MB. Nobody has measured it on a Mac.

## What’s still open

- **Real cleaning.** So far, scripts deleted the folders. `hound clean` has to do it to real projects, with both layouts, on Linux and on Macs, stopped between any two steps. Then build, test and compare.
- **Never tried:** Windows, Tauri, a `target` used from inside a container, and network drives. By its code, Cargo takes no lock on NFS.
