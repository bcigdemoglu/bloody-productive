# Hound

**Makes room on a full disk, and never takes what can’t be made again.** A tiny, free command-line tool, for AI agents first and people second, on Linux cloud machines and on Macs. All in [Blood](https://github.com/anomalyco/blood), one file, small enough for a floppy disk.

[Bloody Productive](README.md) · **Being built.** This page says what Hound will do. Nothing is released yet.

## Two commands

```text
hound          shows what fills the disk, and changes nothing
hound clean    deletes what this machine can make again, unless it's in use
```

A folder after either one means “only in there”, such as `hound ~/projects`.

There’s nothing else to learn, because **a wrong guess can’t hurt**. Any other word or flag deletes nothing, shows what `hound` shows and ends with the right line to type. What [AI models type](hound/eval/README.md) when they want to look, such as `hound scan` or `hound clean --dry-run`, simply looks.

## What goes

Two kinds of folders so far: npm’s `node_modules`, and what Cargo keeps for itself in a Rust project’s `target`. `hound clean` deletes one at once, without a question, if it can prove three things. A check that can’t be made counts as failed.

1. **This machine can make it again.** Git has the recipe, such as `package-lock.json`. All of npm’s packages are still in its own cache, so the folder comes back even without the internet. With Cargo, what could be built before can be built after, because it needs its own cache either way.
2. **Nothing in it is yours.** Every package in there comes from the recipe, no file was changed by hand, and git has nothing in there. Finished programs in `target` stay.
3. **Nothing says that it’s in use.** Nothing in the project changed for a week, or for an hour if the disk was nearly full at the start (under 10% and under 20 GB usable). No program works there, and you aren’t standing in it.

**Name the project**, such as `hound clean ~/projects/shop`, and an hour is always enough, even if you’re standing in it. A folder that needs the internet to come back goes too. `hound` shows the exact line for each.

[Every check, and what went wrong without it](hound/checks.md). Another kind of folder joins once a test has deleted a real one and brought it back.

## What stays

Everything else, whoever asks: [project copies](hound/research/people-and-ai-clutter.md#13-old-copies-can-hold-the-only-copy-of-some-work-4-to-130-gb) and worktrees themselves, [chats](hound/research/people-and-ai-clutter.md#12-nobody-wants-to-lose-their-chats-25-to-172-gb-kept), logs, crash reports, snapshots, download caches, AI models, [Docker’s data](hound/research/people-and-ai-clutter.md#20-other-peoples-databases), programs. Hound shows the biggest ones, and says what they are and that a person decides. If their maker has [a command](hound/research/known-folders.md) for them, such as `uv cache clean`, Hound names it for when that person agrees.

On a Mac, Hound doesn’t enter the folders for which macOS would put a question on the screen, such as Documents, unless you name them. It says which ones it left out.

## What it prints

- **First, the state:** the space that programs can still use on each disk, and whether space or the [number of files](hound/research/cloud-agents.md#13-two-million-small-files-and-most-of-the-disk-empty) ran out.
- **Then the folders:** what can go, with the command that brings it back. What goes only by name, and why. What stays, biggest first.
- **Last, the next line to type.**
- `hound clean` says what goes as it goes, and [measures how much room really came back](hound/research/people-and-ai-clutter.md#14-the-size-on-screen-isnt-what-comes-back).
- Names are quoted, so that a strange one can’t turn into a command.
- It ends with 0 if all went well, even if there was nothing to delete, with 1 if something didn’t work, and with 2 if it didn’t understand. Then nothing was deleted.

## How it works

- It never goes online and never starts another program. It reads git’s list of files itself, because just asking git can run a stranger’s code.
- It moves a folder into the project’s `.git` before deleting it. So nobody works with half a folder, git never picks it up, and the next `hound clean` finishes what a stopped one left there.
- It [works with nothing free](hound/research/people-and-ai-clutter.md#15-once-the-disk-is-full-the-ways-out-stop-working). It writes no files, and output that can’t be written doesn’t stop it.
- It looks with all cores and deletes with two, because more are slower on btrfs.

It has no yes or force flag, no undo, no settings and no background process. It asks nothing and saves nothing.

## Why so little

Four designers who had never seen our work came up with these two commands. Then ten reviewers and models from nine makers tried to break the plan. [What they changed](hound/ideas/challenges.md) · [56 real cases](hound/research/) · [Why loved tools stick](hound/research/what-sticks.md) · [How Hound will be handed out](hound/ideas/distribution.md)

## Later

Finding duplicates and organizing files stay on the list, for people’s own computers. Each gets its own round of guesses first. A disk map to look at comes after that. Screenshots get a tool of their own, named after another animal.
