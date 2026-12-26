# Could Hound clear what Yarn, pnpm and Bun install?

[Hound](../../Hound.md) deletes npm’s `node_modules` if it can prove that everything comes back and nobody uses it.

**With Yarn, the same works. With pnpm and Bun, it’s the wrong place to look.** We’d build them in this order:

1. **Yarn 4,** where a project sets `nodeLinker: node-modules`. 12 of the 14 known projects we looked up do. It’s the closest to npm, and deleting gave everything back on each disk we tried.
2. **Yarn 1.** It’s about as much work, but where files can share their room, little comes back.
3. **pnpm and Bun,** with another idea. Their packages are mostly second names for files in a store that all projects share. Deleting 18 GB of them freed 7%.

Each Yarn takes roughly 100 lines. That’s a guess: npm’s own part has 82, and our throwaway check in Python took 38 for Yarn 4 and 37 for Yarn 1. The first one also needs [the seam for more tools](cargo.md#a-seam-for-more-tools).

## What we measured

On December 26, 2026, we installed 33 known projects on Linux, deleted their packages and installed them again with the network cut off. All 33 came back, in 44 seconds at most. What differed were the tools’ own notes, caches, and leftovers of install scripts. The versions: Yarn 1.22.22 and 4.19.0, pnpm 10.34.10, 11.29.1 and 12.31.0, Bun 1.5.0, Node 22.24.0.

**Numbers with a link are somebody else’s. All others are ours.**

| What deleting `node_modules` frees | ext4, by link counts | btrfs, by `df` | XFS, by `df` |
|---|---|---|---|
| Yarn 4 (6 projects, 3.5 GB) | everything | 98% | everything |
| Yarn 1 (7 projects, 6.1 GB) | everything | 13 and 25% | 4 and 8% |
| pnpm (15 projects, 10.3 GB) | 2 to 19%, 7% in all | 1 to 10% | 1 to 3% |
| Bun (5 projects, 7.9 GB) | 1 to 19%, 6% in all | 2% | 1% |

On btrfs and XFS, that’s one to three projects each.

## What each one needs that npm’s rules don’t have

**Yarn 4**
- **Two readers.** Its list, `node_modules/.yarn-state.yml`, names every package and every place, like npm’s. The checksums are in `yarn.lock`. Neither is JSON.
- **An exception for install scripts.** Yarn runs them after it has written the list, so what they make is newer. In Electron Forge, that was 33 files and folders.
- **Its own cache,** in the home folder, or in the project [with `enableGlobalCache: false`](https://yarnpkg.com/configuration/yarnrc#enableGlobalCache).
- With Yarn’s default, [Plug’n’Play](https://yarnpkg.com/features/pnp), there is no `node_modules`: programs run right out of the cache.

**Yarn 1**
- **Another proof that nothing else is in there.** Its list, `node_modules/.yarn-integrity`, is written last too, but doesn’t say where packages are. So each one’s `package.json` has to name a version that `yarn.lock` has.
- **Its own cache,** which leaves out packages for other systems. Hound may only ask for those that are installed.

**pnpm and Bun**
- **A look at every project of a store,** and at the store. What has two names can’t get lost, but frees nothing. What frees something has only one, and may be the only copy.
- pnpm’s store lists its projects, and `pnpm store prune` takes what none of them uses. Bun has neither. It doesn’t even leave a list in `node_modules`.

## What people lose if we get it wrong

All of this happened in our tests:

- **Yarn 4:** changes and packages made by hand. `yarn install` didn’t notice any. If a package comes from a local file (`file:`) and that’s gone, nothing comes back at all.
- **Yarn 1:** the same changes, and `yarn check --integrity` says all is well. What somebody connected with `yarn link` comes back as the published version, without a word.
- **pnpm:** a half-finished `pnpm patch`, because pnpm keeps it in `node_modules/.pnpm_patches`. And without `~/.cache/pnpm`, versions 11 and 12 bring nothing back offline, even with a full store.
- **Bun:** a half-finished `bun patch`, because that’s right in the package.

With pnpm and Bun on ext4, somebody who edits a package in one project changes it in all of them. With Bun, even a new project gets the edit.

## Where the room really is

- **Yarn 4:** [about 50 copies for agents, 0.7 GB each, disk 99% full](https://github.com/YaleComputerSociety/ylabs/issues/6113).
- **Yarn 1:** [840 MB for each copy, 626 MB free](https://github.com/givelotus/rapture/issues/427).
- **Bun:** [71.6 GiB in 949 copies](https://github.com/alex-mextner/ubuntu-tweaks/issues/270) that shared nothing, because the cache was mounted from elsewhere when they were installed.
- **pnpm:** [89 GB in 337 stores](https://github.com/Luke-Bradford/mission-control/issues/979), one for each copy. Elsewhere, [deleting `node_modules` “freed almost nothing”](https://github.com/Pukujan/agent-stack-train/issues/135).

So pnpm and Bun fill disks where they *don’t* share. A first step that deletes nothing: Hound says how much would really come back.

## Not tried

Macs and Windows, private registries, packages from git, and Yarn’s `nmMode: hardlinks-global`. Nothing of this is built.
