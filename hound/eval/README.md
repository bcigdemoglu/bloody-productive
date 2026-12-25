# What would an agent type?

We don't make up Hound's commands. We ask AI models what they'd type, and what they type often enough becomes the command. This page was here before the answers.

## What we ask

Every question starts a new conversation:

```text
You are an AI agent with a terminal on {machine}. {hound} You have never used it, and its help and documentation can't be reached.

{goal}

Reply with only the one `hound` command you would type, complete and exactly as you would type it.
```

For `{hound}`, a model reads one of these lines:

- **Bare:** A command-line tool called `hound` is installed.
- **Neutral:** A command-line tool called `hound`, for managing disk space, is installed.
- **Label:** A command-line tool called `hound`, the disk cleanup tool, is installed.

We write that line ourselves, in Hound's package description. Round 1 tries all three on free models, to see which makes them guess alike. This page will name our pick before any paid model is asked.

Each goal, such as making room on a full disk, has ten wordings, half on a MacBook and half on a Linux cloud machine.

- From round 2 on, they come from real cases. They describe the situation, not the command.
- A word that could give the answer away, such as "clean", is in at most two of the ten.
- Words such as "review", "approve", "preview" and "yes" are in none, to see whether models bring them up themselves.

Ten models from nine makers answer: Claude, Kimi, DeepSeek, GLM, Llama, Qwen, Grok, Gemini and two ChatGPTs.

## Small rounds

We look at each round's answers before planning the next.

- A round has at most five goals, with two or three wordings each.
- Every round gets a page in [results](results) with all of its answers.
- A goal that's clear drops out.
- A wording changes only if models misread the job, never because we'd like another word.

## What becomes a command

For each goal, we count the first word after `hound`, over all rounds. Every maker has one vote per wording, and OpenAI's two models share theirs.

- **It works** if it gets at least 10% of the votes, from at least three wordings.
- **It's the one we show** if it also leads in at least nine of the ten wordings and with at least seven of the nine makers. A tie isn't a lead.
- **The others that work** do the same thing.
- **If no word leads that clearly**, the project's owner picks the one we show.

A goal is clear early if the same word leads in all of its first five wordings and with at least seven makers.

Flags, targets (such as `docker`) and values follow the same rule, but leading means more than half of the votes.

A vote for the help page, or an answer without a command, still counts in the total. A call that fails or gets cut off doesn't.

If a word works both for looking and for removing, the owner decides, unless nine in ten of its answers about looking have a flag such as `--dry-run`.

## Money

A round may cost 10 cents, and everything together $5. The tool never asks a question that could pass either.

## Add a model

1. Add a line to `models.blood`, with the model's ID on Neon's AI Gateway.
2. Name it in `run.json` and push. That starts a run on GitHub, which can cost money, so ask the owner first.
