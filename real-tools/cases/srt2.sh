. /in.sh
# One agent, two of its own commands, each in Claude Code's sandbox: first it starts the dev server in the background, two hours later it cleans by name.
echo '{"network":{"allowedDomains":["registry.npmjs.org"],"deniedDomains":[],"allowLocalBinding":true},"filesystem":{"denyRead":[],"allowWrite":["."],"denyWrite":[]}}' > /home/me/.srt-settings.json; chown 1000:1000 /home/me/.srt-settings.json
SRT='LD_LIBRARY_PATH=/opt/extra/lib/x86_64-linux-gnu PATH=/opt/extra/bin:$PATH node /opt/srt/node_modules/@anthropic-ai/sandbox-runtime/dist/cli.js'
bg "cd ~/projects/shop && $SRT -c 'npm run dev'" srv; sleep 8; tail -4 /tmp/out.srv
ps -eo pid,user,args --no-headers | grep "vite\|npm run" | grep -v grep | cut -c1-150
me "cd ~/projects/shop && $SRT -c '/later 7200 /hound clean .; echo code \$?' 2>&1 | cut -c1-300"
left shop old
echo "the same outside of the sandbox:"; me 'cd ~/projects/shop && npm ci --offline --no-audit --no-fund 2>&1 | tail -2'; sleep 1; LATER=7200 AT=$P/shop hound clean .; left shop
