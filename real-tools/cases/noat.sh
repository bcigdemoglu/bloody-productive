. /in.sh
grep " / " /proc/mounts; df -h / | tail -1
me 'cd /tmp && node ~/projects/mcp/node_modules/.bin/mcp-server-everything < /dev/null 2>&1 | head -1; cd ~/projects/shop && npx vitest run 2>&1 | grep "  Tests"; node ~/projects/old/index.js'
hound clean | grep "node_modules\|eleted" | grep "eleted\|shop/\|mcp/\|old/\|wp/"; left shop mcp old wp
me 'node ~/projects/old/index.js 2>&1 | grep Error | head -1'
