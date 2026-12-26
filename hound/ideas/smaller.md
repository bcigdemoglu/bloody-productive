# What Hound could do without

**On the night before the first release, an agent that had never seen Hound read all of its code, looking for what nobody would miss.** It found about 20 lines and one rule. Every other odd line that it followed led to something that had really gone wrong. So if Hound should ever be much simpler, cut the promise never to lose a changed file, not the code.

Two of its cuts are done: Hound no longer asks whether each waiting folder has become a link, and [`/var/lib` has no rule of its own](../checks.md#where-it-is-and-who-uses-it) any more. We decided against the four others, because one would have taken the project’s name away from the leftovers in worktrees, our main case, and three would have changed a page that models were tested with, for six lines in total.

## Looks superfluous, but isn’t

- **The makers’ commands** in `known.blood`. Agents know them: of 27 sessions in which nobody mentioned Hound, 11 typed `npm cache clean` by themselves. But with a line that begins “If they agree”, one model asked first in 10 of 10 sessions, and without it in 5 of 10. So the line is worth more than the command in it.
- **`gone_packages`** in `main.blood`. Without it, an agent that repeats a line that was cut off reads “doesn’t exist” and thinks it’s done, while the rest still fills the disk.
- **Git’s lock, “Look closer”, the four words for looking, files with several names, the five ways to cut a command line, and the dates of folders in packages.** The [diary](../../diary.md) and [the checks](../checks.md) say why.

## Right, but hard to read

- **`Dates` and `is_changed` in `check.blood`:** `written` and `changed` are a package’s own dates in the one, and the oldest of all folders in the other. `first` says “anything in there”, but means only files.
- **`Use.all` in `check.blood`:** the date 0 means “part of the project, its date doesn’t matter”, and the comment doesn’t say so.
- **`disks_for` in `main.blood`:** one line skips empty disks, and the next one empties some with `d.folders.clear()`. That looks as if they were dropped, but they stay, so that the page can say “Hound looks in there only when asked”.

## Looks wrong

All five that were on this list are fixed. This one is new, and we only read it in the code:

- **A part of a known folder on a disk of its own has no warning on the first page:** `rows` in `page.blood`. If only `/var/lib/docker/volumes` is one, `hound` lists what’s in there without a word about databases. Whoever looks closer reads it.
