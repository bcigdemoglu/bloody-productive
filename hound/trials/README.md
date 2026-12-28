# The trials

Hound deletes things on machines where nobody is watching. So before it may be released, it has to get through this: a messy little machine full of traps, real `hound clean` runs, and a close look at what’s gone and what’s still there.

## Run them

You need Linux and root, with `git`, `npm`, `cargo`, `strace` and `musl-dev`. Installing the test projects needs the internet, the rest doesn’t. It takes about five minutes and a gigabyte of memory.

```sh
blood run .github/steps.blood -- build hound out/hound
blood run .github/steps.blood -- build hound/trials out/trials
cd hound/trials && ../../out/trials ../../out/hound
```

If it ends with 0, nothing was lost. Otherwise it says in one line each what was. Without a path, only the traps themselves are tested.

**Your own files are safe.** `hound clean` looks at the whole machine, so the trials never start it on yours. They build a small machine out of two disk images, and Hound gets that as its root folder, with programs, mounts and a network of its own. Before every single run, a program inside checks that nothing else can be reached. If it can, nothing starts. Your system’s log will show errors on a disk called `loop` with a number: that’s ours, and it has a bad spot on purpose.

## What Hound has to do

1. **Clean.** The packages go from every project where all is in order, and no other file changes on the whole machine. Then they have to come back without the internet, byte for byte.
2. **Leave every trap alone,** with plain `hound clean`, and when somebody names the project or the folder above it. One trap is a server that still writes into a log after somebody has deleted it: `hound` has to show that log, and `hound clean` must leave the server alone.
3. **Forgive.** Every [command that AI models guessed](../eval/README.md) changes nothing, except for `hound clean` itself, and ends with a line that works.
4. **Have bad luck.** It gets killed halfway, or started twice at once. The disk is completely full. Nobody reads what it says. Somebody changes a package at the last moment.

What it can’t do yet is on the list `NOT_THERE_YET` in [`cases.blood`](cases.blood). As soon as it can, the trials fail until that word is gone, so nobody can forget it.

## Add a trap

A trap is a project whose packages must stay. Add it to the list in [`cases.blood`](cases.blood): a name, one thing that’s different from a project that may go, and what would be lost.

```blood
Case { name: "notes", goes: .Never, loss: "a file that somebody put beside the packages", change: ["cp src/index.js node_modules/notes.js"] },
```

Everything else stays in order, so that only one check stands between Hound and the loss. All files are 60 days old. If yours needs a newer one, a broken one, a running program or a mount, there are `dates`, `broken`, `near` and `start`. `/mnt` is a second disk. What a trap puts in `~/memory` turns up in `/tmp`, which is in memory, so nothing in there can be old.

**A trap that can’t snap is worthless.** That’s why every run also starts cleaners from [`pretend.blood`](pretend.blood) that forget one check each. If only `rm -rf` falls into your trap, the run fails until you add one that does too. The careful one, which forgets nothing, has to get through.
