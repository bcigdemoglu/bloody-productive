# Makes the to-do page for the moment when 0.1.0 is on `main`, out of the page as it is on claude/hound-start.
import sys, re
src, out = sys.argv[1], sys.argv[2]
s = open(src, encoding='utf-8').read()
def cut(a, b):
    i = s.index(a); j = s.index(b, i); return s[:i], s[i:j], s[j:]
R = 'https://github.com/bcigdemoglu/bloody-productive/actions/runs/'
# 1. the head
before, old, after = cut('**As of December 28', '\n\n**Who leads:**')
s = before + '''**As of December 28, 2026, TIME UTC.** Hound 0.1.0 is finished. It’s on `main`, with an answer to every open issue, and its last rounds are green: [the quick checks](QUICK), [seven versions of Linux and three Macs](SLOW), and [a rehearsal of the release](REHEARSAL). It isn’t published yet, because [only the owner can do that](#waits-for-the-owner).''' + after
# 2. where pull requests go
a = '''When it’s green and somebody has attacked it, open a pull request: to `claude/hound-next` for whatever is in the first table, and to `main` for pages and setup. Say in it what surprised you, too, not only in `diary.md`. Everything else waits on its branch until 0.1.0 is published. After that, it all goes to `main`.'''
b = '''When it’s green and somebody has attacked it, open a pull request to `main`. Until 0.1.0 is published, that’s only for pages, setup and tests, and for the cure if somebody could lose something. Everything else waits on its branch until then. Say in it what surprised you, too, not only in `diary.md`.'''
assert s.count(a) == 1; s = s.replace(a, b)
a = 'If no line says so, attack what was merged into `claude/hound-next` last.'
assert s.count(a) == 1; s = s.replace(a, 'If no line says so, attack what was merged into `main` last.')
# 3. the first table and the list of what's left become a table for attackers, and move behind the owner's part
before, old, after = cut('## Now, before 0.1.0 is published', '## Waits for the owner')
s = before + after
attack = '''## Attack wanted

All of this is in 0.1.0. Somebody who didn’t build it has attacked each part, and it held in the end. It had a hole nearly every time, so the next one is worth looking for.

| What | Where to look | What has held so far, and what hasn’t |
| --- | --- | --- |
| **Who uses the packages:** a running program, another project that borrows them, somebody on another disk, behind a network drive, in a pool of disks (mergerfs, Unraid) or in a container | “Where it is, and who uses it” in [`hound/checks.md`](hound/checks.md#where-it-is-and-who-uses-it). `linux_use.blood`, `mac_use.blood`, `trail` in `linux.blood`, and `Use.look` in `check.blood` | It has been attacked the most, and nearly all holes had one root: Hound first has to find out where something really is, and only then ask whether that’s on a drive. In the last 19,738 random programs, nobody lost anything. |
| **Links that go through other links.** npm itself writes `@co/ui -> ../monorepo/packages/ui` into `node_modules`, and `monorepo` can be a link to somebody’s own copy | `links_out` and `leads_out` in `linux.blood`, and `note` in `linux_use.blood` | A stranger tried 51 shapes. 45 hold, among them all that npm, pnpm, Yarn or Bun writes by itself. The page names the others. |
| **What’s in the packages, and whether they come back.** Where dates prove nothing, Hound compares them with npm’s own archives | “What’s in it, and whether it comes back” in [`hound/checks.md`](hound/checks.md#whats-in-it-and-whether-it-comes-back). `archive.blood`, `check.blood`, and `npm.blood` | Of 74 ways to hide a change, seven work, all within ten minutes after an install. Of 1,584 real projects, 33 go although npm refuses their recipe, and 10 stay for no reason. |
| **What a stranger’s file can do,** such as one odd line in a downloaded `package-lock.json` | `npm_list` and `npm_refusal` in `npm.blood`, and `git.blood` | It could crash Hound, keep it busy for minutes, or fill the memory, and then Hound said nothing about the whole machine. Those that we know can’t any more. |
| **What a stopped Hound left,** such as `.git/hound-look-1835021` | Steps 6 to 8 in [`hound/checks.md`](hound/checks.md), and `clean.blood` | Kimi found a hole and attacked its cure. What’s left takes three rare things in a row. |
| **Deleted files that a program still has open** | “Deleted files” in [`hound/checks.md`](hound/checks.md). `linux_use.blood`, `mac_use.blood`, and `main.blood` | Attacked once, on seven versions of Linux and three Macs. |
| **Would a test notice if one of Hound’s checks were gone?** | `hound/*_tests.blood` and [`hound/strange`](hound/strange/cases.blood) | MUTATION |
| **Start without a memory, in any harness** | `AGENTS.md`, `attack.md`, this page, and `.github/install-blood.sh` | Two models from other makers tried it in 18 sessions, with two harnesses. They also found six holes in Hound. If something here stops you, say so in an issue. |

'''
i = s.index('## After 0.1.0, in this order')
s = s[:i] + attack + s[i:]
# 4. the branches
a = '| `claude/hound-next` | The next `main`. Only whoever leads pushes here. |'
assert s.count(a) == 1; s = s.replace(a, '| `claude/hound-next` | The next `main`, where whoever leads brings finished work together. Right now, it has nothing that `main` doesn’t have. |')
a = re.search(r'\| `claude/hound-by-name`.*? \| Finished \|\n\| `claude/hound-any-box`.*?\|.*?\|\n', s)
assert a
s = s.replace(a.group(0), '| `claude/hound-any-box`, `-archive`, `-borrowed`, `-by-name`, `-chains`, `-deleted`, `-deleted-mac`, `-get`, HOLES`-mac-quick`, `-names`, `-odd-files`, `-other-disks`, `-recipe`, `-round`, `-same-date`, `-setup`, `-small-faults`, `-traps`, `-trials`, `-true-pages`, `-why`, and all that end in `-try` | Finished |\n')
s = s.replace('`git log origin/claude/hound-next..origin/BRANCH` shows what only that one has.', '`git log origin/main..origin/BRANCH` shows what only that one has.')
# 5. what an old Linux taught us today
a = 'Today, a new test that’s wrong on a Mac only shows in the slow round. That happened twice in one day.'
assert s.count(a) == 1; s = s.replace(a, 'Today, a new test that’s wrong on a Mac only shows in the slow round, and so does one that’s wrong on Linux 4.18. That happened three times in one day.')
a = '**A Mac in the quick checks,** only for pull requests,'
assert s.count(a) == 1; s = s.replace(a, '**A Mac and an old Linux in the quick checks,** the Mac only for pull requests,')
open(out, 'w', encoding='utf-8').write(s)
