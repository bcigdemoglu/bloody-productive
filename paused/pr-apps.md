Two things that Hound took for something else. Neither could make you lose anything.

Closes #118.

**1. `App` isn't `app` on Linux.** If git had `App/package.json` and `App/package-lock.json`, they also counted for the folder `app`, so its packages could go although git has nothing of `app`. Now Linux needs the exact name. On a Mac, both are still the same folder. And whatever git has in a folder makes it stay, in capitals or not.

**2. `/dev/fd/62` in a command line isn't Hound's own file.** `cmp <(a) <(b)` is really `cmp /dev/fd/63 /dev/fd/62`, and that means "my open file 62". Hound looked that up as its own, and during its last look, that can be the folder it's about to delete. So `cmp` seemed to use it, and it stayed for no reason. Hound sees every program's open files anyway, so it doesn't look these names up any more.

**How we found the second one:** a small test was red about once in thirty runs. It ran 65 times until it happened twice, and wrote down what it saw. The new test makes it happen every time.

**Tested:** small tests for both, red before. The issue's checks on Linux with the built program. In a repository with 7,454 files, 342 of them with capitals, a look takes as long as before. **Not tested:** disks on Linux that don't tell `App` and `app` apart. There, packages stay once too often.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01EuNCtHTwTdCT51CcT1H6qM
