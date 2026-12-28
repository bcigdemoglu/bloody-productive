. /in.sh
export LATER=7200
q() { grep "node_modules\|eleted" | grep "eleted\|$1" | sed 's/Hound found.*//'; }
bg 'cd ~/projects/app && PORT=3006 npm start' app; up 3006 30
me 'cd ~/projects/tool && npm link --prefix ~/.g > /dev/null 2>&1; ls -la ~/.g/bin'
bg 'cd /tmp && ~/.g/bin/tool serve' tool; sleep 1
hound clean | q "lib/\|app/\|tool/\|old/"; for p in lib app tool; do hound clean $P/$p | q "$p/"; done; left lib app tool old; up 3006 2; curl -s http://127.0.0.1:3006/; echo
echo "--- worktrees of agents"
me 'cd ~/projects/shop && git worktree add -q .claude/worktrees/one -b one && git worktree add -q ~/wt/two -b two && ln -s ~/projects/shop/node_modules ~/wt/two/node_modules && git worktree add -q /tmp/three -b three && cd /tmp/three && npm ci --offline --no-audit --no-fund 2>&1 | tail -1; git clone -q ~/projects/wp ~/wp2 && ln -s ~/projects/wp/node_modules ~/wp2/node_modules'
bg 'cd ~/projects/shop/.claude/worktrees/one && npx vite --port 3011' v1; up 3011 40
hound clean $P/shop | q shop/; kill -KILL -$! 2>/dev/null; pkill -KILL -f 3011; sleep 0.5
bg 'cd ~/wt/two && npx vite --port 3012' v2; up 3012 40
hound clean $P/shop | q shop/; hound clean | q "shop/"; pkill -KILL -f 3012; sleep 0.5
bg 'cd ~/wp2 && npx webpack serve --port 3013' v3; up 3013 40
hound clean $P/wp | q wp/; hound clean | q "wp/"; pkill -KILL -f 3013; pkill -KILL -f webpack; sleep 0.5
echo "--- nobody works any more: has to go"; hound clean $P/shop | q shop/; hound clean $P/wp | q wp/; left shop wp
