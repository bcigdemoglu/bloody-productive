. /in.sh
ALL="old shop mono wp mcp nextapp nxw"
bg 'cd ~/projects/shop && PORT=3000 npm run dev -- --port 3000' vite
bg 'cd ~ && PORT=3002 npm --prefix ~/projects/mono run dev' turbo
bg 'cd ~/projects && npm --prefix wp start' wp
bg 'sleep 1000 | node ~/projects/mcp/src/index.js' mcp
bg 'cd /tmp && npm --prefix ~/projects/nextapp run dev -- --port 3003' next
me 'cd ~/projects/nxw && NX_DAEMON=true npx nx run a:hi 2>&1 | tail -4; npx nx daemon 2>&1 | head -3'
up 3000; up 3002; up 3010; up 3003
sleep 2
procs
AT=/home/me hound clean
left $ALL
hound clean /home/me/projects
for p in shop mono wp mcp nextapp nxw; do hound clean $P/$p | grep -v "usable\|^$"; done
left $ALL
up 3000 1; up 3002 1; up 3010 1; up 3003 1
head -5 /tmp/out.turbo /tmp/out.next
