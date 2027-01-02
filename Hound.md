# Hound

**Shows what fills a disk, and deletes what can come back: npm’s packages, most of what Cargo builds, and what’s old in Go’s build cache, so far.** A tiny, free command-line tool, for AI agents first and people second, on [Linux cloud machines](hound/research/where-agents-run.md) and on Macs with an Apple chip. All in [Blood](https://github.com/anomalyco/blood), one file under 1 MB for each system. npm’s package has all three, 1.3 MB to download, and even that fits on a floppy disk.

[Bloody Productive](README.md) · [Get Hound](hound/install.md) · Everything on this page works, except for what’s under “Later”. We’ve tried `hound clean` on cloud machines and on GitHub’s Macs. One person has told us about a Mac of their own: 500 MB more room within two minutes, and no damage that they noticed.

## What you can type

```text
hound             shows what fills the disk, and changes nothing
hound clean       deletes what this machine can make again, unless it's in use
hound feedback    says where to report a problem with Hound
```

**The first two look at the whole machine,** or only in the folder behind them, such as `hound ~/projects`. They leave out [network drives](hound/checks.md#where-it-is-and-who-uses-it), unless you name one. While `/` or the disk you’re on is nearly full, they also leave out other disks that have room. `hound` names both. If only the disk you’re on is full, `hound /` shows them all. If you’re on a disk in memory, one under 2 GB or a Windows drive, only `/` counts. `hound clean` checks everything again and then deletes at once, without a question. With `hound clean ~/projects`, it deletes only in there, but still looks through the whole machine, because somebody out there may use npm’s packages from in there. On GitHub’s Macs, with two million files, that takes about half a minute. `hound feedback` sends nothing by itself.

Type them without `sudo`. With it, you could delete other people’s packages, too. And on Linux, Hound then looks into root’s npm cache instead of yours, so in a project that you name, it could miss a change of yours.

There’s nothing else to learn, because **a word that Hound doesn’t know can’t hurt**. Hound then deletes nothing, shows what `hound` shows and ends with the right line to type. But if a folder has that name, Hound takes it for the folder: `hound clean docker` cleans in `docker`. What [AI models type](hound/eval/README.md) when they want to look, such as `hound scan` or `hound clean --dry-run`, simply looks, and beside a folder `scan`, `hound clean scan` only looks in there.

If you type an option that Hound doesn’t know, two folders, or one that doesn’t exist, it looks at nothing and only says so. All such messages go to stderr, and the exit code is 2. After `--`, every word is a folder, such as in `hound -- -rf`, and there has to be one. Only a `node_modules` that’s gone counts as an empty folder, because a `hound clean` that somebody stopped may have moved it. `hound --version` says which Hound you have.

## What goes

Three kinds so far: npm’s `node_modules`, four folders that Cargo makes, and what’s old in Go’s build cache. Each folder has to pass three checks. If Hound can’t make one of them, it stays. The first two are about npm here, and [Rust projects](#in-a-rust-project) and [Go](#in-gos-build-cache) come below. A few things no check can see, and [we’ve listed them](hound/checks.md#what-it-cant-see).

1. **This machine can make it again.** Git tracks the recipe, `package-lock.json`, and npm still has every package from it in its own cache. So `npm ci` usually brings the folder back without the internet. What can get in the way, such as a package’s own install script, is on that list, too.
2. **Nothing in it looks like your work.** Every package in there comes from the recipe, git tracks nothing in there, and nobody has changed a file after the install. Where the dates don’t prove that, Hound compares every file with npm’s own archives, if npm’s cache still has them. But what starts with a dot right in `node_modules`, such as `.env`, doesn’t stop Hound, and goes, too.
3. **Nothing says that it’s in use.** For a week, no file in the project changed, and nobody read the packages, as far as the disk notes that. (A Mac’s hardly does.) If the disk was nearly full at the start (under 10% and under 20 GB usable, or nearly out of inodes), an hour is enough, unless git has locked a copy. But if somebody read a package in the last 25 hours that’s older than that, it still takes the week, because most Linux disks note only one reading a day. No program works there, and you didn’t start Hound in there. Other open terminals don’t count.

**Name the project,** such as `hound clean ~/projects/shop`, and Hound is less strict. (`~/projects` alone names none of them.) Then one quiet hour is always enough, even if you’re in there or have just typed `git status`. The packages also go if npm has to download them again, or if Hound can’t see everybody who uses them. A running program, or anything that looks like your work, still stops it. But where Hound says “only dates say that nobody changed it”, npm’s cache doesn’t have everything to compare with. Then a change of yours can go, too, such as one made before a `cp -r`, or within ten minutes after `npm install`.

On a Mac, projects in iCloud or Dropbox also need their name, because the packages then go on your other machines, too. On Linux, Hound doesn’t notice those. And on a machine that shows several disks as one, such as with Unraid or mergerfs, you have to name every project, and by its own disk, such as `/mnt/disk1/shop`. `hound` says which ones do, and why.

### In a Rust project

Four folders go from places such as `target/debug`: `deps`, `incremental`, `.fingerprint`, and `build` without what build scripts wrote in there. Git has to track the `Cargo.toml` beside `target`, and every file needs a name that Cargo or the compiler gives. Finished programs stay, but not those of `cargo test` and `cargo bench`, because they lie in `deps`. In 13 known projects, 79% of `target` went, and all 13 came back without the internet ([measured](https://github.com/bloody-productive/bloody-productive/actions/runs/52782132454)).

The command that built it makes it again, such as `cargo build --release`. It needs the internet if it did before, or if a build script downloads something each time. Hound only goes by names there. So it doesn’t look whether Cargo and its packages are on this machine, and if you changed one of Cargo’s own files by hand, that goes, too, after the quiet week or hour.

### In Go’s build cache

Go keeps what it has compiled in one folder, `~/.cache/go-build`, or on a Mac `~/Library/Caches/go-build`. It had [350 GB](https://golang.org/issue/61484) in one case. Up to Go 1.27, its own cleanup only runs when somebody uses Go, and leaves everything from the last five days.

Hound deletes single results there, and programs that `go run` and `go tool` have left, but only what nobody has needed for a week. If the disk was nearly full at the start, or you name the cache, such as `hound clean ~/.cache/go-build`, an hour is enough, or a day while Go is running. Go itself notes in there when it has needed something. Whatever it misses later, it makes again, and needs the internet for that only if it would have needed it anyway. What fuzzing has found stays, because it exists nowhere else.

[Every check, and what went wrong without it](hound/checks.md). Another kind of folder joins once a test has deleted a real one and brought it back.

## What stays

Everything else, whoever asks: [project copies](hound/research/people-and-ai-clutter.md#13-old-copies-can-hold-the-only-copy-of-some-work-4-to-130-gb) and worktrees themselves, what pnpm, Yarn or Bun put into a project, finished Rust programs, [chats](hound/research/people-and-ai-clutter.md#12-nobody-wants-to-lose-their-chats-25-to-172-gb-kept), logs, crash reports, snapshots, download caches, AI models, [Docker’s data](hound/research/people-and-ai-clutter.md#20-other-peoples-databases), programs. Hound shows the biggest ones, says what the best known are, and that a person decides. For some of them, Hound names [their maker’s command](hound/research/known-folders.md), such as `uv cache clean`, for when that person agrees. Big deleted files that a program still has open are on the list, too, because their room only comes back once it lets go of them.

On a Mac, Hound doesn’t enter the folders for which macOS would put a question on the screen, such as Documents, unless you name them. It says which ones it left out. And in a container, it leaves out what came with the image, because deleting that frees nothing.

## What it prints

This is from [our race](hound/race/README.md), on a machine full of leftovers from AI agents, with today’s words. Each “…” stands for lines that we left out:

```text
$ hound
358 MB usable on /, 9.4 GB used (97%). Nearly full.

"hound clean" checks again and then deletes these without asking, 3.3 GB. Hound found nothing changed by hand in them,
no program running in these projects, and no change there for at least an hour:
   619 MB  /home/ada/.codex/worktrees/3f1c/bootstrap/node_modules    "npm ci" next to it brings it back from npm's cache, still has to be compared with npm's files
   619 MB  /home/ada/.cursor/worktrees/bootstrap/qjx/node_modules    "npm ci" next to it brings it back from npm's cache, still has to be compared with npm's files
   …

In use, so not now, 619 MB:
   619 MB  /home/ada/code/bootstrap/node_modules    node (process 33) is running in there. A person decides.

Hound leaves the rest alone, 5.5 GB. A person decides what goes. Biggest first:
   2.3 GB  /home/ada/.cache/huggingface/hub    AI models and datasets from Hugging Face.
           2.3 GB of that is one file: /home/ada/.cache/huggingface/hub/models--Qwen--Qwen3-4B-GGUF/blobs/6a1d3f0c
           If they agree, the folder can go. Then whatever is needed has to be downloaded again.
   …
   201 MB  /home/ada/code/axios/node_modules    node_modules/follow-redirects/index.js was changed after npm put it there
   …

Next: hound clean

$ hound clean
…
3.7 GB usable on / now, 3.3 GB more.
…
```

- **First, the state:** the space that programs can still use on each disk, and whether space or the [number of files](hound/research/cloud-agents.md#13-two-million-small-files-and-most-of-the-disk-empty) ran out.
- **Then the folders:** what can go, with the command that brings it back. What goes only by name, and why. What’s in use. What stays, biggest first. Under a project, there’s also what takes the most in there and isn’t in git’s list of files. That was built or downloaded, or it’s the only copy, and Hound can’t tell which.
- **Last, what to do next.**
- `hound clean` says what goes as it goes, and measures how much room really came back, because [that isn’t always the size on the screen](hound/research/people-and-ai-clutter.md#14-the-size-on-screen-isnt-what-comes-back).
- Names are quoted, so that a strange one can’t turn into a command.
- It ends with 0 if all went well, even if there was nothing to delete. It ends with 2 if it didn’t understand you, couldn’t open the folder that you named, or gave up on one that never opened. Then nothing was deleted. For everything else that didn’t work, it’s 1, such as when `hound clean` can’t find out which programs are running.

## How it works

- It never goes online and never starts another program. (With npm, a small shell script first picks the file for your system. For that it starts `uname`, `readlink` and `dirname`, and `sysctl` on a Mac that calls itself an Intel one.) It reads git’s list of files itself, because just asking git can run a stranger’s code.
- It starts in under a millisecond. On one of GitHub’s machines with four processors, a file built like the one for the release looked through ten npm projects with 268,000 files and folders in 1.1 seconds, with nothing of them in memory yet, and took 8 MB of memory. `du` needed about four times as long. In a tiny folder, `du` is quicker: Hound also looks at every running program, so even an empty one took it about 30 milliseconds. That was [the slowest of four machines](https://github.com/bloody-productive/bloody-productive/actions/runs/52366374052). `hound clean` took 84 milliseconds there for a project with 50 small packages. With the name of the folder around it, it took [up to 0.84 seconds](https://github.com/bloody-productive/bloody-productive/actions/runs/52369978144) on others, because it first looks through the whole machine for whoever borrows from there.
- It moves a folder out of the way before deleting it: npm’s into the project’s `.git`, where git never picks it up, and Cargo’s to another name beside the old one. So nobody works with half a folder, and the next `hound clean` finishes what a stopped one left there. Only Cargo’s `build` goes where it is, so after a stop, the rest of that has to wait for a quiet week again, or an hour if you name the project, and on a disk so full that nothing can move, so do the first files of the others.
- It works with nothing free, when [other ways out stop working](hound/research/people-and-ai-clutter.md#15-once-the-disk-is-full-the-ways-out-stop-working). It writes no files, and output that can’t be written doesn’t stop it. Only the few files that it reads, such as `package-lock.json`, get a new reading date.

It has no yes or force flag, no settings, no list of projects to spare, and no background process. It asks nothing and saves nothing. It doesn’t follow [our own rules](README.md#what-every-tool-should-do) everywhere, either. There’s no undo, because kept copies would free nothing. And there’s no JSON, because none of the AI models has asked for any yet.

## Why so little

Four AI agents that had never seen our work each designed such a tool, and all four came up with `hound` and `hound clean`. Then eight more, and models from nine makers, tried to break the plan. [What they changed](hound/ideas/challenges.md) · Real cases from [cloud agents](hound/research/cloud-agents.md) and [people’s own computers](hound/research/people-and-ai-clutter.md) · [Why loved tools stick](hound/research/what-sticks.md) · [Why npm, Homebrew and no install script](hound/ideas/distribution.md)

## Later

1. **What Yarn, pnpm and Bun install.** We [tried them by hand](hound/ideas/pnpm-yarn-bun.md). Yarn 4 comes first, because nearly everything becomes free there. With pnpm and Bun, only 6 to 7% does, because all projects share one store.
2. **Duplicates and messy folders,** on people’s own computers. We [looked into duplicates](hound/ideas/duplicates.md): much of what looks like a copy isn’t one, so Hound would only show them. Messy folders get their own round of guesses first.
3. **A disk map** to look at.

Screenshots get a tool of their own, named after another animal.
