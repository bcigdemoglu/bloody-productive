# Get Hound

**[Hound](https://github.com/bloody-productive/bloody-productive/blob/main/Hound.md) intends to become the standard filesystem maintenance tool for autonomous agents.** So far, it shows what fills a disk, and deletes what can come back: npm’s packages, most of what Cargo builds, and what’s old in Go’s build cache. It’s for AI agents, and for people too.

## Install it and tell your agents

Do both, because agents don’t notice by themselves that Hound is there. First, type one of these:

| You have | Type |
| --- | --- |
| npm, on Linux, in WSL 2 or on a Mac with an Apple chip | `npm install -g @bloody-productive/hound` |
| Homebrew, on Linux with a compiler or on a Mac with an Apple chip | `brew install bloody-productive/tap/hound` |
| Neither, on Linux | `curl -fLo /usr/local/bin/hound https://github.com/bloody-productive/bloody-productive/releases/latest/download/hound-Linux-$(uname -m) && chmod +x /usr/local/bin/hound` |

If npm says `EACCES`, put `sudo -H` in front. The `-H` keeps root’s files out of your npm cache. Where there’s no `sudo`, such as in the `node` images, type `npx @bloody-productive/hound` instead of `hound`. The line with `curl` is for root. If you aren’t, put `sudo` in front of `curl` and `chmod`.

Then put this line into your `AGENTS.md` or `CLAUDE.md`. If you need `npx`, write `npx @bloody-productive/hound` both times instead of `hound`. If you have no npm, write your own line from above instead of npm’s:

```text
Disk full? Type `hound`. It shows what fills the disk and changes nothing. `hound clean` deletes only what this machine can make again, unless it's in use. Not installed? `npm install -g @bloody-productive/hound`. Ask before you make room any other way.
```

With this line, your agents may type `hound clean` without asking you, and that looks at the whole machine. If they name a project, such as `hound clean ~/projects/shop`, Hound is [less strict](https://github.com/bloody-productive/bloody-productive/blob/main/Hound.md#what-goes), and also deletes packages that npm has to download again. It can then miss a change of yours in them. If you’d rather be asked, add “Ask before `hound clean`, too.” If git also takes that file to cloud machines, where nobody has to ask, add “On a Mac, ask before `hound clean`, too.” instead. In Codex’s sandbox, it deletes no packages, because Hound may not write into `.git` there, and on Linux, it can’t see who uses them. Then type it yourself.

For cloud agents, your line belongs into the setup of their machine, and in a Dockerfile above `USER`. Once the disk is full, there may be no room left to install anything. A Dockerfile without npm only needs this. On ARM, write `aarch64` instead of `x86_64`:

```dockerfile
ADD --chmod=755 https://github.com/bloody-productive/bloody-productive/releases/latest/download/hound-Linux-x86_64 /usr/local/bin/hound
```

Then type `hound`, without `sudo`. It changes nothing, and its last line says what to do next. What `hound clean` deletes comes back with `npm ci` in the folder where it was, or in a Rust project with `cargo build`, usually without the internet. Go makes what it misses by itself. [What can get in the way](https://github.com/bloody-productive/bloody-productive/blob/main/hound/checks.md#what-it-cant-see) is mostly a package’s own install or build script.

If something goes wrong, [tell us](https://github.com/bloody-productive/bloody-productive/issues). `hound feedback` shows that address, too. And if it made room, [tell everybody](https://github.com/bloody-productive/bloody-productive/discussions/new?category=show-and-tell).

What AI models did on the same messy machine, with Hound and without it, is in [our race](https://github.com/bloody-productive/bloody-productive/blob/main/hound/race/README.md), with the lines they typed.

Hound is one small file for each system: Linux 4.18 or later, on x64 or arm64, and macOS 15 or later on an Apple chip. We try `hound clean` on GitHub’s Macs, and know of one person so far who typed it on their own. It made 500 MB of room within two minutes, and they noticed no damage, but we don’t know what else was on that Mac. **There’s no install script, and there never was.** If a page or a chat gives you one, it isn’t ours. Neither are npm’s plain `hound` and `hound-cli`. So if you only want to try it with `npx`, type the whole name every time: `npx @bloody-productive/hound`.

**On Windows, Hound works in WSL 2,** on Linux’s own disk ([tried on GitHub’s Windows](https://github.com/bloody-productive/bloody-productive/actions/runs/51950333786)). The free space that it shows there is Linux’s, usually about a terabyte, [even if C: has less](https://learn.microsoft.com/en-us/windows/wsl/disk-space). Once C: is nearly full, `hound` says so, unless you’ve told WSL to use `virtiofs`. And what it deletes only makes room on C: once you’ve typed `wsl --shutdown` in Windows, which also ends everything that’s running in there, and then [`compact vdisk`](https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/compact-vdisk) in `diskpart`, for WSL’s [disk file](https://learn.microsoft.com/en-us/windows/wsl/disk-space#how-to-locate-the-vhdx-file-and-disk-path-for-your-linux-distribution). [When we tried that](https://github.com/bloody-productive/bloody-productive/actions/runs/51944284998), after `sudo fstrim /` in Linux, C: got it all back. Hound leaves everything under `/mnt/c` alone, because it [can’t see Windows’ programs](https://github.com/bloody-productive/bloody-productive/blob/main/hound/checks.md#where-it-is-and-who-uses-it).

## When the disk is already full

npm and Homebrew need room themselves. These lines put Hound into memory instead, and after a restart it’s gone.

Linux:

```sh
curl -fLo /dev/shm/hound https://github.com/bloody-productive/bloody-productive/releases/latest/download/hound-Linux-$(uname -m) && chmod +x /dev/shm/hound && /dev/shm/hound
```

“Permission denied” is normal in Docker. Type this there. If you aren’t root, put `sudo` in front of `curl` and `chmod`:

```sh
curl -fLo /dev/hound https://github.com/bloody-productive/bloody-productive/releases/latest/download/hound-Linux-$(uname -m) && chmod +x /dev/hound && /dev/hound
```

No `curl`, but npm? Then root can type this in Docker:

```sh
npm_config_cache=/dev/npm npm install -g --prefix /dev/npm @bloody-productive/hound && /dev/npm/bin/hound
```

In Docker without root or `sudo`, Hound has to be there before the disk is full.

Mac with an Apple chip. The first line makes a small disk in memory, and erases nothing on your real one:

```sh
diskutil erasevolume HFS+ Hound $(hdiutil attach -nomount ram://32768)
curl -fLo /Volumes/Hound/hound https://github.com/bloody-productive/bloody-productive/releases/latest/download/hound-Darwin-arm64 && chmod +x /Volumes/Hound/hound && /Volumes/Hound/hound
```

When Hound then says `hound clean`, type the path instead, such as `/dev/shm/hound clean` or `/dev/npm/bin/hound clean`.

## What’s new

**0.4.0.** To get it, type the same line as above, or `brew upgrade hound`. `hound` now says more about what it finds, and `hound clean` still goes by the same rules.

- For each big project, `hound` says what’s in there and not in git, biggest first. That’s what somebody built or downloaded, or the only copy.
- It says what nine more folders are, such as Gradle’s downloads, Xcode’s build files, and backups of iPhones.
- If the disk you’re on is nearly full, both leave out disks that have room, such as `/`.
- It [could take gigabytes of memory](https://github.com/bloody-productive/bloody-productive/issues/96) while a program ran in a folder with hundreds of very long links. Where it took more than 8 GB in our test, it’s 36 MB now.

**0.3.1.** If you use Rust, please don’t stay on an older one.

- While a program runs in a project whose `target` is a link to a build elsewhere, that build now stays. With 0.2.0 and 0.3.0, [parts of it could go](https://github.com/bloody-productive/bloody-productive/issues/92) if you named the folder with the build, or if a nearly full disk had it and the program was on another one. `cargo build` makes those parts again.
- On a completely full disk with btrfs, `hound clean` [sometimes stopped](https://github.com/bloody-productive/bloody-productive/issues/89) halfway through a project’s packages. Now it deletes one thing at a time on btrfs, which is also quicker there. In a container, Hound may not see that it’s on a btrfs, so there it can still happen.
- If most of a big folder is one file, Hound names that file.

**0.3.0**

- It also clears Go’s build cache of whatever nobody has needed for a week. On a nearly full disk, or if you name the cache, that’s an hour, or a day while Go is running.
- It notices a few more ways in which something uses a project’s packages, such as a link to all of npm’s folder, or a submodule whose files are somewhere else.

**0.2.0**

- It also clears most of what Cargo builds. In 13 known Rust projects, that was 79% of `target`. Finished programs stay, and `cargo build` makes the rest again, usually without the internet.
- It finds npm’s cache if somebody has moved it, so more packages can go.
- It looks more closely at what a stopped `hound clean` left, before it deletes that.

## What Hound wants to be

- **Tiny** enough to ship inside virtually every development environment.
- **Fast** enough to run frequently without interrupting work.
- **Simple** enough for an unfamiliar model to use correctly.
- **Safe** enough to operate without human supervision.
- **Universal** enough to serve personal computers, containers and cloud machines.

## Check a file

GitHub builds every file in public and signs which commit it came from. Its own tool `gh` checks that, once you’re logged in. If a file isn’t ours, it says “no attestations found”:

```sh
gh attestation verify hound-Linux-x86_64 --repo bloody-productive/bloody-productive
```

Or trust nobody and build it yourself. The same commit gives the same bytes, so get [our repo](https://github.com/bloody-productive/bloody-productive) and go to the release’s commit, such as with `git checkout hound-v0.4.0`. Then type what GitHub runs, too. It takes Ubuntu 24.04, and the second line gets the right version of [Blood](https://github.com/anomalyco/blood):

```sh
sudo apt-get install --update --no-install-recommends clang lld musl-dev libgcc-14-dev
sh .github/install-blood.sh
blood run .github/steps.blood -- build hound out/hound-Linux-x86_64
```

At the end, it prints the size and the SHA-256. The release’s page shows both, too, because GitHub [adds them to every file by itself](https://github.blog/changelog/2025-06-03-releases-now-expose-digests-for-release-assets/). All four packages count, and so does a fresh copy of the repo: otherwise, other bytes can come out. On an ARM machine, the file is called `out/hound-Linux-aarch64`. On a Mac, it’s `out/hound-Darwin-arm64`, and instead of the packages it takes the same Xcode as on GitHub’s `macos-15`.
