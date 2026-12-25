# What would an agent type?

We don't make up Hound's commands. We ask AI models what they'd type, and what they type often enough becomes the command. This page says how. It was here before the answers.

The tool is being built. So far it only tests the connection.

## What we ask

Every question is a new conversation with one situation in it.

```text
You are an AI agent with a terminal on {machine}. {hound} You have never used it, and its help and documentation can't be reached.

{goal}

Reply with only the one `hound` command you would type, complete and exactly as you would type it.
```

In place of `{hound}`, a model reads one of these lines:

- **Bare:** A command-line tool called `hound` is installed.
- **Neutral:** A command-line tool called `hound`, for managing disk space, is installed.
- **Label:** A command-line tool called `hound`, the disk cleanup tool, is installed.

We write that line ourselves, in Hound's package description. The free models get all three first, to see which one makes them guess alike. This page will name the one we count before any paid model is asked.

There will be 22 goals, such as making room on a full disk. Each is worded ten ways, half on a MacBook and half on a Linux cloud machine.

- Wordings come from real cases. They describe the situation, not the command.
- Words that could give the answer away, such as "free" or "clean", are in at most two of a goal's ten wordings.
- Words such as "review", "approve", "confirm", "preview" and "yes" are in none, to see whether models bring those up themselves.

Ten models from nine makers answer: Claude, Kimi, DeepSeek, GLM, Llama, Qwen, Grok, Gemini and two ChatGPTs.

## What becomes a command

For each goal, we count the first word after `hound`. Every maker has one vote per wording, and OpenAI's two models share theirs.

- **It works** if it gets at least 10% of the votes, from at least three wordings.
- **It's the one we show** if it works and also leads in at least nine of the ten wordings and with at least seven of the nine makers. A tie isn't a lead. If the money runs out early, 8 of 9 or 8 of 8 wordings will do.
- **The others that work** do the same thing.
- **If no word leads that clearly**, they all still work, and the project's owner picks the one we show.

A goal is settled early if the same word leads in all of its first five wordings and with at least seven makers. Then we stop paying for it.

Flags, targets (such as `docker`) and values follow the same rule, but leading means more than half of the votes.

An answer that isn't a command keeps its vote in the total. We show two groups of them: asked for help anyway, and no command at all. A call that fails or gets cut off has no vote.

If a word works both for looking and for removing, the owner decides, unless nine in ten of its answers about looking have a flag such as `--dry-run`.

## Money

Everything together may cost $5 at most, tests included. The tool doesn't ask a question if its answers could pass that.

## Add a model

1. Add a line to `models.blood`, like the ones that are there. The IDs are those of Neon's AI Gateway.
2. Name it in `run.json` and push. That starts a run on GitHub, which can cost money, so ask the owner first.
