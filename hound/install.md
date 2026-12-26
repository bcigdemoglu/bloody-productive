# Get Hound

**[Hound](https://github.com/bcigdemoglu/bloody-productive/blob/main/Hound.md) intends to become the standard filesystem maintenance tool for autonomous agents.** So far, it shows what fills a disk, and deletes what can come back: npm’s packages. It’s for AI agents, and for people too.

**It isn’t released yet, so none of these lines works today.**

## Install it and tell your agents

That’s one step, because agents don’t notice by themselves that Hound is there. Type one of these:

| You have | Type |
| --- | --- |
| npm, on Linux or a Mac | `npm install -g @bloody-productive/hound` |
| Homebrew, on a Mac | `brew install bloody-productive/tap/hound` |

If npm says `EACCES`, put `sudo` in front. Where there’s no `sudo`, such as in the `node` images, type `npx @bloody-productive/hound` instead of `hound`.

And put this line into your `AGENTS.md` or `CLAUDE.md`. If you need `npx`, write `npx @bloody-productive/hound` both times instead of `hound`:

```text
Disk full? Type `hound`. It shows what fills the disk and changes nothing. `hound clean` deletes only what this machine can make again, unless it's in use. Not installed? `npm install -g @bloody-productive/hound`. Ask before you make room any other way.
```

For cloud agents, the npm line belongs into the setup of their machine, so that Hound is there before the disk is full.

Then type `hound`. It changes nothing, and its last line says what to do next. If something goes wrong, `hound feedback` says where to tell us.

What AI models did on the same messy machine, with Hound and without it, is in [our race](https://github.com/bcigdemoglu/bloody-productive/blob/main/hound/race/README.md), with the lines they typed.

Hound is one small file, for Linux 4.18 or later (x64 and arm64) and for Macs with an Apple chip and macOS 15 or later. **There’s no install script, and there never was.** If a page or a chat gives you one, it isn’t ours. Neither are npm’s plain `hound` and `hound-cli`. So if you only want to try it with `npx`, type the whole name every time: `npx @bloody-productive/hound`.

## When the disk is already full

npm and Homebrew need room themselves. These lines put Hound into memory instead, and after a restart it’s gone.

Linux:

```sh
curl -fLo /dev/shm/hound https://github.com/bcigdemoglu/bloody-productive/releases/latest/download/hound-Linux-$(uname -m) && chmod +x /dev/shm/hound && /dev/shm/hound
```

“Permission denied” is normal in Docker. Use `/dev/hound` there instead of `/dev/shm/hound`, and if you aren’t root, put `sudo` in front of `curl` and `chmod`.

No `curl`, but npm? Then root can type this in Docker: `npm_config_cache=/dev/npm npx @bloody-productive/hound`. It takes nothing but memory, too.

Mac with an Apple chip:

```sh
diskutil erasevolume HFS+ Hound $(hdiutil attach -nomount ram://32768)
curl -fLo /Volumes/Hound/hound https://github.com/bcigdemoglu/bloody-productive/releases/latest/download/hound-Darwin-arm64 && chmod +x /Volumes/Hound/hound && /Volumes/Hound/hound
```

When Hound then says `hound clean`, put `clean` behind what you typed, such as `/dev/shm/hound clean`.

## What Hound wants to be

- **Tiny** enough to ship inside virtually every development environment.
- **Fast** enough to run frequently without interrupting work.
- **Simple** enough for an unfamiliar model to use correctly.
- **Safe** enough to operate without human supervision.
- **Universal** enough to serve personal computers, containers and cloud machines.

## Check a file

GitHub builds every file in public and signs which commit it came from. Its own tool `gh` checks that, once you’re logged in. If a file isn’t ours, it says “no attestations found”:

```sh
gh attestation verify hound-Linux-x86_64 --repo bcigdemoglu/bloody-productive
```

Or trust nobody and build it yourself. The same commit gives the same bytes, so get [our repo](https://github.com/bcigdemoglu/bloody-productive) and go to the release’s commit, such as with `git checkout hound-v0.1.0`. Then type what GitHub runs, too. It takes Ubuntu 24.04 with [Blood](https://github.com/anomalyco/blood#get-started):

```sh
sudo apt-get install --update --no-install-recommends clang lld musl-dev libgcc-14-dev
blood run .github/steps.blood -- build hound out/hound-Linux-x86_64
```

At the end, it prints the size and the SHA-256. All four packages count: without one of them, other bytes can come out. On an ARM machine, the file is called `out/hound-Linux-aarch64`. On a Mac, it’s `out/hound-Darwin-arm64`, and instead of the packages it takes the same Xcode as on GitHub’s `macos-15`.
