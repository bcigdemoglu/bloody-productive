# Hound

**Shows what fills a disk, and deletes what can come back: npm’s packages, so far.** A tiny, free command-line tool, for AI agents first and people second, on Linux cloud machines and on Macs. All in [Blood](https://github.com/anomalyco/blood), one file, small enough for a floppy disk.

[Bloody Productive](README.md) · [Get Hound](hound/install.md) · **It isn’t released yet.** Everything on this page works, except for what’s under “Later”.

## What you can type

```text
hound             shows what fills the disk, and changes nothing
hound clean       deletes what this machine can make again, unless it's in use
hound feedback    says where to report a problem with Hound
```

A folder after the first two means “only in there”, such as `hound ~/projects`. `hound feedback` sends nothing by itself.

There’s nothing else to learn, because **a wrong guess can’t hurt**. Any other word or flag deletes nothing, shows what `hound` shows and ends with the right line to type. What [AI models type](hound/eval/README.md) when they want to look, such as `hound scan` or `hound clean --dry-run`, simply looks.

## What goes

One kind of folder so far: npm’s `node_modules`. `hound clean` deletes one at once, without a question, if it can prove three things. A check that can’t be made counts as failed.

1. **This machine can make it again.** Git has the recipe, `package-lock.json`, and npm still has every package from it in its own cache. So `npm ci` brings the folder back, even without the internet.
2. **Nothing in it is yours.** Every package in there comes from the recipe, no file was changed by hand, and git has nothing in there.
3. **Nothing says that it’s in use.** For a week, no file in the project changed and nobody read the packages. If the disk was nearly full at the start (under 10% and under 20 GB usable, or nearly out of inodes), an hour is enough. No program works there, and you aren’t standing in it.

**Name the project**, such as `hound clean ~/projects/shop`, and an hour is always enough, even if you’re standing in it or have just typed `git status` there. A folder that needs the internet to come back goes too. `hound` says which ones need their name, and why.

[Every check, what went wrong without it, and what Hound can’t see](hound/checks.md). Another kind of folder joins once a test has deleted a real one and brought it back.

## What stays

Everything else, whoever asks: [project copies](hound/research/people-and-ai-clutter.md#13-old-copies-can-hold-the-only-copy-of-some-work-4-to-130-gb) and worktrees themselves, what pnpm, Yarn, Bun or Cargo put into a project, [chats](hound/research/people-and-ai-clutter.md#12-nobody-wants-to-lose-their-chats-25-to-172-gb-kept), logs, crash reports, snapshots, download caches, AI models, [Docker’s data](hound/research/people-and-ai-clutter.md#20-other-peoples-databases), programs. Hound shows the biggest ones, and says what they are and that a person decides. For some of them, Hound names [their maker’s command](hound/research/known-folders.md), such as `uv cache clean`, for when that person agrees.

On a Mac, Hound doesn’t enter the folders for which macOS would put a question on the screen, such as Documents, unless you name them. It says which ones it left out.

## What it prints

- **First, the state:** the space that programs can still use on each disk, and whether space or the [number of files](hound/research/cloud-agents.md#13-two-million-small-files-and-most-of-the-disk-empty) ran out.
- **Then the folders:** what can go, with the command that brings it back. What goes only by name, and why. What’s in use. What stays, biggest first.
- **Last, the next line to type.**
- `hound clean` says what goes as it goes, and [measures how much room really came back](hound/research/people-and-ai-clutter.md#14-the-size-on-screen-isnt-what-comes-back).
- Names are quoted, so that a strange one can’t turn into a command.
- It ends with 0 if all went well, even if there was nothing to delete, with 1 if something didn’t work, and with 2 if it didn’t understand or gave up. Then nothing was deleted.

## How it works

- It never goes online and never starts another program. It reads git’s list of files itself, because just asking git can run a stranger’s code.
- It moves a folder into the project’s `.git` before deleting it. So nobody works with half a folder, git never picks it up, and the next `hound clean` finishes what a stopped one left there. Only if a disk is so full that nothing can move, the first packages go where they are.
- It [works with nothing free](hound/research/people-and-ai-clutter.md#15-once-the-disk-is-full-the-ways-out-stop-working). It writes no files, and output that can’t be written doesn’t stop it.
- It looks with all cores and deletes with two, because more are slower on btrfs.

It has no yes or force flag, no undo, no settings and no background process. It asks nothing and saves nothing.

## Why so little

Four designers who had never seen our work came up with `hound` and `hound clean`. Then ten reviewers and models from nine makers tried to break the plan. [What they changed](hound/ideas/challenges.md) · [56 real cases](hound/research/) · [Why loved tools stick](hound/research/what-sticks.md) · [Why npm, Homebrew and no install script](hound/ideas/distribution.md)

## Later

1. **What Cargo builds.** We [tried it by hand](hound/ideas/cargo.md) on 12 known Rust projects: 82% of `target` could go, and all 12 came back without the internet.
2. **What Yarn 1 installs.** It [came back the same](hound/checks.md) when we tried it by hand. But Yarn has a recipe and a cache of its own, and Hound has to learn both. And on disks where files can share their room, such as btrfs, [much less comes back](hound/ideas/cargo.md) than the folder’s size. Yarn 4 puts no packages into a project by default.
3. **What pnpm and Bun install.** Deleting that freed only 2 to 7% of its size with pnpm and 1 to 19% with Bun, because the files live on in a store that all projects share. So Hound would have to look at all of them together.
4. **Duplicates and messy folders,** on people’s own computers. Each gets its own round of guesses first.
5. **A disk map** to look at.

Screenshots get a tool of their own, named after another animal.
