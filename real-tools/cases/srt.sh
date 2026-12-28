. /in.sh
# The user's own server runs in a terminal, in the project. The agent works in Claude Code's own sandbox for Linux (@anthropic-ai/sandbox-runtime), standing in the same project.
bg 'cd ~/projects/shop && PORT=3000 node server.js' srv; up 3000 30
echo '{"network":{"allowedDomains":["registry.npmjs.org"],"deniedDomains":[]},"filesystem":{"denyRead":[],"allowWrite":["."],"denyWrite":[]}}' > /home/me/.srt-settings.json; chown 1000:1000 /home/me/.srt-settings.json
SRT='LD_LIBRARY_PATH=/opt/extra/lib/x86_64-linux-gnu PATH=/opt/extra/bin:$PATH node /opt/srt/node_modules/@anthropic-ai/sandbox-runtime/dist/cli.js'
me "cd ~/projects/shop && $SRT -c 'ps -eo pid,args | head; /later 7200 /hound clean ~/projects/shop; echo code \$?' 2>&1 | cut -c1-300"
left shop old
up 3000 5
me 'pkill -f "node server.js"; cd ~/projects/shop; PORT=3000 timeout 5 node server.js 2>&1 | grep Error | head -2'
