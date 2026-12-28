. /in.sh
# One after the other: is it seen, two hours after its start, from another folder? Only a look each time.
say() { LATER=7200 hound $P/$2 > /tmp/s2 2>&1; r=$(grep -m1 "$2/node_modules  " /tmp/s2 | sed 's/.*node_modules *//' | cut -c1-110); echo "$1: $r   [$(grep -m1 -o 'DOESNT' /tmp/s2)]"; }
try() { local name=$1 p=$2; bg "$3" w; local pid=$!; sleep ${4:-4}; say "$name" $p; [ -z "${SHOW:-}" ] || tail -2 /tmp/out.w | cut -c1-160; pkill -KILL -s $pid 2>/dev/null; kill -KILL -$pid 2>/dev/null; pkill -KILL -u 1000 2>/dev/null; sleep 0.4; }
say "nothing at all (has to go)" shop
SHOW=1
try "node --watch" shop 'cd ~/projects && PORT=3000 node --watch shop/server.js'
try "tsx watch" shop 'cd ~ && PORT=3001 projects/shop/node_modules/.bin/tsx watch projects/shop/server.ts'
try "vitest watch" shop 'cd ~/projects/shop && script -qfc "npx vitest" /dev/null'
try "tailwind watch" shop 'cd ~/projects/shop && npx tailwindcss -i src/in.css -o /tmp/o.css --watch=always'
try "nodemon after a crash" shop 'cd ~ && nodemon ~/projects/shop/nothing.js'
try "global nodemon, crashed server" crash 'cd ~/projects && nodemon crash/server.js' 5
try "concurrently" shop 'cd /tmp && npm --prefix ~/projects/shop run all' 6
try "jest --watchAll" wp 'cd ~/projects/wp && script -qfc "npm test" /dev/null' 6
try "npx from another folder" shop 'cd /tmp && npx --prefix ~/projects/shop vite ~/projects/shop --port 3009' 5
try "tsx MCP server" mcp 'cd ~/projects/old && sleep 99 | npx tsx ~/projects/mcp/src/index.js' 5
try "MCP server by .bin" mcp 'cd ~ && sleep 99 | ~/projects/mcp/node_modules/.bin/mcp-server-everything' 5
try "tmux, a server" shop 'cd ~ && tmux new -d -s a "cd ~/projects/shop && PORT=3000 node server.js"; tmux new -d -s b; sleep 1; tmux send-keys -t b "cd ~/projects/wp && npm start" Enter; sleep 99' 6
say "tmux again" wp
