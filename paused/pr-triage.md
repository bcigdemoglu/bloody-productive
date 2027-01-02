An agent that reads the page once now finds more on it, and what it suggests next leads somewhere.

Closes #111.

- **Known caches don't vanish any more.** If npm's cache ends up in "everything else", that line names it: `Also in there, and hound FOLDER shows what a person can clear: /home/ada/.npm (70 MB)`. Three at most, and only those that take more than a hundredth of everything.
- **A rest that's nearly all one thing has its name.** In a folder with two big files, both are listed now, although the first one explains nine tenths.
- **"Look closer" never names a folder that the page has already explained,** such as one with a single big file in it.
- **The path of a file starts after the folder's,** because that's in the same line: `130 MB of that is one file: m/weights.bin`.
- **"Left out unless you name one" only names what's in the folder that you asked about.** After `hound clean FOLDER`, it still names more on Linux if Hound looked through the whole machine for programs that use something from in there.

**On the issue's example:** the whole page went from 957 to 983 bytes, because it now names npm's cache, and the page for `.cache` from 784 to 658. Both take about 13 ms, as before.

**What we didn't let through:** the first version gave the second big file the whole rest, with a tiny third file in it. Then somebody could take the two lines for everything, and delete the folder. Now `8.0 KB  everything else` stays below them.

What `hound clean` deletes doesn't change.

**Tested:** the small tests in memory and on a disk, where folders take room. All 119 strange machines here, one of them new. The big round, together with #119, #120 and #121: seven versions of Linux and three Macs. **Not tested:** whether agents now need fewer commands.

About 3 KB more (static, Linux x64).

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01EuNCtHTwTdCT51CcT1H6qM
