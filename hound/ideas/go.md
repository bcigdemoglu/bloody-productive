# Go's build cache

**December 30, 2026:** Built and working on the branch `claude/hound-go`, on top of `claude/hound-cargo`. It's in no release yet, and nobody is working on it right now. What's left is at the end.

## Why

Go keeps every result it has ever built in one folder, `~/.cache/go-build`, or `~/Library/Caches/go-build` on a Mac. That folder has [no size limit](https://golang.org/issue/29561), and in [one report](https://golang.org/issue/61484) it had 350 GB. Go's own cleanup deletes what nobody has needed for five days, but only runs when somebody uses Go. `go clean -cache` deletes everything, and when we tried it beside a running build, that build nearly always failed.

## What goes

Hound deletes single files, as Go's own cleanup does: results (`HASH-d`) and notes (`HASH-a`) that nobody has needed for a while.

| When | Without use for |
|---|---|
| Plain `hound clean`, and there's room | a week |
| Somebody names the cache, or its disk is nearly full | an hour, so Hound waits two |
| The same, while Go is running | a day, so Hound waits 25 hours |

Go notes that it has needed a file by giving it a new date, but only if the old date is at least an hour old. That's why Hound adds one.

Everything else stays: `fuzz` (what fuzzing found exists nowhere else), `README`, `trim.txt`, a tool that's running from the cache, and any file that isn't called like one of Go's. So does the whole cache if it belongs to somebody else, git has files in it, or it came with a container.

Building again needs no internet that it didn't need before, because Go always wants the source, and that's in another folder (`~/go/pkg/mod`). That one needs the internet to come back, so a person decides.

## Two close calls

Both only happen if a build needs a file in the same milliseconds in which Hound deletes it. We found them by reading Go's source, and then made them happen.

1. **Between Hound's last look and the deletion, a build can still find a result.** So Hound first gives it a name that nobody asks for, looks at its date again, and gives the name back if somebody has needed it since. Without that, 13 of 374 such meetings lost a result. With it, none of 384 did.
2. **If a note is gone and its result isn't yet, Go makes the result again, finds the old one, and takes that as it is, with its old date.** So all results go before the first note. In an imitation of Go, the other order lost 269 of 14,105 results. This one lost none.

With Cargo it's the other way round. It believes its notes without looking, so there the notes go first.

## What we measured

- A cache with 3,245 files (216 MB), three days old, in which somebody had just built and tested once: 106 MB went. After that, `go build` had nothing to build again, `go test` said "(cached)", and nothing needed a network.
- On GitHub, 141 rounds with a real Go beside a real Hound, on x64 and ARM, with five versions from 1.25.14 to 1.27.5: no command failed, and no file was missing.
- 100,000 files (7 GB): looking takes about 60 ms longer than without this, and cleaning a second. `rm -rf` takes about as long.
- Hound gets 11 KB bigger.

Not yet: Macs, thousands of rounds, kills, a completely full disk.

## What's left

1. **The big test with the real Go.** It's on `claude/hound-go-try`, in `hound/meet`, and every push there starts it. On Macs, it has to copy the cache with `cp -R` instead of `cp -cR`, because clones take no room of their own, so Hound rightly has nothing to do. Bring this branch in, try the Macs for two minutes, then let all four kinds of machines run for 40.
2. **Tests that stay, in Blood.** Kill Hound while it clears a cache: whatever isn't old has to be untouched, and the next Hound has to finish. And let something need files the way Go does, in the milliseconds in which Hound deletes them, so that both cures above stay cured. `hound/strange/stop.blood` has a Hound with a quick clock, which also runs on Macs.
3. **Traps in `hound/trials`:** `fuzz`, a tool that's running, what a build has just needed, a folder that only looks like Go's cache, somebody's file in it, and an old cache that has to go.
4. **A completely full disk.**
5. **Pages:** `checks.md`, `Hound.md`, `README.md`, and `research/known-folders.md`.
6. Then everything once more on seven Linux versions and three Macs (`hound-slow-checks.yml`).

Left for later: the caches of golangci-lint and staticcheck, which work the same way. A cache that several users share stays as risky as with Go's own cleanup, because one user's needs don't show in another one's files.
