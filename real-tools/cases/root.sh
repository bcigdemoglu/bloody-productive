. /in.sh
# A cloud agent's container: everything belongs to root, and everything runs as root, Hound too. The agent stands in ~/projects/old.
chown -R 0:0 /home/me
rbg() { (cd "$1"; setsid env -i HOME=/home/me USER=root PATH=/opt/global/bin:/opt/node22/bin:/usr/bin:/bin TURBO_TELEMETRY_DISABLED=1 NX_DAEMON=true bash -c "$2" < /dev/null > /tmp/out.r 2>&1 &) ; }
rbg $P/shop 'PORT=3000 npm run dev -- --port 3000'
rbg /tmp 'npm --prefix /home/me/projects/mono -w @m/api run dev'
rbg / 'setsid nohup node /home/me/projects/app/server.js &'
rbg $P/nxw 'npx nx run a:hi'
rbg /home/me 'sleep 999 | /home/me/projects/mcp/node_modules/.bin/mcp-server-everything'
rbg $P/wp 'PORT=1 nodemon --exec "npx webpack serve" src/index.js'
up 3000; up 3002; up 3006; sleep 5
export LATER=7200 AS=root; AT=$P/old
AT=$P/old hound clean | grep "node_modules\|eleted" | grep -v " /opt" | cut -c1-170
for p in shop mono app nxw mcp wp lib; do AT=/ hound clean $P/$p > /dev/null; done; left old shop mono app lib nxw mcp wp scr
up 3000 1; up 3002 1; up 3006 1
AT=$P/old hound clean .  | grep "node_modules\|eleted" | cut -c1-170
