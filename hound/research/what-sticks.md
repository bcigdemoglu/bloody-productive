# Why loved command-line tools stick

**A tool sticks when the first thing you type already helps: fast, short and forgiving. The worst accidents came from deleting what only looked like junk, so Hound will delete only what can be had again, unless it’s in use.**

Stars, GitHub’s likes, don’t say why. So we read what the makers of 13 projects say. Only in reason 4 does a maker explain popularity. Hound isn’t built yet.

## Reasons makers gave, strongest first

1. **It’s fast enough to notice.** ripgrep, which searches files, [names speed first](https://github.com/BurntSushi/ripgrep#why-should-i-use-ripgrep). uv, which installs Python packages, [claims to be 10 to 100 times faster](https://github.com/astral-sh/uv#highlights) than the usual tool.
   - **Hound** will try the tricks below, and claim only speeds we’ve measured.
2. **Its shortest command gives a short, useful answer.** ripgrep skips junk unasked. After speed, its maker calls that [“by far the most critical difference”](https://news.ycombinator.com/item?id=41510615). fd finds files with [`fd photo`](https://github.com/sharkdp/fd#features), not `find -iname '*photo*'`. rtk claims to shorten output for AI agents [by up to 90%](https://github.com/rtk-ai/rtk).
   - **Hound**, typed alone, will show free space, what can go and the biggest things that stay.
3. **A first guess works, and a wrong one does no harm.** The maker of Beads, a to-do list for AI agents, made whatever they typed work, until [“nearly every guess by an agent is now correct”](https://simonwillison.net/2026/Jan/30/steve-yegge/). uv [mostly accepts the usual tool’s commands](https://docs.astral.sh/uv/pip/compatibility/). thefuck corrects your last command, then [waits for your Enter](https://github.com/nvbn/thefuck#settings).
   - **Hound** will answer a wrong word with the right command, and delete nothing.
4. **It fixes a nuisance many people share.** npkill clears JavaScript packages that fill disks. Its maker says it [“quickly became popular because it seems that not only we had that problem”](https://news.ycombinator.com/item?id=38625801). Mole [combines the work of four Mac apps](https://github.com/tw93/Mole#features) for free.
   - **Hound** will do one job: make room on disks that AI agents fill.
5. **It explains the cause, not just the number.** dive looks inside Docker images. Its maker wants it to [“explain why there is an inefficiency (not just that there is one)”](https://news.ycombinator.com/item?id=18530745).
   - **Hound** will say why each big thing stays, and which command brings back what goes.

## Our own reading

6. **It never waits for someone who isn’t there.** With nobody at the keyboard, GitHub’s gh [stops at once instead of asking](https://github.com/cli/cli/blob/trunk/skills/gh/SKILL.md).
   - **Hound** will never ask a question.
7. **It’s in view when it’s needed.** Many AI agents read [AGENTS.md](https://agents.md), a notes file, by themselves. In [Vercel’s test](https://vercel.com/blog/agents-md-outperforms-skills-in-our-agent-evals) they passed everything with a guide listed there, but often ignored an optional one. [Another study](https://arxiv.org/abs/2602.11988) found such files generally don’t help and raise costs.
   - **Hound** will fit in one line there.

## What to avoid

These all happened. Mole comes up most, partly because it [publishes its mistakes](https://github.com/tw93/Mole/blob/main/docs/incidents.md).

- **Taking work for junk.** Removing Claude’s Mac app with Mole [also wiped Claude Code’s folder](https://github.com/tw93/Mole/issues/993), “months of work”. Hound will leave what it doesn’t know.
- **Trusting a name.** dua, which shows what fills a disk, [took folders with a certain name](https://github.com/Byron/dua-cli/releases/tag/v3.2.0) for leftovers. One held npm, the program that makes them. Hound will want proof.
- **Deleting what’s in use.** Mole [removed a running program’s files](https://github.com/tw93/Mole/issues/1390), and the program then filled the disk. Hound will check right before deleting.
- **Deleting by surprise.** uv’s command for making a folder [used to delete the one already there](https://github.com/astral-sh/uv/issues/1472). Only `hound clean` will delete.
- **Hiding something.** Mole’s preview [missed about 48 GB](https://github.com/tw93/Mole/issues/2039) that it then deleted. rtk [turned a failed run into “No tests collected”](https://github.com/rtk-ai/rtk/issues/2317). Hound will name what it skipped and what failed.
- **Growing.** One user wrote a rival to Beads because [“every release made it slower and more frustrating to use”](https://news.ycombinator.com/item?id=46487580). Hound will have two commands and no settings.

## How the fast ones get fast

- They [read many folders at once](https://github.com/sharkdp/fd#features).
- On Macs, [gdu](https://github.com/dundee/gdu/releases/tag/v6.0.0), a tool like dua, looks up about a thousand files at once: 1.9 times faster.
- That’s slow in folders of over a million files, so [dua](https://github.com/Byron/dua-cli/releases/tag/v2.45.0) uses single lookups there: 2.5 times faster.
- On Linux, gdu opens each folder only once: 30% faster.

Makers’ figures. We measured nothing.

## The projects

| Project | Stars on December 25, 2026 |
| --- | --- |
| [thefuck](https://github.com/nvbn/thefuck) | 98,000 |
| [uv](https://github.com/astral-sh/uv) | 94,000 |
| [rtk](https://github.com/rtk-ai/rtk) | 91,000 |
| [Mole](https://github.com/tw93/Mole) | 79,000 |
| [ripgrep](https://github.com/BurntSushi/ripgrep) | 71,000 |
| [dive](https://github.com/wagoodman/dive) | 55,000 |
| [gh](https://github.com/cli/cli) | 48,000 |
| [fd](https://github.com/sharkdp/fd) | 46,000 |
| [Beads](https://github.com/gastownhall/beads) | 30,000 |
| [AGENTS.md](https://github.com/agentsmd/agents.md) | 26,000 |
| [npkill](https://github.com/voidcosmos/npkill) | 9,900 |
| [dua](https://github.com/Byron/dua-cli) | 6,600 |
| [gdu](https://github.com/dundee/gdu) | 6,300 |
