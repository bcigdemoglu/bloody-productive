# Finds (real tools, commit 2fcfbf4)
Mon Dec 28 21:29:32 UTC 2026

## 1. Nearly full disk (or by name): used seconds ago, gone (cases/full.sh, base2.img)  21:44
Ordinary ext4, `relatime`, disk 98% full, whole machine `hound clean`, as an ordinary user. The packages had been read once 3 h ago (first use of the day). Then, seconds before Hound:
- `npx jest` in ~/projects/wp ran green (jest 29.7.0) -> GONE
- an agent's hook `node ~/projects/hooks/check.js` from another folder -> GONE, next hook call ERR_MODULE_NOT_FOUND
- nginx 1.24 RUNNING with `root /home/me/projects/site`, page refers to node_modules/bootstrap/dist/css/... -> GONE, styles 404 (200 before). nginx stands in / and names only nginx.conf. Not on the page as a kind of program.
- server that needs its database, crash-looping under pm2 7.1.4 (--exp-backoff-restart-delay) -> GONE (see separate count)
Page says so only in two short lines under "Use" (second reading on the same day; what isn't running right now). Line in the output: "no change there for at least an hour".
Counterpart: same without a first use earlier that day -> to do.

## 2. Editor open on the project: VS Code's own TypeScript server (cases/ed.sh ts, tsls)  21:39
tsserver.js 5.9.3 started as VS Code does (own TypeScript, stands in home folder, no path on its command line), project open for 2 h: `hound clean ~/projects/shop` -> GONE, "no program running in these projects". To check with a real VS Code.

### crash loop, counted (cases/crash.sh)  21:47
express + pg server without its database under pm2 7.1.4, packages first read 3 h ago, disk 97% full, 40 looks each at random moments with `hound ~/projects/crash`:
--exp-backoff-restart-delay=100: would go 39 of 40; --restart-delay=5000: 40 of 40; --restart-delay=1000: 37 of 40.

### Real VS Code (code-server 4.106.3, opened in real Chromium 1243) 21:52
Folder of the project itself opened, 2 h later: STAYS. Not because of TypeScript's server (that stands in the home folder and names nothing), but because VS Code's JSON server has the opened folder as its working folder.

## 3. An agent in a sandbox with its own process list (real bubblewrap 0.9.0) (cases/sand.sh)  21:54
The user's `node server.js` runs in ~/projects/shop in a terminal. Agent in `bwrap --ro-bind / / --dev /dev --proc /proc --unshare-pid --unshare-net --bind ~/projects ~/projects`, types `hound clean ~/projects/shop` 2 h after the start -> GONE, "no program running in these projects". Same without --unshare-pid -> stays (counterpart). Page has it as half a line ("Programs outside of its own container or sandbox"). To do: with Claude Code's own sandbox (srt).

### Real VS Code 1.106.3 with the folder ABOVE opened (~/projects, several projects in it) 21:55 (WS=/home/me/projects VSC=1 rbox.sh base2.img vsc)
File shop/src/main.tsx open, two TypeScript servers have shop loaded, all of VS Code stands in the home folder. 2 h after the last change `hound clean ~/projects/shop` -> GONE, "no program running in these projects". Counterpart: the project's own folder opened -> stays.

### With Claude Code's own sandbox (@anthropic-ai/sandbox-runtime 0.0.84 + bubblewrap 0.9.0) 21:56 (cases/srt.sh, cases/srt2.sh)
a) Server of the person outside, agent's `hound clean ~/projects/shop` in the sandbox, 2 h later -> GONE. In there, `ps` shows only the sandbox's own four processes.
b) Agent's OWN `npm run dev` (Vite 7.3.8) in one sandboxed command, `hound clean .` in the next one -> GONE while Vite runs, because each command gets a process list of its own.
Counterpart: the same line outside of the sandbox -> stays, "esbuild (process 110) is running in there".
Also there: "2.6 GB usable on /home/me/.npm/_logs at the start." - an odd name for the disk (one of the sandbox's mounts). Small.
Told main at 21:57.

## Held: what `npm ci` brings back (cases/back.sh) 21:58
13 real projects cleaned by `hound clean`, then `npm ci --offline` (npm 10.9.9, node 22.24.0): every file, right, link and content the same as before (0 different lines in 13 of 13), among them npm workspaces, `file:../lib`, install scripts (esbuild, sharp, @swc/core, bcrypt 6, core-js, prisma 6), a postinstall of the project's own, optional packages for one system. Programs ran as before.

## Docker, for real (Docker 29.10.2, Compose 5.8.1, overlay2) 22:06
- `.:/app`, server in the container: stays, whole machine and by name, as an ordinary user and as root (cases/dk1.sh). After `docker compose stop` it goes by name; after `start` the container restarts forever with "Cannot find package 'express'" (page says stopped ones aren't seen).
- `..:/work` with working_dir /work/shop, ordinary user, 2 h later (cases/dk2.sh): `hound clean ~/projects/shop` -> GONE while the container serves. The page names it ("a folder further up"). As root: to check separately.
- In a Docker container: uid_map is `0 0 4294967295`, /proc/1 is node.

### Crash loop in real Docker Compose (restart: unless-stopped, database not there) 22:07 (cases/dk3.sh)
Packages first read 3 h ago today, disk 97% full: 24 of 25 looks at random moments would take them; `hound clean` on the whole machine took them. Between two starts no container exists, so nothing shows that it was given the project.
## Links and worktrees, for real 22:05: held
`file:../lib` with a running server, `npm link` with a running tool, .claude/worktrees/one (finds packages further up), ~/wt/two (link), second clone with a link and a server.

## noatime, disk half empty (OPTS=noatime rbox.sh base2.img noat) 22:12
`hound clean`: packages of ~/projects/mcp and ~/projects/old, used seconds before (MCP server started and ended, script) -> GONE. vitest writes into node_modules/.vite, so shop stayed.
## Same day (base.sh with DAYS=0.21 READ_H=3, cases/sameday.sh) 22:12
Installed 5 h ago, first read 3 h ago, used now, disk 98% full -> wp, hooks, crash GONE.
## User lists (cases/comm*.sh) 22:01-22:11: told main.

## Docker with the folder above mounted, more exactly (cases/dk4.sh) 22:14
Container's server runs as root, Hound as an ordinary user, disk 97% full: `hound clean` on the whole machine takes shop's packages too, not only by name. Hound as root -> stays. Container with `user: 1000:1000`, the same number as the person outside -> stays, Hound as an ordinary user sees it.
The official dev container template with a database (devcontainers/templates, javascript-node-postgres, docker-compose.yml, looked at 22:14) mounts `../..:/workspaces`, that's the folder above the project.
## Codex sandbox 0.180.0 (cases/cdx.sh) 22:16: held, page is right
workspace-write and read-only: "Hound isn't allowed to write into /home/me/projects/shop/.git", nothing deleted.
## As root, everything root's (cases/root.sh) 22:13: held.

## To build the boxes again (big files were deleted 22:17)
In realtools/: `npm install` in each src/* with npm_config_cache=realtools/cache (the lock files are there), global tools with `npm install -g --prefix global pm2 eslint_d @fsouza/prettierd typescript-language-server vscode-langservers-extracted nodemon` plus TypeScript 5.9 as global/lib/ts5/typescript, `srt` with `npm ci`, bubblewrap/nginx/socat/ripgrep/libwrap0 by `apt-get download` + `dpkg -x` into extra/. Then `READ="wp site crash tool hooks" ./base.sh $PWD/base2.img old shop mono wp mcp nxw site crash lib app tool hooks scr`, and `./rbox.sh base2.img CASE` (cases/CASE.sh). `later SECONDS /hound …` sets only Hound's clock ahead.
