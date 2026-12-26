# What Hound could do without

**On the night before the first release, an agent that had never seen Hound read all of its code, looking for what nobody would miss.** It found about 20 lines and one rule. Every other odd line that it followed led to something that had really gone wrong. So if Hound should ever be much simpler, cut the promise never to lose a changed file, not the code.

All of this waits until after the release. We counted the lines in a copy. It passed `blood check`, apart from two tests of the very things that were gone. No test has run without them.

## What can go, biggest gain first

1. **The check that a waiting folder hasn’t become a link:** `if path_of(folder) is .Some(real) && real != path.view_of() { … }` in `walk.blood`, and `mac_path_of` in `mac.blood`. 8 lines, a test of 33, and one question to the system per waiting folder.
   - **Why:** at worst, one look shows a wrong number. Before anything goes, Hound checks it all again.
   - **Against it:** in a test that swapped folders all the time, 498 of 1,114 looks counted things outside.
2. **Whose leftovers these are:** `project_with` in `git.blood` and `let of = …` in `main.blood`. 8 lines for “of /home/me/shop”, beside the path `/home/me/shop/.git/hound-look-…`.
   - **Against it:** for a worktree, that path doesn’t name the project.
3. **Four ways to say “Hound leaves … alone”:** `let is_rest = …` and `let rest = …` in `main.blood`. 2 lines. `hound clean` says “Hound leaves these alone” about the same list.
   - **Against it:** “everything” shows at a glance that nothing can go.
4. **“at the start”:** `is_start` in `page.blood`. One line, a parameter and a branch. The usual line about the disk begins with the same number.
   - **Against it:** the first line of a cleaning would say more than anybody compares later.
5. **The comma in “only 1,200 more files fit”:** `let last = …` and `let number = …` in `page.blood`. 2 lines, for a number that’s always below 200,000.
   - **Against it:** 150,000 is easier to read than 150000.
6. **The rule for `/var/lib`:** `if inside(folder, b"/var/lib").is_some() { … }` in `check.blood`, its row in [the checks](../checks.md), and its trap in the trials.
   - **Why:** it began as a rule about containers’ images, and `is_in_container` does that now. `/srv` and `/opt` have no such rule. The one real case speaks against it: 30 Buildkite agents filled a disk there, and Hound would leave all of it alone unless somebody names each project.
   - **Against it:** it makes Hound less careful.
   - **First:** teach `is_in_container` about LXC, Incus (`…/rootfs/…`) and systemd-nspawn (`/var/lib/machines/…`). We haven’t tried those.

## Looks superfluous, but isn’t

- **The makers’ commands** in `known.blood`. Agents know them: of 27 sessions in which nobody mentioned Hound, 11 typed `npm cache clean` by themselves. But with a line that begins “If they agree”, one model asked first in 10 of 10 sessions, and without it in 5 of 10. So the line is worth more than the command in it.
- **`gone_packages`** in `main.blood`. Without it, an agent that repeats a line that was cut off reads “doesn’t exist” and thinks it’s done, while the rest still fills the disk.
- **Git’s lock, “Look closer”, the four words for looking, files with several names, the five ways to cut a command line, and the dates of folders in packages.** The [diary](../../diary.md) and [the checks](../checks.md) say why.

## Right, but hard to read

- **`Dates` and `is_changed` in `check.blood`:** `written` and `changed` are a package’s own dates in the one, and the oldest of all folders in the other. `first` says “anything in there”, but means only files.
- **`Use.all` in `check.blood`:** the date 0 means “part of the project, its date doesn’t matter”, and the comment doesn’t say so.
- **`disks_for` in `main.blood`:** one line skips empty disks, and the next one empties some with `d.folders.clear()`. That looks as if they were dropped, but they stay, so that the page can say “Hound looks in there only when asked”.

## Looks wrong

We only read this in the code and haven’t tried it.

- **Two disks of the same size count as one:** `else if !sizes.contains(size)` in `main.blood`. Take `/` and `/data` with 100 GB each. `/` holds 10 GB of files and a deleted log of 60 GB that a program still has open. `/data` holds 80 GB of files. Hound counts 70 GB as used and finds 90, so it never says that 60 are missing. Comparing what’s used as well as the size should do. The test for this has disks of 30 and 60 GB, so it can’t notice.
- **With `sudo`, only root’s folders have their warnings:** `about` in `known.blood` looks in `HOME`, and on Linux that’s usually `/root` then. So whatever lies in `/home/me` only says “A person decides.” That’s on purpose, because the command would clear root’s own cache. But without the command, as for a part, the warning would be right. 3 of 68 sessions tried `sudo hound`, on a machine that has no `sudo`.
- **A known folder that’s a disk of its own loses its warning on the first page:** `is_vague` in `biggest.blood`. If `/var/lib/docker` is one, `hound` goes deeper and says “/var/lib/docker/overlay2    A person decides.”, not a word about containers and databases. Whoever then looks closer reads it.
- **A folder whose name only starts with `node_modules`:** `std.bytes.find(link, 0, link.len(), b"/node_modules")` in `check.blood`. With a link from `~/node_modules_old/app/node_modules` to `~/shop/node_modules`, Hound takes the whole home folder for the project that uses it. So `shop` looks used all the time and never goes. That’s rare, and on the safe side.
- **The page can name the neighbour:** in a copy made with `cp -al`, somebody replaced the package `one`, and Hound said that `two` “was changed after npm put it there”. It’s right to keep the folder, but whoever looks into `two` finds nothing. It depends on the order in which the disk lists them.
