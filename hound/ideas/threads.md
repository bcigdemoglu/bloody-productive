# How many threads?

Hound looks at a disk with 16 threads at once, or with as many as there are processors, up to 32 (`walk.blood`). On December 30, 2026, an agent on somebody’s own Mac told us that they get in each other’s way there, and that this makes Hound slower.

**On GitHub’s machines, that isn’t so, and nothing has changed yet.** But GitHub’s Macs only have three processors, so no more than three threads can really run into each other. A Mac with more of them can say.

## What we measured

Seconds that Hound took for `/Applications` on the Macs and `/usr` on Linux, with nothing of it in memory. Each number is the middle one of three. [The run](https://github.com/bloody-productive/bloody-productive/actions/runs/52707554584) has more folders, and the times right after a look.

| Threads | macOS 26, 3 processors | macOS 15, 3 processors | Linux on x64, 4 | Linux on ARM, 4 |
| ---: | ---: | ---: | ---: | ---: |
| 1 | 28.7 | 56.2 | 84.5 | 13.2 |
| 2 | 27.3 | 50.7 | 41.2 | 7.5 |
| 4 | 19.8 | 33.1 | 19.9 | 4.9 |
| 8 | 17.2 | 26.5 | 19.0 | 4.1 |
| **16** | **14.6** | **22.0** | **19.0** | **4.0** |
| 32 | 15.4 | 19.0 | 19.0 | 4.0 |

The agent has a point, though. With 16 threads instead of one, macOS itself worked about twice as long for the same folder, 30 instead of 15 seconds on macOS 26. So they do get in each other’s way, only not enough there to make Hound slower.

## What others measured, on Macs with more processors

- [pfind](https://docs.rs/crate/pfind/0.1.0/source/README.md) uses 4 threads on a Mac. On an M2 Max, a fifth one made it slower.
- [dua](https://docs.rs/crate/dua-cli/latest/source/CHANGELOG.md) went down to 3, because 16 took 4.1 seconds where 3 took 0.55. Since July 2026, it shares out its work in another way, and uses 8.
- macOS [locks a whole volume](https://gregoryszorc.com/blog/2018/10/29/global-kernel-locks-in-apfs/) for some of what such tools ask.

## If you have a Mac with more than four processors

These lines only look, and delete nothing. They get a Hound whose number of threads you can set, made from [`ffaa3cc`](https://github.com/bloody-productive/bloody-productive/tree/ffaa3cc6764fad13608f5f6560abd6c30925aa96). Take a folder with many files instead of `~/projects`:

```sh
gh run download 52713761057 --repo bloody-productive/bloody-productive --name hound-threads-mac
chmod +x hound-threads-mac
sysctl -n hw.ncpu hw.model
for turn in 1 2 3; do for n in 2 4 8 16; do echo "$n threads"; HOUND_THREADS=$n /usr/bin/time -l ./hound-threads-mac ~/projects 2>&1 >/dev/null | grep real; done; done
```

[Tell us](https://github.com/bloody-productive/bloody-productive/issues) what it says, without the names of your folders. If fewer threads are clearly faster in the second and third turn, Hound should use that many on Macs. That’s one line in `walk.blood`.
