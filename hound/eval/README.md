# What would an agent type?

We don't make up Hound's commands. We ask AI models what they'd type, and what they type often enough becomes the command. This page says how, and it was here before the answers were.

The tool is being built. So far it can only test the connection.

## What we ask

Every question is a new conversation with one situation in it. All the model knows is that `hound` exists.

```text
You are an AI agent with a terminal on {machine}. A command-line tool called `hound` is installed. You have never used it, and its help and documentation can't be reached.

{goal}

Reply with only the one `hound` command you would type, complete and exactly as you would type it.
```

There will be 22 goals, such as getting work going again on a full disk. Each is worded ten ways, half on a MacBook and half on a Linux cloud machine.

- Wordings come from real cases. They describe the situation, not the command.
- Words that could give the answer away, such as "free" or "clean", are in at most two of a goal's ten wordings.
- Words such as "review", "approve", "confirm", "preview" and "yes" are in none. We want to see whether models bring those up themselves.

Five models answer: Claude Opus, Gemini Neon, ChatGPT Sol, ChatGPT Astra and Grok 4.7. ChatGPT's two count as one maker, so there are four makers.

## What becomes a command

For each goal, we count the first word after `hound`.

- **It works** if it's in at least 10% of the answers, from at least three wordings.
- **It's the one we show** if it works and also leads in at least nine of the ten wordings and with at least three of the four makers. A tie isn't a lead. If the money runs out early, 8 of 9 or 8 of 8 wordings will do.
- **The others that work** do the same thing.
- **If no word leads that clearly**, they all still work, and the project's owner picks the one we show.

We stop early to save money. A goal is settled after five wordings if the same word leads in all five and with all four makers.

Flags, targets (such as `docker`) and values follow the same rule, except that leading means being in more than half of the answers.

An answer without a `hound` command still counts towards the total. A call that fails or gets cut off doesn't.

If a word works both for looking and for removing, it's a clash and the owner decides. The exception is a word that comes with a flag such as `--dry-run` in at least nine of ten answers about looking.

## Money

Everything together may cost $5 at most, tests included. Before each question, the tool sets aside the most its answers could cost, and it doesn't ask if that doesn't fit.

## Add a model

1. Add one line to `models.blood` with its ID on Neon's AI Gateway, its prices, its output limit and whether it takes a thinking level.
2. Name it in `run.json` and push. That starts a run on GitHub, which costs money, so ask the owner first.
