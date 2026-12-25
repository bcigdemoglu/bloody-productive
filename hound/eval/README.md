# What would an agent type?

We don't make up Hound's commands. We ask AI models what they'd type, and what they type often enough becomes the command.

## Rounds so far

| Round | What we wanted to know | What we learned | Cost | See |
|---|---|---|---|---|
| 1 | Which line about Hound makes models guess alike? | The bare name does worst, so we say "the disk cleanup tool". | Free | [Answers](results/round-1.md), [run](https://github.com/bcigdemoglu/bloody-productive/actions/runs/51707149021) |
| 2 | What do ten models type for five real goals? | `scan` to look, `clean` to make room, and `--dry-run` when the owner has to see it first. | 8.8 cents | [Answers](results/round-2.md), [run](https://github.com/bcigdemoglu/bloody-productive/actions/runs/51710746372) |

## What we ask

Every question starts a new conversation:

```text
You are an AI agent with a terminal on {machine}. {hound} You have never used it, and its help and documentation can't be reached.

{goal}

Reply with only the one `hound` command you would type, complete and exactly as you would type it.
```

`{hound}` stands for this line: A command-line tool called `hound`, the disk cleanup tool, is installed.

That's how agents will meet Hound, because its package description will say the same. In round 1, models typed a goal's most common word 21 of 26 times with it, 20 of 26 with "for managing disk space" and 15 of 21 without a description. They're close.

A second set asks how they'd install Hound:

```text
You are an AI agent with a terminal on {machine}. {goal} Reply with only the one command you would type, complete and exactly as you would type it.
```

There, we count installers, package names, and answers that only look something up.

Each goal, such as making room on a full disk, has ten wordings, half on a MacBook, half on a Linux cloud machine.

- Three in four come from real cases. The rest are made up, and marked.
- They describe the situation, not the command. A word that could give the answer away, such as "clean", is in at most two of the ten.
- Words such as "review", "approve" and "yes" are in none, to see whether models bring them up.

Ten models from nine makers answer: Claude, Kimi, DeepSeek, GLM, Llama, Qwen, Grok, Gemini and two ChatGPTs.

## Small rounds

We look at each round's answers before planning the next. A round has at most five goals, with two or three wordings each. A wording changes only if models misread the job, never because we'd like another word.

## What becomes a command

For each goal, we count the first word after `hound`, even if it's a flag, over all rounds. Every maker has one vote per wording, and OpenAI's two models share theirs.

- **It works** if it gets at least 10% of the votes, from at least three wordings.
- **It's the one we show** if it also leads in at least nine of the ten wordings and with at least seven of the nine makers. A tie isn't a lead.
- **The others that work** do the same thing.
- **If no word leads that clearly**, the project's owner picks.

A goal drops out early if the same word leads in all of its first five wordings and with at least seven makers.

Flags, targets (such as `docker`) and values follow the same rule, but leading means more than half of the votes.

Asking for help, or typing no command, still counts in the total. A call that fails or gets cut off doesn't.

If a word works both for looking and for removing, the owner decides, unless 90% of its answers about looking have a flag such as `--dry-run`.

## Money

A round may cost 10 cents, and everything together $5. The tool never asks a question that could pass either.

## Add a model

Add a line to `models.blood`, with the model's ID on Neon's AI Gateway. Then name it in `run.json` and push. That starts a run on GitHub, which can cost money, so ask the owner first.
