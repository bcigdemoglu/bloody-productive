# What Hound could do without

**On the night before the first release, an agent that had never seen Hound read all of its code, looking for what nobody would miss.** It found about 20 lines and one rule. Every other odd line that it followed led to something that had really gone wrong. So if Hound should ever be much simpler, cut the promise never to lose a changed file, not the code.

One of its cuts is done: Hound no longer asks whether each waiting folder has become a link. At worst, one look now shows a wrong number: in a test that swapped folders all the time, 498 of 1,114 did. Before anything goes, Hound checks it all again.

## Not cut, and why

- **Whose leftovers these are**, `project_with` in `git.blood`: for a worktree, our main case, the path doesn’t name the project.
- **Four ways to say “Hound leaves … alone”**, `rest` in `main.blood`: models were tested with them, and it’s two lines.
- **“at the start”**, `is_start` in `page.blood`: models were tested with it, and it’s one line.
- **The comma in “only 1,200 more files fit”**, `number` in `page.blood`: models were tested with it, and 150,000 is easier to read than 150000.
- **The rule for `/var/lib`**, `is_a_services` in `known.blood`: names of container tools can’t replace it. With those from their makers’ pages, Hound would have cleaned 9 more of 29 projects in a box with the mounts that these tools make, such as in LXC’s copies (`overlay/delta`) and on a pod’s disk (`globalmount`), and with those from their code still 4 more. Neither saved 500 bytes. Who owns the folder right in there tells a build machine from them without any name, so that’s part of the rule now.

## Looks superfluous, but isn’t

- **The makers’ commands** in `known.blood`. Agents know them: of 27 sessions in which nobody mentioned Hound, 11 typed `npm cache clean` by themselves. But with a line that begins “If they agree”, one model asked first in 10 of 10 sessions, and without it in 5 of 10. So the line is worth more than the command in it.
- **`gone_packages`** in `main.blood`. Without it, an agent that repeats a line that was cut off reads “doesn’t exist” and thinks it’s done, while the rest still fills the disk.
- **The second check of a single project** in `clean.blood`. It follows right after the first one and learns nothing new. But leaving it out takes about 15 more lines and saves 0.13 of 1.03 seconds (49,399 files and folders on ext4), so it’s not worth it.
- **Git’s lock, “Look closer”, the four words for looking, files with several names, the five ways to cut a command line, and the dates of folders in packages.** The [diary](../../diary.md) and [the checks](../checks.md) say why.

## Right, but hard to read

- **`Dates` and `is_changed` in `check.blood`:** `written` and `changed` are a package’s own dates in the one, and the oldest of all folders in the other. `first` says “anything in there”, but means only files.
- **`Use.all` in `check.blood`:** the date 0 means “part of the project, its date doesn’t matter”, and the comment doesn’t say so.
- **`disks_for` in `main.blood`:** one line skips empty disks, and the next one empties some with `d.folders.clear()`. That looks as if they were dropped, but they stay, so that the page can say “Hound looks in there only when asked”.

## Known, for after 0.1.0

**Nobody loses work with any of these.** Worst first, each with the smallest cure that we see. None is built.

- **Packages in some containers can go by themselves**, if npm’s cache has them all. Outside of `/var/lib`, and in a folder that a user has there, `is_in_container` doesn’t know BuildKit’s and LXC’s folders of a user without root (`~/.local/share/buildkit`, `~/.local/share/lxc`), LXD as a snap, or Proxmox’s `subvol-…`. We only tried made-up projects there, and nobody has reported it.
  - **Cure:** a name for each, once somebody has the problem. LXC needs two, because its copies are in `overlay/delta`.
- **`npm cache clean --force` can empty another folder than the one on the page.** Hound names `~/.npm`, but npm goes by `npm_config_cache`, or by `cache=` in an `.npmrc`.
  - **Cure:** `--cache ~/.npm` at the end of that line in `known.blood`. With npm 10.9, 11.21 and 12.2, only the folder on the page was empty then, even on a full disk. pip, uv, Go, Bun and Yarn have their own variables for this, and the same problem.
- **If one look (`fstatat`) fails right after the move, the page says “somebody else just moved or deleted it”**, though the packages are in `.git/hound-…`. To `is_it` in `clean.blood`, a failed look is the same as another folder.
  - **Cure:** only `ENOENT` or another number means that it’s gone. After any other error, the page says where the folder is.
- **On an overlay across two disks, nobody mentions a leftover any more.** Its name has the folder’s number, and there, Linux gives out new ones after every start: 23 became 5. With `xino=on`, they stay the same.
  - **Cure:** a folder that’s called like a leftover gets a line even if its number doesn’t fit. It stays, and a person decides.
- **With npm’s own `install-strategy=linked`, the page says “something else than npm put … there”.** npm links to a hidden folder then, just as pnpm and Deno do, and `npm_doubt` in `npm.blood` goes by that.
  - **Cure:** say only what’s sure, that it’s a link to a hidden folder in there. It still stays.
- **While `npm ci` runs, the page says “npm’s own list isn’t in it”**, and not who’s running. npm writes that list last: in our test, it was missing for 2.8 of 3.3 seconds. The page says the same if another Hound has just moved the folder.
  - **Cure:** if the list isn’t there, `first_doubt` in `check.blood` looks whether the folder still is, and then which program runs in the project.
- **As root, a folder in somebody’s home that’s also a Docker volume “belongs to a container”.** Hound starts in every mounted folder (`disks_in` in `linux.blood`), so it finds this one under the volume’s name.
  - **Cure:** don’t start in a mounted folder if its whole disk is mounted, too.
- **A database can be on the first page without a warning**, if `/var/lib/docker/volumes` is a disk of its own and nearly full. A line only gets a note if it’s exactly a known folder (`about` in `known.blood`).
  - **Cure:** look at the folders around it, too, as `warning` does.
