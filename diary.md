# Diary

What turned out differently than we expected, for whoever works here next. Times are UTC. Add yours at the end, short, and only what you saw yourself.

- **2026-12-25 03:02** · Even GitHub is short of Macs. 15 of 24 jobs got one, after up to 11 minutes. Linux always came within 3 seconds.
- **2026-12-25 03:02** · Don't time a first look at a disk on a copy of it. The copy is five to seven times faster.
- **2026-12-25 03:08** · Models that don't know where a tool comes from make up an address. They named three install scripts for Hound, and none is ours.
- **2026-12-25 05:24** · More commands hardly help. Four understand 59% of the models' first words, ten understand 71%. So we make wrong guesses harmless instead.
- **2026-12-25 05:29** · Four designers who had never seen our work came up with the same two commands.
- **2026-12-25 05:55** · Free space isn't usable space. A cloud machine showed 240 GB free, but programs could only use 57. Ask for `f_bavail`.
- **2026-12-25 05:55** · A `node_modules` with a lockfile beside it can be the machine's own tools. On a cloud machine, deleting it would have taken 36 commands away.
- **2026-12-25 05:55** · File dates mislead. In an untouched Python environment, 1,025 of 1,027 files are newer than the environment's own mark.
- **2026-12-25 05:55** · Looking for running programs hardly finds the agents. In two busy worktrees it hit in 2 of 60 looks, in an earlier try in 15 of 20.
- **2026-12-25 05:55** · Just asking `git` about a stranger's project can run that project's code, through `core.fsmonitor`.
- **2026-12-25 06:04** · A lockfile says what to install, not that this machine can still download it. That's why models from 6 of 9 makers would leave such packages alone.
- **2026-12-25 06:14** · Deleting pnpm’s or Bun’s `node_modules` frees almost nothing, 4 to 15% of its size. The files live on in the shared store.
- **2026-12-25 07:10** · npm’s own mark in a folder doesn’t mean that npm can bring it back. A package folder made by hand was lost for good, and `npm ci` reported success.
- **2026-12-25 07:10** · A device number doesn’t show every mount. A library that was mounted from the same disk lost its own files in our test.
- **2026-12-25 07:11** · Cargo’s lock works for others too. Take `.cargo-lock`, and a new build waits politely until you’re done.
- **2026-12-25 07:31** · Delete the copies and keep the cache, not the other way round. The caches of npm and Yarn brought six projects back without the internet.
- **2026-12-25 07:43** · Go’s build cache isn’t only a cache. It also held 29 test inputs that a machine had found and that existed nowhere else.
- **2026-12-25 08:00** · Nobody types `--json`: 0 of 348 commands. 48 had `--dry-run`, from models of 7 makers.
- **2026-12-25 08:59** · `npm cache clean --force` can’t help on a completely full disk. npm can’t write its own log, stops, and frees nothing. `--logs-max=0` helps.
- **2026-12-25 09:17** · `hf cache prune` sounds like leftovers. It also deletes whole models that somebody pinned to a commit.
- **2026-12-25 09:22** · One `yarn add typescript` puts 840 MB into Yarn 1’s cache, for 21 systems. The project uses 35.
- **2026-12-25 09:27** · With Yarn 4, the cache isn’t a cache. Projects run right out of it by default, so clearing it stops them all.
- **2026-12-25 09:29** · A Docker build failed, and it looked like Docker’s fault. My own test folders had taken 20 GB, and the disk was full. Ask `df` first.
- **2026-12-25 09:38** · Test the usual case, not the clean one. With an empty cache, `go clean -cache` broke none of 5 running builds. With a used one, it broke 7 of 7.
- **2026-12-25 10:04** · The first look at a new cloud machine waits for the disk, hardly for the processor. On one kind of GitHub’s machines, 64 threads took 60 to 102 seconds for 1.1 million files, and `du` with a single thread 74 to 111. On the other kind, 32 threads instead of 4 halved it.
- **2026-12-25 10:04** · With a slash at the end of its name, Linux follows a link even if you ask it not to (`O_NOFOLLOW`).
- **2026-12-25 10:04** · A sandbox that lets an agent write only to its project mounts the project over itself. Skip every mount, and you skip exactly that project. bubblewrap does it like that.
- **2026-12-25 10:04** · `du -x` counts a folder twice if it’s mounted at a second place on the same disk.
- **2026-12-25 10:45** · In a container that’s locked down (`docker run --read-only`), Hound found no disk to look at and waited forever. All tests on normal machines were green. Try the strange machines first.
- **2026-12-25 10:45** · gVisor, a sandbox for agents, says that 8192 PB are free, and `df` believes it. An endless disk means that nobody knows.
- **2026-12-25 10:49** · Stop a test run at its time limit, and its children live on. One of ours kept a core busy for five minutes, and a race came out wrong because of it.
- **2026-12-25 10:53** · One commit, two machines, two different files. Blood picks the newest LLVM on the machine, and a bit of the newest GCC. With both pinned, GitHub’s machine, an empty container and ours made the same bytes.
- **2026-12-25 10:53** · Cargo 1.100 has no `target/debug/deps` and no `.fingerprint` any more. GitHub’s machines have it already, and our trials stopped there before they began. With 1.99 they ran.
- **2026-12-25 10:53** · GitHub gives up when no Mac comes within 15 minutes, and calls the run failed. An Intel Mac came at once.
- **2026-12-25 10:53** · Yarn 3 and 4 run a shell script as JavaScript if it’s called `hound.sh`, but not if it’s called `hound.bin`. And Yarn 4 installs nothing that’s younger than a day.
- **2026-12-25 10:53** · One outdated line in a recipe, and Homebrew refuses the whole tap, on Linux too, though the recipe is for Macs.
