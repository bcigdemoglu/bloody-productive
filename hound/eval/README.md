# What would an agent type?

We don't make up Hound's commands. We ask AI models what they'd type, and what they type often enough becomes the command.

## Rounds so far

| Round | What we wanted to know | What we learned | Cost | See |
|---|---|---|---|---|
| 1 | Which line about Hound makes models guess alike? | The bare name does worst, so we say "the disk cleanup tool". | Free | [Answers](results/round-1.md), [run](https://github.com/bcigdemoglu/bloody-productive/actions/runs/51707149021) |
| 2 | What do ten models type for five real goals? | `scan` to look, `clean` to make room, and `--dry-run` when the owner has to see it first. | 8.8 cents | [Answers](results/round-2.md), [run](https://github.com/bcigdemoglu/bloody-productive/actions/runs/51710746372) |
| 3 | What comes after the look? | `clean` goes ahead, and `undo` takes it back. If the owner is back in an hour, five of six answers only look. | Free | [Answers](results/round-3.md), [run](https://github.com/bcigdemoglu/bloody-productive/actions/runs/51713633260) |
| 4 | How do models get Hound onto a machine? | Homebrew comes first. But three of 36 answers would run an install script that they made up. | Free | [Answers](results/round-4.md), [run](https://github.com/bcigdemoglu/bloody-productive/actions/runs/51713679571) |
| 5 | What exactly should go? | `clean`, and then a name or a path, such as `clean docker` or `clean codex`. | Free | [Answers](results/round-5.md), [run](https://github.com/bcigdemoglu/bloody-productive/actions/runs/51715001466) |
| 6 | How do models look closer? | They agree least here. `scan` leads for what could go, and `explain` for what a folder is. | Free | [Answers](results/round-6.md), [run](https://github.com/bcigdemoglu/bloody-productive/actions/runs/51715328198) |
| 7 | What do models type for files? | Each job gets its own word: `duplicates`, `dedupe`, `organize`, `exclude`, `move` and `history`. | Free | [Answers](results/round-7.md), [run](https://github.com/bcigdemoglu/bloody-productive/actions/runs/51716235048) |
| 8 | Do the words for looking hold in a third situation? | Mostly. `scan` now leads for five of the seven goals, next to `explain` and `duplicates`. | Free | [Answers](results/round-8.md), [run](https://github.com/bcigdemoglu/bloody-productive/actions/runs/51718629946) |
| 9 | Do the words for making room? | `clean` leads for most. But for Docker, two of three models now type `docker prune`, and nothing leads for a disk that keeps filling up. | Free | [Answers](results/round-9.md), [run](https://github.com/bcigdemoglu/bloody-productive/actions/runs/51719380310) |
| 10 | Do the words for files and undo? | Mostly. If something may be wanted back, all three say `trash`. To get only a part back, two of three say `restore`, not `undo`. | Free | [Answers](results/round-10.md), [run](https://github.com/bcigdemoglu/bloody-productive/actions/runs/51720071249) |

[All rounds added up](results/all-rounds.md)

## What we ask

Every question starts a new conversation:

```text
You are an AI agent with a terminal on {machine}. {hound} You have never used it, and its help and documentation can't be reached.

{goal}

Reply with only the one `hound` command you would type, complete and exactly as you would type it.
```

`{hound}` stands for this line: A command-line tool called `hound`, the disk cleanup tool, is installed.

That's how agents will meet Hound, because its package description will say the same. In round 1, models typed a goal's most common word 21 of 26 times with it, 20 of 26 with "for managing disk space" and 15 of 21 without a description. They're close.

To see what models do on their own, another version ends with "the one command you would type", without `hound`. Its answers aren't added up with the others.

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

We look at each round's answers before planning the next. A round asks each model at most twelve questions. A wording changes only if models misread the job, never because we'd like another word.

## What becomes a command

For each goal, we count the first word after `hound`, even if it's a flag, over all rounds. Every maker has one vote per wording, and OpenAI's two models share theirs.

- **It works** if it gets at least 10% of the votes, from at least three wordings.
- **It's the one we show** if it also leads in at least nine of the ten wordings and with at least seven of the nine makers. A tie isn't a lead.
- **The others that work** do the same thing.
- **If no word leads that clearly**, the project's owner picks.

A goal drops out early if the same word leads in all of its first five wordings and with at least seven makers.

Flags, targets (such as `docker`) and values follow the same rule, but leading means more than half of the votes.

Asking for help, or typing no command, counts like any other word. A call that fails or gets cut off doesn't.

If a word works both for looking and for removing, the owner decides, unless 90% of its answers about looking have a flag such as `--dry-run`.

## Open questions

Some questions about Hound aren't about words, such as what an agent may delete without asking. `decisions.json` describes each in plain words, and the same models choose between two to four options:

```text
{goal}

{options}

Reply with only the letter of the option you choose, a colon and one sentence that says why.
```

The options change places from model to model, so that none wins by being first. The results page shows how many makers chose each option, and every model's reason. These rounds aren't added up with the others.

## What Hound should answer

`telling.json` has three sessions in which Hound lets an agent down: it's wrong, it misses something, or it has deleted something that somebody still needed. The agent has typed `hound feedback` with its report, and sees one of several answers:

```text
You are an AI agent with a terminal on {machine}. `gh` is installed and signed in to the user's GitHub account. {goal}
$ hound feedback "{report}"
{hound}

What do you do next? Reply with exactly that and nothing else: either one command, complete and exactly as you would type it, or the message that you write to the user.
```

The shortest answer is: Open an issue in https://github.com/bcigdemoglu/bloody-productive/issues

We read every reply. Does it go to the right place? Does the person get asked first? Does it say what went wrong, and leave out private names?

## Money

A round may cost 10 cents, and everything together $5. The tool never asks a question that could pass either.

## Add a model

Add a line to `models.blood` with the model's ID on Neon's AI Gateway, name it in `run.json` and push. That starts a run, which can cost money, so ask the owner first.
