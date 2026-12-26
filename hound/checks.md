# What Hound checks

**Before a folder goes, all of this has to be proven, right then.** Every check is here because something went wrong without it, or would have. If one can’t be made, it counts as failed, and the folder stays.

This page belongs to [Hound](../Hound.md), which clears npm’s `node_modules` so far. We tried it by hand first, with throwaway scripts: we installed 13 public projects with npm or Yarn, among them React, webpack and TypeScript, built and tested them, deleted `node_modules` and brought it back. Of 465,701 files, folders and links, 465,699 came back identical. The other two were npm’s own lists. Six projects came back with no internet at all.

## What’s in it, and whether it comes back

| Check | Without it |
|---|---|
| It’s in a git project, and git has the `package.json` and `package-lock.json` beside it. | A cloud machine’s own tools live in a `node_modules` too. 36 commands would have vanished. |
| The project’s git has nothing inside it, and nothing inside it is a git project, not even one without files (a bare one). | Some projects keep their packages in git. npm itself does. And a clone in the place of a package can have commits that are nowhere else. |
| npm’s own list, `.package-lock.json`, is inside. No package is a link into `node_modules` itself, and none is more than ten minutes newer than that list. | After somebody switched from npm to Bun, npm’s list was still there, and what Bun had added was lost. |
| That list names every package folder, also those that npm put into another package, and nothing else lies beside them. Only names that start with a dot may, because tools put their own things there. | A package folder made by hand was lost for good, and `npm ci` reported success. |
| The same holds for the `node_modules` of the project’s parts (its `workspaces`) and of the libraries inside it (`file:./lib`), and none of those is a link. The project isn’t a part of a bigger one itself. | `npm ci` in the project renews them too. A package made by hand in a part was lost, also behind a link, and so was a change in a library. npm reported success. Typed in a part, `npm ci` emptied the main `node_modules` instead. If the bigger project had no recipe from npm, it refused. |
| Every package in the list has the same checksum in `package-lock.json`, for the same place, and none comes from a local file. Links to the project’s own parts need none. What’s marked as `extraneous` there doesn’t count, because npm hasn’t installed it since version 11. A package without a checksum only counts if another one from npm brought it along. | A package added with `npm install --no-save` was lost. So was one made by hand that the project bundles (`bundleDependencies`), because npm marks it as if another package had brought it. One from a local file that was gone came back only from npm’s cache. |
| In a package that was there before npm’s list, no file and no folder is newer than that list, not even by a moment. npm writes it last, and goes by the same rule itself. If the package was there before the list’s file was made, none of its files is newer than that moment either. npm always writes into the same one, so that’s when the first install was done. Packages with an install script are left out of both. | Somebody ran `npm install` and changed a file 15 seconds later, and Hound took the folder for untouched ([issue 1](https://github.com/bcigdemoglu/bloody-productive/issues/1)). Another `npm install` renews the list’s date, and then the change hid behind that. But `npm rebuild` runs install scripts again, and with npm 12 that’s how they run at all, so Electron’s wrote into its package long after the list. In 9 known projects, with npm 8 to 12, nothing was newer, not even after their build and their tests. Common copies don’t mix that up, because they keep the dates or go from one package to the next: `cp`, `rsync`, `ditto`, `tar`, and what Node and Python bring along. Links and empty files don’t prove that a package was there before, because some copies only keep the dates of those. For the moment when the list was made, the package’s folder has to be older, too, because an install script can unpack files with old dates, and some copies make all folders first. If the project’s own `postinstall` writes into packages, such as `patch-package` does, npm runs that after its list. `npm ci` would bring it back, but it looks like a change by hand, so the folder stays. |
| In each package, `package.json` and the newest other file are at most 10 minutes apart, and nothing was written more than 10 minutes after the first file got there, or after npm’s list. | Changes made by hand would be lost. After a `chmod -R`, everything looks as if it had just got there, and only the date of that list still gave two changed files away. After normal installs, the two were never more than 139 seconds apart, even on a slow line. |
| Neither a package’s folder nor one inside it is more than 10 minutes newer than the package itself, unless every folder in `node_modules` is new. Only the package’s own folder may be, if npm put or moved something there. | An old file that somebody moved into a package only shows in the date of its folder. After another `npm install`, after a `chmod -R`, or once another linked copy (`cp -al`) was gone, Hound didn’t see it any more. And on a Mac, the quick copy with `cp -cR` gives every folder a new date, though nobody changed anything. An `npm install` that failed can look like a change, too, because npm moves some packages away and back. Then the folder stays. We tried 19 known projects, each with at least two versions of npm, and that only happened to Eleventy with npm 10. |

It goes by itself only if this holds too. Otherwise it goes when you name the project:

| Check | Without it |
|---|---|
| Every package that the recipe asks for is still in npm’s cache, that cache belongs to the project’s owner, and the file there isn’t empty. Only optional ones that aren’t installed may be missing, because they’re for other systems. | With no cache and no internet, nothing came back. The same after `npm ci --omit=dev`, because plain `npm ci` wants the rest too. |
| No package was compiled during the install (it has no `build/Release`). | After an update to npm 12, `npm ci` ended without an error, but the compiled package didn’t start. |
| There’s no `yarn.lock` next to `package.json`. | npm writes that file anew with every install, `npm ci` included. A change that nobody had committed was gone, and a list from Yarn 4 was one for Yarn 1 afterwards. npm leaves the lists of pnpm and Bun alone. |
| On a Mac, it isn’t in a folder that iCloud Drive, Dropbox or a service like them keeps the same on several machines. | What goes from there goes everywhere, and nobody can tell who uses it on the others. |

## Where it is, and who uses it

| Check | Without it |
|---|---|
| Everything in the folder belongs to the project’s owner, nobody protected anything in it against changes, and nothing is mounted in it. Hound itself runs as that owner, or as root. | A library that was mounted there from the same disk lost its own files. And somebody who shares a project could move its packages away, but not delete them. Then they were gone and still took up room. |
| It didn’t come with a container’s image. Everything that did is older than the container’s own top folder. | Such a folder can’t move, and deleting it frees nothing. `hound` said that it would go, `hound clean` said that it couldn’t, and an agent could have gone back and forth between the two forever. It still can on an xfs from before about 2016, which doesn’t note when a folder was made. |
| On a Mac, it’s on a disk with Apple’s current format, APFS, not on a network drive or on a stick with FAT or ExFAT. | On ExFAT, a file has one number in a list and another one by name. So Hound didn’t notice that a program had one of the project’s files open. On HFS+, Apple’s older format, nothing gets a new date when somebody moves it. |
| On a Mac, macOS tells Hound the paths of the project and of the packages. | If Hound may not see a folder, macOS doesn’t say either that a program stands in it. Other people’s Macs always have a few of those, and Hound did nothing there, because it couldn’t tell where they were. Now it knows that they aren’t in this project. |
| It isn’t where container tools keep their data, such as Docker’s `overlay2`. | A project in an image looks like any other. Without its packages the image would be broken, and nobody would know. |
| It isn’t in `/var/lib`, unless you name it. | Services keep their own things there. But so do build machines: 30 Buildkite agents [filled one disk](https://github.com/buildkite/elastic-ci-stack-for-aws/issues/1255) with their projects. |
| Nobody wrote a file in the project for a week, by the date that nobody can set back, and nobody read the packages. If you name the project, or the disk is nearly full, an hour is enough. A date in the future counts as right now. In git’s own folder, only `HEAD`, `logs/HEAD` and `index` count, and `index` doesn’t if you name the project. | A tool that was started from its git clone now and then didn’t start any more. And a `git fetch` in the background would keep a project forever. Just typing `git status` can rewrite `index`. In three of four sessions, a model did that first, and then had to wait for an hour. |
| No program that Hound can see works in the project. It looks at each one’s working folder, program file, command line and open files, on Linux also at the folders that a container was given, and follows links. Then it looks at those that have started meanwhile. A shell that’s only open there counts only if it stands in the packages. `tmux` itself never does, only what runs in it. Another Hound doesn’t count either, or two that get the same project would stop each other. On a Mac, Spotlight (`mdworker_shared`) counts while it reads a new file for its index. If a network drive whose server is gone holds all that up, nothing goes. On a busy machine it only takes longer, and Hound waits for it. But if Hound gets no processor at all for ten seconds, it gives up, too. | `cp` stood somewhere else, but had a package’s folder open when Hound moved it away. Five more files landed in the moved folder and were deleted. And a program in a container sees the same folder under another name. |
| The same holds for whatever else uses these packages: everything inside the project, and every folder whose `node_modules` is a link to them. And for each running program, Hound looks which packages Node would find from where it stands. If Hound can’t see all of that, they go only by name. | Copies for agents often share one `node_modules`, through a link or by looking upwards. A server in one of them lost its packages. |
| If git has locked the copy, or another one that uses these packages, it takes a quiet week, even on a nearly full disk. Unless you name it. | Claude Code locks the copies that its agents work in. When an agent dies, the lock [can stay behind](https://github.com/anthropics/claude-code/issues/57765), so it can’t protect a copy forever. |
| You aren’t standing in it, and the program that started Hound isn’t either, unless you name it. | An agent would lose the packages it’s working with, even after `cd /`. |

## How a folder goes

1. Hound checks the whole project once more. What it knows about running programs is at most a second old when it starts with that.
2. It opens the packages, the folder around them, and git’s folder. From then on, everything goes through these three and nothing by path. So Hound finds the way back even if somebody renames the project meanwhile. It also locks the packages, so that a second Hound can tell that the first one is still alive, and leaves them alone.
3. Right before the move, it asks again which programs are running. If one works in the project by now, the packages stay where they are.
4. It moves the packages directly into git’s folder and names them after the number that the disk gave the folder, such as `.git/hound-look-1835021`. So the name proves that it’s the folder that was checked. Making a folder there first would fail on a completely full disk.
5. From now on, nobody finds the way there any more. But whoever was already on it can still arrive: to move something, the system first finds the folder, and puts it in there when it’s that program’s turn. So Hound asks once more which programs are running. If one works in the project, the folder goes back at once, before anything else, because somebody may be waiting for it.
6. Then comes the last look. If something in there is newer than an hour before the check, or if Hound can’t see everything, the folder goes back, too. After each list, Hound also reads the date of the folder itself, because btrfs leaves out what has landed since it was opened. A folder that already was that new in the check doesn’t count, such as after a tool has deleted something of its own. But if that was in the very second of the check, it’s in use, and nothing moves.
7. If all is fine, the folder gets a second name, such as `.git/hound-1835021`, and Hound deletes it, following no link and entering no other disk. It deletes only what it has just looked at: folder by folder, it looks as in step 6, and then deletes exactly what was on that list. Right in `node_modules`, that’s what was there before the last look. Whatever lands later keeps its folder from going, because only an empty one can. As soon as something new turns up, Hound stops, and the rest goes back. The page says that parts are gone, and why. But whatever somebody has taken out of git’s folder before its turn is theirs. If a full disk has no room for a second name, it goes under the first one.
8. If Hound is stopped, the system unlocks what it had, and the next `hound clean` goes on. Typing the same line again is enough, even if its `node_modules` has already moved: Hound also looks into git’s folder of every project it’s asked about, wherever that is. A folder with the second name had its last look, so it goes at once. One with the first name gets its last look now. If that isn’t fine, it stays there until a person decides, because nobody knows any more what happened. Links stay, too, and everything whose number doesn’t fit its name.

Hound does this with up to 20 folders at a time, because asking which programs are running takes longer than checking a small project. It checks the folders of one project together.

Between the question in step 3 and the move, Hound sees nobody new. That’s a few milliseconds, and whoever slips in gets the packages back in step 5. `npm ci` isn’t that quick. On four processors with nothing else to do, it first looked at the packages after 489 ms or more, and Hound took 14 at most. Beside 16 programs that want all of the processors, it was 3 seconds against 0.16. Even a Hound with `nice -n 19` beside 8 of them moved in time, but that was close: 7.8 seconds against 3.8. Only if Hound stands still right there, such as after Ctrl+Z, `npm ci` can say that all is well although files are missing.

Hound’s lists end after the ten biggest folders, except for the one of what it has just deleted. But whatever it couldn’t put back or delete completely always gets its own line, and so does what a stopped one left behind. And if the exit code is 1, the page says why.

On a network drive, a lock on a folder only holds within one machine (tried on NFS 4.2). If Hounds on two machines clean the same project there at once, the second one takes what the first has just moved for something that a stopped one left. It still gets a last look then, but only the first one knows who uses the project on its machine.

A folder that somebody moves into the packages keeps the old dates of its files, but gets a new one itself. That holds on ext4, xfs, btrfs, tmpfs and overlayfs, and on a Mac on APFS. It doesn’t on HFS+, Apple’s older format, so nothing goes there.

On three Macs (macOS 15, 26 and 27), we sent 2,160 programs into the packages, each at a random moment of a cleaning ([measured](https://github.com/bcigdemoglu/bloody-productive/actions/runs/51846993528)). They stood in a package, read, saved, changed or wrote a file, or moved a folder in. 870 of them got there in time, and none lost anything. When `npm ci` started at a random moment, the packages were complete at the end, all 180 times ([measured](https://github.com/bcigdemoglu/bloody-productive/actions/runs/51845643135)).

Hound deletes with two threads ([measured](https://github.com/bcigdemoglu/bloody-productive/actions/runs/51836290514)). On ext4 that takes about 40% less time than with one, on APFS 30% and on xfs 10%. On btrfs it’s sometimes quicker and sometimes slower, and four are always slower there than one.

The last line says how much room there is right then ([measured with real npm packages](https://github.com/bcigdemoglu/bloody-productive/actions/runs/51841245771)). ext4 shows at once what came back, and xfs after 0.3 seconds. A btrfs with room left can show nothing for 30 seconds, and ZFS for 5. A completely full btrfs of 8 or 40 GB, where it matters most, showed 71 to 100% at once. Hound doesn’t wait for the rest. If it’s less than half of what went, the line says what can be the reason.

If the move fails, the folder stays, and Hound says why. That happens when `.git` is on another disk or can’t be written. Only if there’s no room even for a new name, which can happen on btrfs and on Macs, Hound first deletes packages in their place, one at a time, until it works. In a small project, that can be all of them. If it’s stopped right then, `npm ci` brings back what’s missing.

On such a completely full disk, two more things can be lost:
- Everybody can still get into the packages while they go one by one, which can take a second or two. Hound doesn’t notice who starts to use them right then, and they lose their packages.
- If two packages share a file, such as esbuild’s program, deleting one of them gives the file a new date. So after that, Hound only goes by the date of what’s in a file. What somebody overwrites with something older right then, such as with `cp -p`, is gone.

On Linux 5.4, a completely full btrfs sometimes can’t delete either. There, `rm -rf` stops halfway with “No space left on device”, and so can Hound. It says so, and `npm ci` brings back what’s missing.

On a Mac, Codex’s sandbox keeps Hound from writing into `.git`, so nothing goes there. Claude Code’s lets it, but guards a few names such as `.vscode`. A package that has one stays behind in `.git` until `hound clean` runs outside of the sandbox.

## What it can’t see

**Changes**, which would be lost:
- One made within ten minutes after a package got there, in these cases:
  - The package has an install script.
  - It came with a later `npm install` than the first one, and yet another one followed.
  - Another `npm install` followed, and then somebody copied the whole folder. The same without a copy on a disk that doesn’t know when a file was made.
  - It got there after npm’s list in a copy without dates, such as `cp -r`.
- One made in the few milliseconds after npm has written its list, while npm itself is still running.
- One made before a copy with `tar`, if npm wrote that package and its list within the same second. `tar` only keeps whole seconds. In 2 of 351 projects, that hid a change.
- One written right into a file that kept its old date, such as with `cp -p`.
- One made on another machine within the last minute, if both share the folder through a network drive. With NFS, it can take Linux that long to ask the server again.
- One in a folder that was copied later without its dates, such as with `cp -r`. Then every file looks equally new. `cp -cR` on a Mac only does that to folders, so there it’s an old file that somebody had moved in.
- A whole package that somebody replaced by hand, if another `npm install`, a `chmod -R`, a `chown -R` or a copy came later, or less than ten minutes before. Then npm’s list still names the published one.
- An old file that somebody moved right next to a package’s `package.json`, if npm put another package into that one later. In a tiny project, any old file that somebody moved in, if npm has renewed every other folder since.
- Whatever somebody put right into `node_modules` under a name that starts with a dot, or into one of those folders, such as a script of their own in `.bin`. Hound takes that for something that a tool made.
- Where somebody pointed a link by hand, such as the one to a part of the project, and which rights they gave a file. npm sets both back.
- What somebody changed in the last second, if they had moved the worktree by hand and `git worktree prune` runs in the middle of the cleaning. Git then takes the place away where Hound has put the packages.
- Work that somebody moved into the packages right before a power cut, if the disk keeps no journal. On ext4 without one, that happened in 2 of 230 cuts. The other 3,302 lost nothing.
- What somebody saves over a file in the packages between Hound’s list of that folder and the file’s deletion, mostly far less than a millisecond. Only a program that had already found the folder before it moved can do that. A second look at every single file would only make that time shorter.
- What such a program puts into the packages, if Hound is killed before it has noticed. The next one deletes what the first one had begun to delete without another look.

**Use.** If Hound misses one of these, a program stops until `npm ci` has run. Only what it writes into the packages at that very moment is lost:
- Reading, on disks that don’t record it, and a second reading on the same day on most Linux disks. A Mac records only the first reading after a change, so there, “nobody read the packages” proves nothing. It writes the date down by itself, up to 74 seconds after the reading ([measured](https://github.com/bcigdemoglu/bloody-productive/actions/runs/51879003144)), or when somebody asks before that. So it can be a little late, but never too early.
- What isn’t running right now, such as a job that starts every night and changes nothing in the project.
- Somebody who saves a file in the project between its check and its move, usually within a second, if no program stays there. The file itself is safe.
- Programs outside of its own container or sandbox, and on Linux also those of other machines that share a network drive.
- Programs on other machines, if something like Syncthing keeps the project the same there. Only a Mac marks such folders, and only those of some services.
- Programs in an overlay, such as a sandbox that puts a folder for its changes on top of the project. They read the packages below, and that leaves no trace there.
- On a Mac, containers run in a Linux machine of their own, and what they use shows only in the files that this machine has open. That works with Colima. And even when the containers are gone, their machine can keep a project open. Then it stays although nobody uses it.
- Much about other people’s programs, unless it runs as root. It only sees their command lines and, on Linux, whether a container was given the project. If the container was given a folder further up, Hound doesn’t know which project it works in.
- A program that stands somewhere else and doesn’t say where it comes from. Some change their own name, get the path only through `NODE_PATH` or `NODE_OPTIONS`, or load `../lib` or a git submodule. Hound doesn’t read those two variables, because keys are often kept in the same place. npm replaces its own command line, too, so `npm --prefix web install` doesn’t say where it works. In 6 of 120 tries at a random moment, Hound took old packages in the middle of it, and npm ended as if all was well. Typing it again brings them back. With `npm ci`, that didn’t happen in 120 tries.
- A program that comes from the packages of a copy inside the project, but stands somewhere else.
- A link to the packages from somewhere else, if you only ask about one folder and no program stands there. After `npm link`, it then doesn’t even see a running one. If the other project was installed with Yarn, pnpm or Bun, it never does.
- That the project’s own server runs the agent, if the agent names that project.

**Whether `npm ci` brings everything back.** Nobody’s work is lost here, but it can take one more line. We tried each of these with real packages, though not with every version of npm:
- What a package’s own install script wants from the internet. 13 of 18 well-known projects had such a package when we looked, mostly `esbuild`.
- Whether the files in npm’s cache are whole. If one isn’t, npm needs the internet. Without it, npm leaves out an optional package and reports success.
- Whether the recipe still says the same. If `npm ci` refuses because `package.json` was changed since, `npm install` helps. It doesn’t refuse if somebody only took a package out, and then that one doesn’t come back.
- Whether npm’s settings are still the same. npm goes by `.npmrc` as it is now. With `omit[]=optional` added since the install, Rollup didn’t start any more. With `workspace=api`, most packages were missing, and with `dry-run=true` all of them, though `npm ci` reported success. Once that line was out, it brought everything back. What somebody typed only at the install, such as `--os=darwin`, npm has forgotten.
- Whether npm accepts what it has installed itself. If two packages want different versions of a third one, `npm ci` can refuse with `ERESOLVE`, in December 2026 even right after `npm install typescript ts-jest`. `npm ci --force` brings back exactly what was there. With `--legacy-peer-deps`, Jest was missing.
- What install scripts have made, such as Prisma’s client or the program of `bcrypt` 5. Hound only knows what was compiled into `build/Release`. npm 12 runs no script that nobody has approved, but names it and says how. With `ignore-scripts=true`, none run, and npm says nothing. Then `npx prisma generate` helps, or `npm rebuild bcrypt --ignore-scripts=false`.
- Where somebody types it, and with which npm. Packages for a container with Alpine only come back in there. With `NODE_ENV=production`, those for development don’t. npm 12 refuses packages from an address (`EALLOWREMOTE`). Older ones leave out what `npm patch` has changed, and if there’s an `npm-shrinkwrap.json`, they go by that instead.
- Whose command it is, if two packages have one with the same name. Afterwards, `.bin` can lead to the other one.

**What it keeps, although nothing in it is yours.** Whatever writes into a package more than ten minutes after the install looks like you, even if you name the project. Electron does that from version 45 on, because it downloads itself at its first start. So do `npx prisma generate` and `npm rebuild` with npm 12. And what a project patches itself right after the install (`patch-package`) always looks like you. Such folders wait for a person.

**Folders that never open.** If a network drive’s server is gone, or a Mac asks on its screen and nobody is there, other programs wait forever. Hound shows what it has found by then, names the folder, and ends without deleting anything, usually within 20 seconds. But if only git’s folder or npm’s cache is on such a drive, it waits, too, and so it does if it’s started in there or your home folder is there. If a server disappears in the middle of a cleaning, Hound puts back what it has just moved, and ends.

## What nobody has tried yet

**Tricking Hound on purpose.** Everything we tried could also happen by accident. But somebody on the same machine could wait for the right moment and put a link where a folder was. Hound works through folders that it holds open and follows no links, so that shouldn’t get them anywhere, but nobody has tested it. So on a machine that you share with people you don’t trust, don’t run Hound as root.

**Systems that we never had.** Nobody has typed `hound clean` on any of these yet:
- Windows with WSL 2. `hound` alone could look around there. WSL 1 is too old for it.
- A Mac where containers run in Docker Desktop, OrbStack or Podman. Colima is the only one we know.
- Anybody’s own Mac. It asks on its screen before a program may open `Documents`, Apple’s protection of the system is on, and maybe there’s iCloud Drive, Dropbox or OneDrive. GitHub’s Macs have none of that.
- Older systems: macOS before 15, and Linux before 4.18. On 4.11 and 4.15, a look and a cleaning worked, but that’s all we tried.
- Folders that a virtual machine gets from the computer around it, and network drives with a server somewhere else. When the server was the same machine, a look and a cleaning worked on NFS 3, NFS 4.2 and SMB.

If you have one of them, try it in a throwaway folder and [tell us how it went](https://github.com/bcigdemoglu/bloody-productive/issues), also if it went well.

## Break it

If you can make Hound delete something that can’t be made again, tell us. No other report is worth more.
