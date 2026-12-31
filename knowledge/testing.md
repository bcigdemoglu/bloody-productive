# Testing, and facts that cost us time

`attack.md` on `main` has the table of all tests. This is what you need besides.

## Never hurt a machine
- A Hound that deletes only runs in a box (a disk image or a memory disk as `/`, through `unshare`), or on GitHub's machines. Plain `hound FOLDER` only looks and is fine anywhere.
- A Hound with one of its checks taken out never runs where a real folder can be written.
- `hound/natives`, `hound/meet` with its clock, and `hound/holes` turn the machine's clock or clean for real. Only on GitHub's machines.
- `scripts/box.sh` makes a throwaway disk, ages it, runs Hound in it, and removes it. `scripts/every/ask.sh` asks Hound about every folder on a disk: that shows a crash quickest.

## What each round is for
- Quick checks: every push that changes code, Linux only, 5 to 10 minutes. Neither a Mac nor an old Linux.
- Slow round (`gh workflow run hound-slow-checks.yml --ref BRANCH`): three Macs and Linux 4.18, 4.19, 5.10, 5.15, 6.1, 6.6, 6.12, about an hour. By hand, once a night on `main`, and on each push to `main` that changes code. **It has to be green on the commit of a new number.**
- Rehearsal: `hound-release.yml` by hand on any other branch. It builds everything and publishes nothing, and shows the size of npm's package.
- "The job was not acquired by Runner" is a missing Mac, not a red test. **Re-run failed jobs.**
- Before each merge: does `hound/eval/run.json` or `hound/race/run.json` change? That starts a paid round.
- A throwaway branch keeps the usual workflows quiet if you delete them on it and add your own.

## Before you believe a red test
- Is it true on a Mac, on a slow machine, on a machine whose `/` is a network drive (our booted old Linux versions), and beside all other tests?
- What does it see of a program that has just started? `/proc/N/cmdline` is empty for a moment, 3 times in 1,303.
- Did the test's own write work? On a full btrfs, 645 of 11,373 didn't.
- Small tests need a `/proc` of their own: `unshare --mount --pid --fork --kill-child --mount-proc blood test --timeout 90`. Another program that walks through all folders makes some red, rightly.

## Dates and disks
- `touch` can't set a date of change. On ext4, `debugfs` can (`set_inode_field <N> ctime …`), but it sets whole seconds and leaves the parts of a second. So make every date N seconds older instead of giving all the same one. On a Mac nobody can, so there the clock has to go back.
- Linux keeps a disk's dates in memory until the last mount namespace has let go of it (`losetup -j FILE`). `umount` in one of them isn't enough. And it says "busy" while any program, also another Hound, looks into the folder of a program in there: ask again.
- Linux notes at most one reading in 24 hours, but always the first after a change. Many Macs note none.
- A moved folder gets a new date of change on ext4, xfs, btrfs, tmpfs, overlayfs and APFS. Its date of writing stays.
- A Mac's `cp -c` makes clones: they take no room, keep their date of writing, and deleting them frees nothing.
- GNU `find` prints nothing for a file's birthday; `stat %W` knows it.
- Ubuntu 22.04's `unshare` starts everything deaf to SIGTERM and SIGINT. Use `kill -KILL`.

## Programs and boxes
- The sandboxes of Claude Code and Codex on Linux give each command a list of programs of its own.
- `strace` slows everything. Never measure times with it.
- Compare times only side by side, on the same machine, in turns.
- Newer git starts `git maintenance` in the background after a commit. Our tests switch it off with `GIT_CONFIG_COUNT`.

## npm
- `npm ci` empties `node_modules` first, and fails with `EUSAGE` if the recipe's files don't fit.
- GitHub's npm is too old to publish without a password, so the release calls `npx npm@11.21.3`. After a publish, npm needs a few minutes.
- npm's permission for GitHub is one per package, and expires if nobody uses it for the first time within two days.

## Cargo
- Up to 1.99: `target/PROFILE/{deps,build,.fingerprint,incremental}`. Since 1.100 most of it is in `build/PACKAGE/CODE/`.
- Cargo believes `fingerprint`, the compiler believes `dep-graph.bin`. So these go first.
- `root-output` holds the path of the script's `out` at its last run. CMake refuses to go on elsewhere.
- A debug build never runs the scripts under `target/release`. After `cargo build`, no program of it lives on.

## When Hound says something new
- Three kinds of tests expect its words: `hound/*_tests.blood`, `hound/strange/cases.blood` and `hound/trials`. Search all three, and run all strange machines before a push. It takes two minutes here, and a red one on GitHub costs the whole final round.

## Go (read in the source of 1.27.5, and tried)
- `HASH-a` is a note, `HASH-d` a result named by its own checksum. Go renews a date only if it's an hour old.
- A build marks all that it needs within milliseconds after its start, then looks at each result once more (`Stat`), and opens it much later.
- `Put` takes a result that's there already with the right size as it is, with its old date. That's why results go before notes.
- If Go makes a result that it still has, the file keeps its old date, and only the note is new. Up to Go 1.25, `go vet` doesn't store it when it has found something. Go 1.26 and 1.27 do, and take a missing answer as nothing found.
- `go run` starts a program right out of `HASH-d/`, a folder with one file.
- Up to Go 1.27, its own cleanup runs once a day while somebody uses Go, takes what's older than five days, and has no lock.
- GitHub's Linux machines have three versions of Go, its Macs none.
- `scripts/go/`: `together.sh` (real builds), `meet.sh` and `mark.go` (imitate Go's marking), `meet2.sh` and `again.go` (make a result again as soon as its note is gone), `adopt.sh` (real `go list -export`), `big.sh` (100,000 files).

## GitHub from an agent's session
- In ours, only `gh api` (REST) worked. It couldn't delete branches, or make, change or delete releases, and that's on purpose. A merge to `main` releases without that.
- A push's runs can take 20 seconds to appear. A job's log only comes after its end. Jobs can only be re-run once the whole run has ended.
- `gh attestation verify` checks where a released file comes from.
- Review bots (Sourcery, cubic) found real flaws and many that weren't. Read their remarks before a script merges.
