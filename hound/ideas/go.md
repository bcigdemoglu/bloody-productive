# Go's build cache

**December 31, 2026:** Built, and new in Hound 0.3.0. What Hound checks there is on [its page](../checks.md#whats-different-with-gos-build-cache). This one says how we got there.

## Why

Go keeps what it has compiled in one folder, `~/.cache/go-build`, or `~/Library/Caches/go-build` on a Mac. That folder has [no size limit](https://golang.org/issue/29561), and in [one report](https://golang.org/issue/61484) it had 350 GB. Up to Go 1.27, its own cleanup deletes what nobody has needed for five days, but only runs when somebody uses Go. (Go 1.28, not out yet, also cleans when the cache grows or the disk is nearly full.) `go clean -cache` deletes everything, and when we tried it beside a running build, that build nearly always failed.

## What goes

Hound deletes what Go's own cleanup does: results (`HASH-d`) and notes (`HASH-a`) that nobody has needed for a while. A program from `go run` or `go tool` is a result, too, in a folder of its own.

| When | Without use for |
|---|---|
| Plain `hound clean`, and there's room | a week |
| Somebody names the cache, or its disk is nearly full | an hour, so Hound waits two |
| The same, while Go is running | a day, so Hound waits 25 hours |

Go notes that it has needed a file by giving it a new date, but only if the old date is at least an hour old. That's why Hound adds one.

Everything else stays: `fuzz` (what fuzzing found exists nowhere else), `README`, `trim.txt`, a program that's running from the cache or has saved something beside itself, a result that a newer note names, and any file that isn't called like one of Go's. So does the whole cache if it belongs to somebody else, git has files in it, or it came with a container.

Building again needs no internet that it didn't need before, because Go always wants the source, and that's in another folder (`~/go/pkg/mod`). That one needs the internet to come back, so a person decides.

## Four close calls

The first two only happen if a build needs a file in the same milliseconds in which Hound deletes it. We found them by reading Go's source, and then made them happen.

1. **Between Hound's last look and the deletion, a build can still find a result.** So Hound first gives it a name that nobody asks for, looks at its date again, and gives the name back if somebody has needed it since. Without that, 13 of 374 such meetings lost a result. With it, none of 384 did.
2. **If a note is gone and its result isn't yet, Go makes the result again, finds the old one, and takes that as it is, with its old date.** So all results go before the first note. In an imitation of Go, the other order lost 269 of 14,105 results. This one lost none.

The other two happened on a quiet machine, and somebody who didn't know our work found them right before the release:

3. **If Go makes a result that it still has, the file keeps its old date.** That's common: `go vet` finds the same mistake again after somebody has changed another file. Hound deleted that old answer, and `go vet` then found nothing. Up to Go 1.25, it would have looked again. So Hound now reads all newer notes first, and keeps what they name.
4. **`go run` starts a program right out of the cache, so whatever it saves beside itself is in there, too.** Hound deleted the program's whole folder, with a little database in it. Now such a folder stays.

With Cargo it's the other way round. It believes its notes without looking, so there the notes go first.

## What we measured

- A cache with 3,245 files (216 MB), three days old, in which somebody had just built and tested once: 106 MB went. After that, `go build` had nothing to build again, `go test` said "(cached)", and nothing needed a network.
- On GitHub, 141 rounds with a real Go beside a real Hound, on x64 and ARM, with five versions from 1.25.14 to 1.27.5: no command failed, and no file was missing.
- [Later](https://github.com/bloody-productive/bloody-productive/actions/runs/52882978930), and [again](https://github.com/bloody-productive/bloody-productive/actions/runs/52890572565) with the cures for 3 and 4, 3,811 rounds on two Macs, x64 and ARM: the same. What we saw is on [the page with the checks](../checks.md#whats-different-with-gos-build-cache).
- 100,000 files (7 GB): looking takes about 60 ms longer than without this, and cleaning a second. `rm -rf` takes about as long.
- Reading 20,000 newer notes first: about 0.2 seconds from a cold disk, and only when Hound cleans.
- Hound gets 21 KB bigger.

## Tests that stay

`out/strange out/hound go` asks a real `go vet` before and after a cleaning, kills Hound right before each single change in a little cache, lets it work with no room for a new name, and needs results from another cache at 40 moments of a cleaning. We saw them fail with a Hound that deletes notes before results, with one that doesn't look at the date again, and with one that doesn't read the notes. `hound/trials` has a cache in which nothing may go, and a folder that only looks like one.

## Later

[The caches of golangci-lint and staticcheck](https://github.com/bloody-productive/bloody-productive/issues/69) work the same way. A cache that several users share stays as risky as with Go's own cleanup, because one user's needs don't show in another one's files.
