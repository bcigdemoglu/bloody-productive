. /in.sh
export LATER=7200
q() { grep "node_modules\|eleted" | grep "eleted\|$1" | sed 's/Hound found.*//' | cut -c1-170; }
bg 'cd ~/projects/app && PORT=3006 npm start' app; up 3006 30
me 'export npm_config_prefix=~/.g; cd ~/projects/tool && npm link > /dev/null 2>&1; ls -la ~/.g/bin | tail -1; cd ~/projects/old && npm link tool > /dev/null 2>&1; ls -la node_modules/.bin/tool node_modules/tool; git status --short'
bg 'cd /tmp && ~/.g/bin/tool serve' tool; sleep 1; pgrep -af "tool serve" | tail -1
for p in lib tool; do hound clean $P/$p | q "$p/"; done; left lib app tool; hound clean | q "lib/\|app/\|tool/\|mcp/"; left lib app tool mcp; up 3006 2; curl -s http://127.0.0.1:3006/; echo
pkill -KILL -f "tool serve"; sleep 0.3; echo "--- tool ended, npm link in old stays"; hound clean $P/tool | q "tool/"; left tool
