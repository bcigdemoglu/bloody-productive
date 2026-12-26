# What the challengers changed

**Before building Hound, we gave the idea to people who had no stake in it: fresh agents that knew nothing of our work, and models from nine makers.** We changed the plan after each group and gave it to the next, until nobody found anything that would change what gets built first.

## Four designers

They only knew the problem. All four came up with the same tool: `hound` looks, `hound clean` deletes at once what comes back and nobody uses. No yes flag, no undo, no settings, and nothing that a person made. Our own draft had eight commands.

## Four who tried to refute us

- **Ten commands are too many.** Four understand 59% of the models’ first words, ten understand 71%. So we made wrong guesses harmless instead.
- **No undo.** If only replaceable things go, there’s nothing to undo. If copies are kept, no room comes back.
- **A name proves nothing.** Hugging Face keeps its login in its cache folder. So Hound judges by proof and not by a list of names.
- **Logs aren’t rubbish after a week.** Some tools keep people’s prompts in theirs. And one log grew by 254 GB in 35 minutes, so a week is too late as well.

## Four specialists

- **The machine’s own tools looked like a project.** They passed every check we had. Now the folder has to be in a git project.
- **Looking for running programs isn’t enough.** In two busy worktrees it hit in 2 of 60 looks. Quiet time protects better.
- **On a Mac, looking can put questions on the screen.** Hound stays out of those folders and says so.
- **Free isn’t usable.** One machine had 240 GB free, and programs could use 57.

## Models from nine makers

| Question | Answer |
|---|---|
| May old logs go? | Show them, never delete them: 6 of 9 |
| How long must a project be quiet? | A week, but an hour if the disk is nearly full: 6 of 9 |
| What if packages would have to be downloaded again? | Leave them: 6 of 9 |
| Delete at once, or list first and ask for a code? | A code: 5. At once: 4 |
| Build it? | As it is: 4. Change one thing first: 4. Don’t: nobody |

The third answer settled the fourth. What `hound clean` takes at once can come back without the internet. For the rest, you have to name the project. [All answers](../eval/results/round-11.md)

## Real installs

We deleted and restored 13 projects by hand, and then tried to cheat. A package folder made by hand passed every check and was lost for good. So did test inputs in Go’s cache that existed nowhere else. Now npm’s own list has to name everything, and Hound leaves the download caches to their makers’ commands. [All checks](../checks.md)

## What we didn’t follow

Several would drop finding duplicates and organizing files altogether. They’re useful on people’s own computers, so they stay on the list for later.
