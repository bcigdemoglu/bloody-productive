---
id: whole-issue
name: Does all that its issue asks for
mode: error
report: platform
---

Look at each issue that this pull request says it closes, such as with "Fixes #73". List everything that the issue asks for, also in its title, and look for each in the changed files.

Pass if all of it is there, or if this pull request doesn't say that it closes an issue. "Part of #73" doesn't close one.

Fail if anything is missing or only half done. Say what, and what would be enough.

- What a pull request says about its own code proves nothing. Only the code does.
- If the issue asks for something that no file can show, such as a test with agents, the pull request has to say what came out.
- If the issue leaves a choice, any of its ways is fine.

For example, an issue asks to name the right command on the screen. If the screen then says "repeat the original command", that fails, because it doesn't name one.
