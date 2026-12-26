# What pnpm, Yarn and Bun install

**Yarn is easy and worth it. pnpm and Bun are hard, and deleting their `node_modules` frees almost nothing.** Hound clears npm’s `node_modules` so far. This is a draft: we’re still measuring, with scripts on Linux (ext4), on 26 December 2026.

| | Of its size, this gets free | Its own list | Came back offline |
|---|---|---|---|
| Yarn 1 | all of it | says what, but not where | 3 of 3 projects, every file the same |
| Yarn 4 with `node_modules` | all of it | says what and where | 2 of 2, every file the same |
| pnpm 10 to 12 | 2 to 7% | says what and where | 8 of 8 |
| Bun | 1 to 19% | none | 3 of 3 |

Yarn 4’s default, Plug’n’Play, puts no packages into a project at all.

## Why pnpm and Bun free so little

A file from pnpm or Bun has two names, one in the project and one in the shared store. Only when the last name goes, room comes back. What’s left are the folders themselves, 4 KB each, and what install scripts have made.
