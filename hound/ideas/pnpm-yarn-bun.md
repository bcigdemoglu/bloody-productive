# Could Hound clear what Yarn, pnpm and Bun install?

[Hound](../../Hound.md) deletes npm’s `node_modules` if it can prove that everything comes back and nobody uses it.

**With Yarn, the same works. With pnpm and Bun, it’s the wrong place to look.** We’d build them in this order:

1. **Yarn 4,** where a project sets `nodeLinker: node-modules`. 12 of the 14 known projects we looked up do. It’s the closest to npm, and deleting gave everything back on each disk we tried.
2. **Yarn 1.** It’s about as much work, but where files can share their room, little comes back.
3. **pnpm, then Bun,** with another idea. Their packages are mostly second names for files in a store that all projects share. Deleting 18 GB of them freed 7%.

Each Yarn takes roughly 100 lines. That’s a guess: npm’s own part has 82, and our throwaway check in Python took 38 for Yarn 4 and 37 for Yarn 1. It let 7 of 11 untouched projects go. React Native rightly stayed, because its install rewrites its own recipe, and so did Babel, which sets another `nodeLinker`. Electron Forge and Relay only stayed because the check is rough. In two projects, it found whatever we changed or added, but not a deleted file. Whichever comes first also has to [make room for a second tool](cargo.md#a-seam-for-more-tools).

## What we measured

On December 26, 2026, we installed 33 known projects on Linux, deleted their packages and installed them again with the network cut off. All 33 came back, in 44 seconds at most. Only the tools’ own notes, caches, leftovers of install scripts and a few links in `.bin` differed. The versions: Yarn 1.22.22 and 4.19.0, pnpm 10.34.10, 11.29.1 and 12.31.0, Bun 1.5.0, Node 22.24.0.

**Numbers with a link are somebody else’s. All others are ours.**

| What deleting `node_modules` frees | ext4, by link counts | btrfs, by `df`, 1 to 3 projects | XFS, the same ones |
|---|---|---|---|
| Yarn 4 (6 projects, 3.5 GB) | everything | 98% | everything |
| Yarn 1 (7 projects, 6.1 GB) | everything | 13 and 25% | 4 and 8% |
| pnpm (15 projects, 10.3 GB) | 2 to 19%, 7% in all | 1 to 10% | up to 3% |
| Bun (5 projects, 7.9 GB) | 1 to 19%, 6% in all | 2% | 1% |

## What each one needs that npm’s rules don’t have

**Yarn 4**
- **Two readers.** Its list, `node_modules/.yarn-state.yml`, names every package and every place, like npm’s. The checksums are in `yarn.lock`. Neither is JSON.
- **An exception for install scripts.** Yarn runs them after it has written the list, so what they make is newer. In Electron Forge, that was 33 files and folders.
- **Its own cache,** in the home folder or [in the project](https://yarnpkg.com/configuration/yarnrc#enableGlobalCache). Packages for other systems can be missing there, and `yarn.lock` says which those are.
- With Yarn’s default, [Plug’n’Play](https://yarnpkg.com/features/pnp), there is no `node_modules`: programs run right out of the cache.

**Yarn 1**
- **Another proof that nothing else is in there.** Its list, `node_modules/.yarn-integrity`, doesn’t say where packages are. So each one’s `package.json` has to name a version that `yarn.lock` has.
- **Its own cache,** which has packages for other systems too.

**pnpm and Bun**
- **A look at the store and all its projects.** pnpm’s store lists them, Bun’s cache doesn’t. What has two names can’t get lost, but frees nothing. What frees something has only one, and may be the only copy.
- **Another sign of use.** Hound waits until no file has had a new date for a week. But installing a second copy of a project gave 82 to 100% of the first one’s files a new date, in all 20 projects.
- **For Bun, a proof that the folder is whole.** It leaves no list in there.

## What people lose if we get it wrong

All of this happened in our tests:

- **Yarn 4:** changes and packages made by hand. `yarn install` didn’t notice any. If a package comes from a local file (`file:`) and that’s gone, nothing comes back at all, as with pnpm.
- **Yarn 1:** the same changes, and `yarn check --integrity` says all is well. What somebody connected with `yarn link` comes back as the published version, without a word.
- **pnpm:** a half-finished `pnpm patch`, because pnpm keeps it in `node_modules/.pnpm_patches`. And without `~/.cache/pnpm`, versions 11 and 12 bring nothing back offline, even with a full store.
- **Bun:** a half-finished `bun patch`, because that’s right in the package.

With pnpm and Bun on ext4, somebody who edits a package in one project changes it in all of them. With Bun, even a new project gets the edit.

## Where the room really is

- **Yarn 4:** [about 50 copies for agents, 0.7 GB each, disk 99% full](https://github.com/YaleComputerSociety/ylabs/issues/6113).
- **Yarn 1:** [840 MB to install, 626 MB free](https://github.com/givelotus/rapture/issues/427).
- **Bun:** [71.6 GiB in 949 copies](https://github.com/alex-mextner/ubuntu-tweaks/issues/270) that shared nothing, because the cache was mounted separately.
- **pnpm:** [89 GB in 337 stores](https://github.com/Luke-Bradford/mission-control/issues/979), one for each copy.

So pnpm and Bun fill disks where they *don’t* share. By its code, `hound` already shows that, because it counts a file with several names only once.

**The idea for pnpm:** delete the packages of unused projects, then leave the store to `pnpm store prune`. With two projects, the first half left the store at 367 MB, and the prune took it to 209. The other project stayed whole, but the first now needs the internet to come back.

## Not tried

Macs and Windows, private registries, packages from git, Yarn’s `nmMode: hardlinks-global`, and `hound` on any of these projects. None of this is built.
