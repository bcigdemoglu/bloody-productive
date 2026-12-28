. /in.sh
export LATER=7200
q() { grep "node_modules\|eleted" | grep "eleted\|$1" | sed 's/Hound found.*//' | cut -c1-170; }
me 'cd ~/projects/shop && git worktree add -q .claude/worktrees/one -b one && git worktree add -q ~/wt/two -b two && ln -s ~/projects/shop/node_modules ~/wt/two/node_modules && git worktree add -q /tmp/three -b three && cd /tmp/three && npm ci --offline --no-audit --no-fund 2>&1 | tail -1; git clone -q ~/projects/wp ~/wp2 && ln -s ~/projects/wp/node_modules ~/wp2/node_modules; git clone -q ~/projects/wp /tmp/wp3 && ln -s ~/projects/wp/node_modules /tmp/wp3/node_modules'
echo "--- an agent in .claude/worktrees/one, which finds shop's packages further up"
bg 'cd ~/projects/shop/.claude/worktrees/one && PORT=3011 node server.js' v1; up 3011 40; hound clean $P/shop | q shop/; pkill -KILL -f "node server.js"; sleep 0.4
echo "--- an agent in ~/wt/two, with a link to shop's packages"
bg 'cd ~/wt/two && npx vite --port 3012 --host 127.0.0.1' v2; up 3012 40; hound clean $P/shop | q shop/; hound clean $P | q "shop/\|old/"; pkill -KILL -u 1000; sleep 0.4
echo "--- a second clone, not known to git, with a link to wp's packages, a server in it"
bg 'cd ~/wp2 && npx webpack serve --port 3013' v3; up 3013 40; hound clean $P/wp | q wp/; pkill -KILL -u 1000; sleep 0.4
echo "--- the same clone, nothing runs, but the agent ran its tests there just now (cd ~/wp2 && npx jest)"
me 'cd ~/wp2 && npx jest 2>&1 | grep "^Tests"'; LATER= ; hound clean $P/wp | q wp/; left wp
me 'cd /tmp/wp3 && npx jest 2>&1 | grep "^Tests\|error" | head -2'
