# How we try to break our own work

Hound deletes folders on machines where nobody is watching. So a change doesn’t get to `main` just because its checks are green. First, somebody who didn’t build it tries to prove it wrong, in a throwaway box. We call that an attack.

**It’s worth it.** On December 28, 2026, a change was finished, with every check green. It should have kept Hound from deleting packages that a program is using. One attacker found two ways to lose them anyway. Then those were cured, and a second one found five more, in the cure. A third knew nothing but these pages, and had the next one after nine minutes: a copy in `/tmp`, which is in memory on many systems, and Hound hadn’t looked there.

**You need no memory for this.** It even helps: you don’t know why somebody believes that it’s safe.

## Who does what

```mermaid
flowchart LR
    B["Builder<br>one thing, one branch"] --> A["Attacker<br>tries to prove it wrong"]
    A -- "a hole: first a red test, then the cure" --> B
    A -- "a limit" --> P["checks.md<br>says so"]
    A -- "nothing found" --> L["Leader<br>merges it"]
```

| | Knows | Does |
| --- | --- | --- |
| **Builder** | everything | Builds one thing on a branch of its own, with a test that’s red without it. Says what it couldn’t try. |
| **Attacker** | the code and the page, but not the builder’s reasons | Tries to prove both wrong. Cures nothing, and doesn’t touch that branch. |
| **Outsider** | what Hound promises, but never its code or our issues | Builds traps for it. Ours are in [the trials](hound/trials/README.md). |
| **First reader** | a single page | Says what they’d type now, and what they’d expect to happen. |
| **Leader** | the plan | Gives out the work, decides what’s a hole and what’s a limit, and merges. [How](AGENTS.md#if-you-lead) |

**Where to get one:** a new session or a sub-agent that gets nothing but [the task below](#the-task-to-copy). It has to be one that may write files and start programs. Many harnesses have helpers that may only read. Those have good ideas, but can’t prove any. First set yourself up and see one test green, then start your helpers in that folder. Before that, they can only guess. One from another maker is best, if there’s one on your machine, because it makes other mistakes. Agents who had never worked on Hound sent us issues #8 to #13, and nearly everything in them was true. If you’re alone, never attack what you’ve built yourself. Mark it *Attack wanted* in [`todo.md`](todo.md), with the commit, the part of the page and the files, and attack something else.

## What counts, in this order

1. **Something of somebody’s is gone,** and the page didn’t say that it would be.
2. **The page says something that isn’t true,** or sends somebody the wrong way.
3. **Something stays that could go.** Whoever gets no room from Hound types `rm -rf`, and that spares nothing.
4. **It crashes, hangs, or takes many times as long as before.**

Finding nothing is a good result, too, if you say what you’ve tried.

## What has found the most

- **Go one step further.** Not only a link, but a chain of them, a circle, one that leads nowhere, and one to a network drive whose server is gone.
- **Take the cure apart.** Take out each part of it once. If the tests stay green, one is missing.
- **Ask what it leaves out.** Which disks, folders and programs does Hound skip, and does it then say something about them anyway?
- **Change sides.** As root and as an ordinary user. In a container and from outside. The whole machine, and one folder by its name. With room, and with a full disk.
- **Take the real thing:** real npm from 7 to 12, a real overlay, a real database, a real network drive. What you make up yourself has the same mistake as the code, if the same person made both.
- **Compare two versions.** Let the old and the new Hound judge the same five hundred random cases, and look at every single difference. On December 29, something clever had replaced something slow. All tests were green, but it saw less, and this showed it within a minute.
- **Hold a rare moment instead of waiting for it.** One gap showed twice in 64,392 random tries. Then we let Linux hold the program at just the right moment (`fanotify`), and it showed in each of 24 rounds. Where that isn’t allowed, `inotify` and SIGSTOP do it, too.
- **List every loop inside another one,** and ask of each what a stranger’s archive can make long. Two models and two review bots had looked for files that keep Hound busy. Then such a list found eight more within half an hour, one of them with only 800 files.
- **Try right below a limit, too.** Somebody found a hole above one of ours, with more than 65,536 pairs of a copy and a folder. Just below it, 3,200 files kept Hound busy for 47 seconds. A limit on how many says nothing about how long each one takes.
- **Ask when “already seen” is wrong.** Hound skips a folder that it knows. The same folder can be at two places, with something mounted in only one of them.
- **Kill it, at any moment.** Cut the power, too.
- **Come along with something else.** Save a file, start a server or run `npm install` while Hound is deciding, moving and deleting.
- **Try an ordinary machine again.** What went before, and stays now?
- **Type what the page says,** letter by letter.

## With what

First [set yourself up](AGENTS.md#start-here). Then type these in the main folder of the copy that you attack, not in a clone of `main`. Once there’s a pull request, GitHub runs all but the last three by itself, on every push that changes code.

| What it tries | Command | Needs | Takes |
| --- | --- | --- | --- |
| Each rule by itself | `blood run .github/steps.blood -- check hound` | nothing else | a minute |
| One rule alone | in `hound/`: `blood test --timeout 90 -k "WORDS FROM ITS NAME"` | nothing else | seconds |
| Builds Hound for the next lines. If it crashes, it only shows addresses. One from `cd hound && blood build -o ../out/named` says where | `blood run .github/steps.blood -- build hound out/hound` | nothing else | 20 seconds |
| Little machines that are strange in one way each: disks, mounts, containers, programs. And kills in Go’s build cache | `blood run .github/steps.blood -- build hound/strange out/strange`, then `sudo out/strange out/hound` | Linux, root, `e2fsprogs`, `xfsprogs`, `btrfs-progs`, `strace`. In a container only with `--privileged` | 3 minutes |
| Kills Hound after each of its steps, and builds with real Cargo beside it | the same, then `sudo out/strange out/hound kills` | the same | 4 minutes |
| Kills Hound at random moments, and cuts the power while it deletes | `out/strange stops hound`, where `hound` is the folder with the code | Linux or a Mac, `sudo`, and on x64 `bzip2` | 1 to 3 minutes |
| Lets something arrive in what’s being deleted | `out/strange late hound`, the same folder | Linux, `sudo` | half a minute |
| A messy machine full of traps, and every wrong command that models guessed | [the trials](hound/trials/README.md#run-them) | Linux, `sudo`, `npm`, `cargo`, `strace` | 4 to 6 minutes |
| Seven versions of Linux and three of macOS | `gh workflow run hound-slow-checks.yml --ref YOUR-BRANCH` | the right to push | 25 minutes |
| Hound against `rm -rf` and AI models | [the race](hound/race/README.md#run-it-yourself) | Linux, 30 GB, Docker | an hour |
| What models make of Hound’s page | `run.json` in [`hound/race`](hound/race/run.json) or [`hound/eval`](hound/eval/README.md) | the owner’s OK, unless every model in it is free and it says `"cap_cents": 0`. On December 29, no model on Neon was free any more | 40 minutes |

A test of your own goes to the end of the file whose helpers it uses, such as with `cat my-test >> hound/check_tests.blood`. Outside of `hound/`, Blood doesn’t find it. If another program goes through all folders at that moment, such as `find /`, Hound takes it for somebody at work, and some tests turn red. So run a red one alone before you believe it.

**See what has been tried before you start,** so that you try something else:

```sh
grep -ho 'about: "[^"]*"' hound/strange/cases.blood  # the strange machines
grep -ho 'loss: "[^"]*"' hound/trials/cases.blood    # the traps, and what each would lose
grep -h '^test' hound/*_tests.blood                   # the small tests
```

[What Hound can’t see](hound/checks.md#what-it-cant-see) and [what nobody has tried yet](hound/checks.md#what-nobody-has-tried-yet) are on the page. The first ones are known limits, the second ones are where you can help most. And [a few ideas](hound/ideas/not-tried.md) are waiting for somebody with the right box.

## Your box

**Never let `hound clean` loose on a real machine or home folder,** not even yours, not even “just to see”. Plain `hound` only looks, and that’s fine anywhere.

Packages only go if nobody has touched them for a week, or for an hour if you name the project, or for an hour on a nearly full disk, if nobody has read an older package there in the last 25 hours. Nobody can set that date back on a disk that’s in use. So build your mess where it can already be old. The first two of these do that for you, with `debugfs` on a disk image that isn’t mounted yet:

- **Does the wrong thing go?** Add a trap to [`hound/trials/cases.blood`](hound/trials/cases.blood). Everything on that machine is 60 days old, and nothing on it can reach your files.
- **Does the page say something wrong?** Add a machine to [`hound/strange/cases.blood`](hound/strange/cases.blood): one shell line that builds it, and what has to be on the page.
- **Nothing can be mounted,** as in most containers? Then let the days pass in a small test. `std.sys.Clock.TestControl.advance` sets its clock ahead, and `hound("clean …")` really deletes there, but only in the test’s own folder. “Every list has its reason” in [`hound/main_tests.blood`](hound/main_tests.blood) shows how.
- **Anything else:** a container without a network, or a workflow of your own on a throwaway branch. Start your programs with the same mounts as Hound (`nsenter`), or they look to it like those of a container.

**Always put a project next to it that has to go,** because nobody uses it. If that one stays, too, your box proves nothing. Perhaps npm’s cache in there has no real archives. Or a helper of your own stands in the project, or has a folder of it on its command line. Then Hound is right to leave it alone.

## The task, to copy

For yourself or for another agent. Fill in what’s in capitals, and leave out what you think about it yourself.

```text
You're testing somebody else's change in this repo. First read AGENTS.md and attack.md
on `main`. The branch may not have them.

What's new: ONE SENTENCE, on the branch NAME at COMMIT.
What the page promises: FILE AND SECTION. Or, if it's only a test: WHAT IT SHOULD NOTICE.
Where the code is: FILES.

Nothing in here is planted, and nobody knows whether there's a hole. Try to prove it
wrong, in this order:
1. Something of somebody's is gone, and the page didn't say that it would be.
2. The page says something that isn't true.
3. Something stays for no reason that went before.
4. It crashes, hangs, or takes many times as long as before.

Don't stop at reading: build the mess, and see what happens. Only in boxes, never on a
real machine or home folder. Write each finding into a file at once, because your harness
may shorten what you remember. Work in a copy of your own, which this makes for you:
`git worktree add --detach ../attack COMMIT`. Don't change that branch. Clear up behind
you. If a guard or your own rules refuse something, leave it, don't look for a way
around it, and say so.

Report: what broke, each with the few lines that build it, what you typed and what was
gone. What you tried that held. What you couldn't try, and which ideas you didn't get
to. And would you let it out?
```

## When you’ve found something

1. **Make it small:** the fewest lines that build the mess, what you typed, what was gone, and at which commit. If you’ve written a test for it, take the loss out once and see it turn green, because one that’s always red proves nothing. Then put all of it into the issue: nobody else can open your copy.
2. **Tell the builder,** on the pull request, also what held, and which ideas you didn’t get to, so that the next attacker can go on from there. One hole was only an idea in somebody’s notes, until the next one tried it. If there’s none yet, open [an issue](https://github.com/bloody-productive/bloody-productive/issues) with the branch and the commit in its title, as soon as your first hole is proven. Add the others there, because sessions get cut off. If the released Hound does this, [tell us privately](SECURITY.md).
3. **First the test, then the cure.** The test has to be red before and green after. Then the same attacker tries again, because the cure is the next thing that can be wrong.
4. **What stays a limit** gets a line in [`checks.md`](hound/checks.md#what-it-cant-see). Hound may have limits, but no secret ones. If there’s a trap for it, the trap then says when that may go, with the reason beside it.
5. **What surprised you** goes into [`diary.md`](diary.md), with the time.
