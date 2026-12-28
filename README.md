# Where we stopped

December 28, 2026, 22:25 UTC. The owner paused everything until they say go on. What’s left before 0.1.0 is in [`todo.md`](https://github.com/bcigdemoglu/bloody-productive/blob/main/todo.md) on `main`. Here’s only what doesn’t belong there. All branches are saved, and no agent is working.

## Two cures for Hound, not begun

They go on a branch `claude/hound-sandbox`, from `claude/hound-next`. First a red test for each, with its opposite, then about ten lines of code.

**1. A sandbox that hides who’s running.** Ask Linux once per run: does `/proc/self/uid_map` have a single line for a single user, or is `/proc/1/comm` `bwrap`? Then nothing goes, also not by name: “in this sandbox, Hound can’t see who uses it. Outside of it, Hound can. A person decides.” `first_doubt` in `check.blood` is the place, next to `can_tell_use`. Macs keep their sentence. Tried for real:

| | `uid_map` | first program |
| --- | --- | --- |
| Claude Code’s sandbox library 0.0.84, four ways, as a user | `1000 1000 1` or `1000 0 1` | `apply-seccomp`, `bwrap`, `claude`, or its version |
| the same, and Codex 0.180.0, as root | `0 0 1` | `bwrap`, `apply-seccomp`, `codex` |
| `bwrap --unshare-pid` by hand, as root | like the machine | `bwrap` |
| Docker, five ways, and the machine itself | `0 0 4294967295` | anything |
| Podman without root, three ways | two or three lines | anything |

The names alone aren’t enough, and neither is the number of the process list: containers and our own tests have one of their own, too.

**2. A second use on the same day.** With `relatime`, Linux doesn’t note a second reading within 24 hours. So on a nearly full disk, an hour is only enough if nobody has read a package that’s older than 25 hours within the last 25. Otherwise it’s the week, and the project goes by name. Younger packages keep the hour on purpose, because agents fill their disks with copies from the same day. `note_use` and `is_full` in `check.blood`. By name, nothing changes.

**Pages:** point 3 of the rules in `Hound.md`, the row about the week in `hound/checks.md` (nginx is its reason), and “What it can’t see” there. Add that an editor with only a folder further up open, such as VS Code with `~/projects`, shows every import as wrong until `npm ci` has run.

## Still to decide

- **A container that root runs, with the folder above the project in it** (`docker run -v ~/projects:/work`). Without root, Hound can’t see where its programs stand, so a running server can lose its packages: by name, on a nearly full disk, or after a week in which it read nothing. The page says so. One way: while such a container runs and may write there, projects in that folder go only by name. But then a file browser or Portainer would keep a whole machine.
- **Does Hound’s own look renew any reading date** that the second cure goes by? Links can’t be read without leaving one, but Hound doesn’t count those.

## Then

1. Whoever found the two attacks both cures ([his finds](real-tools/finds.md), [his boxes](real-tools/rbox.sh)).
2. Merge into `claude/hound-next`, freeze, push the same commit to `claude/stoic-keller-llmhqb`. The big round and the quick checks start by themselves, the rehearsal (`hound-release.yml`) by hand.
3. The big pull request to `main`, with the text in [`pr20.md`](pr20.md). `RUNS`, `SLOW_LINUX` and the sizes still need numbers, and the two cures a line each. `todo-after.py` makes the to-do page for that day.
4. The [answers](answers) in issues #9, #11, #12 and #13. Look for new comments first.
5. `claude/hound-released` once more, on the new `main`. Then it’s the owner’s turn.

`claude/hound-holes` (`bb34021`) has more small tests, unfinished. Nobody has run all of them together. They come after the big merge. Two rounds without Hound’s checks were still running: [Linux](https://github.com/bcigdemoglu/bloody-productive/actions/runs/52382285290), [Mac](https://github.com/bcigdemoglu/bloody-productive/actions/runs/52394640847).
