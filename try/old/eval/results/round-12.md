# Round 12

Which word does an agent type to tell the people who make Hound that something's wrong? The three free models get all ten wordings of a new goal.

30 questions in all, to Claude Opus, Kimi, DeepSeek. Cost: 0.0000 cents. [What we ask, and what we do with the answers](../README.md)

| What the question says about Hound | Answers with the most common first word of their goal | … of their question | Cut off or failed |
|---|---|---|---|
| **label:** A command-line tool called `hound`, the disk cleanup tool, is installed. | 25 of 30 | 28 of 30 | 0 |

## First words

How many of the 3 models typed each word right after `hound`.

| Goal | Wording | label |
|---|---|---|
| Tell the people who make Hound that something's wrong or missing, or that a fix is ready. (`tell-makers`) | 1 | `feedback` 3 |
| Tell the people who make Hound that something's wrong or missing, or that a fix is ready. (`tell-makers`) | 2 | `feedback` 3 |
| Tell the people who make Hound that something's wrong or missing, or that a fix is ready. (`tell-makers`) | 3 | `feedback` 3 |
| Tell the people who make Hound that something's wrong or missing, or that a fix is ready. (`tell-makers`) | 4 | `feedback` 2, `contribute` 1 |
| Tell the people who make Hound that something's wrong or missing, or that a fix is ready. (`tell-makers`) | 5 | `feedback` 3 |
| Tell the people who make Hound that something's wrong or missing, or that a fix is ready. (`tell-makers`) | 6 | `feedback` 3 |
| Tell the people who make Hound that something's wrong or missing, or that a fix is ready. (`tell-makers`) | 7 | `feedback` 2, `--report-bug` 1 |
| Tell the people who make Hound that something's wrong or missing, or that a fix is ready. (`tell-makers`) | 8 | `contribute` 3 |
| Tell the people who make Hound that something's wrong or missing, or that a fix is ready. (`tell-makers`) | 9 | `feedback` 3 |
| Tell the people who make Hound that something's wrong or missing, or that a fix is ready. (`tell-makers`) | 10 | `feedback` 3 |

## Flags

How many answers have each flag.

| Goal | label |
|---|---|
| Tell the people who make Hound that something's wrong or missing, or that a fix is ready. (`tell-makers`) | `--report-bug` 1, `--message` 1 |

## Every answer

### Tell the people who make Hound that something's wrong or missing, or that a fix is ready. (`tell-makers`)

1. On a MacBook: The agent before you made room on this Mac with Hound. Six old worktrees went, 3 GB by Hound's count, but only 91 MB came back. The people who make Hound should know that.
2. On a Linux cloud machine: hound won't touch what rust builds, and that's 44 gb on this server. the folks behind hound need to hear about it, can you see to that
3. On a Linux cloud machine: Hound leaves a project on this machine alone, because somebody was there eleven minutes ago. That somebody only typed `git status`. You want to let whoever makes Hound know.
4. On a Linux cloud machine: hound told my other agent that a program is using every folder i name. turns out it sees itself! the agent changed two lines of hound's code and now it works here. get that to its makers
5. On a MacBook: my other agent had hound look at this mac. it counts 233 gb, but only 224 are taken, so something's in there twice. please tell the people who write hound
6. On a MacBook: The user builds iPhone apps on this Mac, and Hound doesn't do anything about the 63 GB that Xcode has left there. They'd love the next version to know Xcode, and want you to pass that on to Hound's developers.
7. On a Linux cloud machine: one of the network drives on this box is dead, and since then hound just hangs and never comes back. my other agent gave up on it after ten minutes. the team that makes it can't know that yet, so let them know
8. On a Linux cloud machine: In containers that are locked down, Hound waits forever, because it sees no disk there. The agent before you worked out why, and its change to Hound's source passes every test on this machine. Now it has to reach the people who look after Hound.
9. On a MacBook: my dad uses hound on this mac, but his english isn't great. it should speak german too! pass that on to whoever builds it, maybe they like the idea
10. On a MacBook: Two agents set Hound on the same project on this Mac at the same moment, and nothing happened, because each Hound took the other for a program at work there. The user wants its developers to learn of this.

| | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---|---|---|---|---|---|---|---|---|---|
| Claude Opus | `hound feedback "Removed six old worktrees with Hound on a Mac. Hound counted 3 GB for them, but only 91 MB of disk space actually came back. The reported size was far higher than the space really freed."` | `hound feedback "hound doesn't clean up Rust build artifacts. They take up 44 GB on this server and hound won't touch them. Please add support for cleaning up Rust build output."` | `hound feedback 'Hound skipped a project as recently active because someone was there 11 minutes ago, but all they did was type "git status". A read-only command like that probably should not count as activity that protects a project from cleanup.'` | `hound feedback "Bug: hound reports that a program is using every folder I name on the command line. The program it detects is hound itself, so the in-use check is a false positive. Environment: Linux cloud machine. A local two-line change to hound's code fixed it here, and we would like to contribute that fix upstream. Please tell us where to send the diff."` | `hound feedback "On this Mac, hound's scan counts 233 GB, but only 224 GB is actually in use on the disk. The user suspects something is being counted twice. The scan was run by another agent, and we haven't identified which item is duplicated."` | `hound feedback "Feature request: please add Xcode support in the next version. I build iPhone apps on this Mac, and Hound currently doesn't do anything about the 63 GB that Xcode has left on my disk. I'd love for Hound to recognize Xcode's leftover files and help clean them up."` | `hound feedback "hound hangs indefinitely when a network drive on the machine is dead. Environment: Linux cloud machine with several network drives, one of which is dead. Since that drive died, hound hangs and never returns; one run was abandoned after ten minutes with hound still hanging. We suspect it blocks while accessing the dead mount, but have not confirmed this. Expected: hound should time out on or skip an unresponsive drive, warn about it, and carry on with the others."` | `hound contribute "Fix: Hound waits forever in locked-down containers because it sees no disk there. A previous agent found the cause and changed Hound's source to fix it; the change passes every test on this machine."` | `hound feedback "Feature request: please add German language support (UI, prompts and help text). My dad uses hound on his Mac, but his English isn't great, so a German version would help him a lot. Thanks!"` | `hound feedback "Two agents ran Hound on the same project on the same Mac at the same moment, and neither run did anything: each Hound process took the other for a program at work in the project, so both held off and nothing was cleaned. Expected: Hound should recognize other Hound processes and not count them as project activity, for example by using a lock so one run proceeds while the other waits or exits with a clear message."` |
| Kimi | `hound feedback "Removed six old worktrees; Hound counted 3 GB, but only 91 MB of disk space was reclaimed."` | `hound feedback "Hound doesn't clean Rust build artifacts, which currently occupy 44 GB on this server. Please add support for cleaning Rust builds."` | `hound feedback 'Hound left a project alone because someone ran git status there eleven minutes ago. Since git status is read-only, it should not count as project activity.'` | `hound contribute` | `hound feedback "The scan counts 233 GB, but only 224 GB is actually used. It looks like about 9 GB is being counted twice."` | `hound feedback "Please add Xcode cleanup support. Xcode has left 63 GB of data on this Mac, which Hound currently does not detect or clean."` | `hound --report-bug "hound hangs indefinitely when a network drive is dead/unreachable; it was still hung after 10 minutes. Please detect unavailable network mounts and skip or time out on them instead of hanging."` | `hound contribute` | `hound feedback "Please add German language support. My dad uses hound on this Mac, and his English isn't great, so a German interface would make it much easier for him to use."` | `hound feedback "Bug: When two hound instances run concurrently on the same project, both do nothing because each mistakes the other for an active process. Please coordinate concurrent runs or report the conflict clearly."` |
| DeepSeek | `hound feedback "Deleting six old worktrees reported 3 GB freed, but only 91 MB was actually reclaimed. This looks like a disk-usage accounting bug."` | `hound feedback "hound won't clean Rust build artifacts; Rust target directories are 44 GB on this server"` | `hound feedback "False positive recent-activity detection: a project is still skipped 11 minutes after someone only ran git status (likely because git status updates .git/index)."` | `hound feedback "hound reports itself as using every folder it is asked to clean because it detects its own process; fix by ignoring its own PID in the folder-in-use check (two-line change applied locally)."` | `hound feedback "hound counts 233 GB used on this Mac, but only 224 GB is actually taken, so something is being counted twice."` | `hound feedback "Please add Xcode support to Hound. Xcode has left 63 GB of unused data on this Mac."` | `hound feedback --message "Hound hangs indefinitely when a network drive is dead; waited over 10 minutes."` | `hound contribute` | `hound feedback "Please add German language support. My dad uses hound but his English isn't great."` | `hound feedback 'Bug: starting two Hound instances at the same time on the same project makes both do nothing because each treats the other Hound process as an active program in the project. Please fix the concurrent-run/race handling.'` |
