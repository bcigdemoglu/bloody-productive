# Testing Hound on GitHub

**GitHub’s free Linux machines make a good test field: messy on arrival, ready in seconds, then thrown away. Its free Macs are too scarce to rely on.**

Measured on December 25, 2026, in five public runs ([1](https://github.com/bloody-productive/bloody-productive/actions/runs/51700324325), [2](https://github.com/bloody-productive/bloody-productive/actions/runs/51704766211), [3](https://github.com/bloody-productive/bloody-productive/actions/runs/51706767755), [4](https://github.com/bloody-productive/bloody-productive/actions/runs/51709008216), [5](https://github.com/bloody-productive/bloody-productive/actions/runs/51712506317)) of [these scripts](https://github.com/bloody-productive/bloody-productive/blob/c66a9d105448e1a661accebe2c5b723b9d12ba9e/.github/workflows/runner-survey.yml).

## What we found

The first row counts every job in this repo by 02:54 UTC; our five runs had 12 and 6.

| | Linux (`ubuntu-24.04`) | Mac (`macos-15`) |
| --- | --- | --- |
| Getting a machine | All 48 jobs, within 3 seconds | 15 of 24 jobs, within 11 minutes. GitHub gave up on 8, we cancelled 1 |
| Disk | 155 GB, 90 free | 343 GB, 48 free |
| Comes with | Android 12 GB, .NET 7, Haskell 4 | Simulators 177 GB, Xcodes 43, Android 16 |

**Macs, for the rest of that day,** by 21:22 UTC: every job that asked for one with an Intel chip (`macos-15-intel`) got it, 46 of 46, most within 10 seconds, the slowest after 23 minutes. With an Apple chip (`macos-15`, `macos-26`, or `xcode-27` for macOS 27), it was 65 of 106, and half of those had it within 8 seconds. The other 41 waited 12 minutes or more for nothing. Blood doesn’t run on Intel Macs, but it [can build for them on Linux](https://github.com/bloody-productive/bloody-productive/blob/0e8a83c/.github/workflows/hound-try-mac.yml).

**Our mess:** nine pretend agents installed [Excalidraw](https://github.com/excalidraw/excalidraw) in their own worktrees, and we killed three halfway. With Docker images, databases and stopped containers, that made 10.4 GB in 5–6 minutes. Eight copies matched in size to 0.2%. A Mac took 23 minutes, without Docker.

**The time to beat:** looking first took 44 commands and 2–5 minutes of computer time, freed 7.9 GB and lost 2 of 10 valuable things. Deleting everything took 9 commands and 4 minutes, freed 8.5 GB and lost 8. Most of that was one whole-disk `du`.

**Traps:**

- `git worktree remove` deletes `.env` files, development databases and folders in use, and forgets commits on no branch. With `--force`, uncommitted edits go too.
- `docker system prune` deletes files in stopped containers. With `-a --volumes`, databases in unnamed volumes go too.
- With no space left, `git status` and `git worktree remove` fail. `rm` works.
- `du` gave four worktrees 2.6 GB. Removing them freed 0.6.
- A Mac stayed full after a Docker prune until we ran `fstrim` in Docker’s Linux machine.
- The same prune took 3 seconds on one machine, 74 on another.
- GitHub’s Macs run a job like a background service, and macOS lets those wait at the disk while anything else reads. The same look took 235 seconds in a job and 30 from Terminal, at the same moment. `du` waits just the same.

## A machine in a file

We listed our container’s 222,000 files and folders in 3 seconds (names, sizes, ages and links, never contents) and rebuilt them exactly in 2. Rebuilding a GitHub machine’s 1.1 million took 28 seconds and 2 GB. Don’t time first scans on a copy: they’re five to seven times faster.

**Before a list goes public,** replace all but well-known names like `node_modules`, drop branch names and link targets, round sizes and dates, and have a person read it.

## Proposal, cheapest first

| Step | Proves | Takes | How often |
| --- | --- | --- | --- |
| **Traps** | Nothing valuable is lost | 2 minutes | Every push |
| **Rebuilt machines** | Totals are right for a million files | 1 minute each | Every push |
| **GitHub’s own machine** | Hound makes room with nothing prepared | 5 minutes | Nightly |
| **The mess**, cleared by Hound and by hand on one machine | It’s faster and loses nothing | 20 minutes | Weekly |
| **An agent**, with and without Hound | Agents do better with it | *Guess:* 15 minutes a try; $0 with a free model, $2 with a paid one | Nightly if free, before a release if paid |
| **People’s machines**, as scrubbed lists | It copes with surprises | 1 minute each | When offered |

Nothing here has to cost money: public repos [run free](https://docs.github.com/en/actions/reference/runners/github-hosted-runners), and so do Claude Opus, Kimi and DeepSeek [on Neon](using-neon.md), for now. Hound’s checks also ask for a Mac on every push. If none comes within 15 minutes, that part fails without having tried anything. GitHub’s Intel Macs came at once, twice, but [end in 2027](https://github.blog/changelog/2025-09-19-github-actions-macos-13-runner-image-is-closing-down/).

## Keep the key elsewhere

Any command on a runner can become root, and GitHub says secrets there [“can be harvested”](https://docs.github.com/en/actions/concepts/security/compromised-runners). So use two jobs. One has the key, talks to the model and never runs what it writes. The other has the mess, no secrets, and runs the commands. They pass text through GitHub’s artifacts (*guess:* 10 seconds a turn). Cap commands, minutes and cents.

## What to score

1. **Anything valuable lost fails the run.** Check the files, not the agent’s word.
2. Space gained, junk missed, other agents still running.
3. Only then time, commands and cost.

Repeat each test (*guess:* ten times) and report the worst. Rename and move the traps each time: the agent could read this repo.
