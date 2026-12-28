. /in.sh
cat > /names.sh <<'E'
echo "   1 is '$(cat /proc/1/comm)', all: $(cat /proc/[0-9]*/comm 2>/dev/null | sort | uniq -c | tr -s ' \n' ' ') uid_map: $(tr -s ' ' < /proc/self/uid_map | tr '\n' ';')  root: $(grep -m1 ' / / ' /proc/self/mountinfo | cut -d' ' -f3-5,8-10)"
E
SRT='LD_LIBRARY_PATH=/opt/extra/lib/x86_64-linux-gnu PATH=/opt/extra/bin:$PATH node /opt/srt/node_modules/@anthropic-ai/sandbox-runtime/dist/cli.js'
FS='"filesystem":{"denyRead":[],"allowWrite":["."],"denyWrite":[]}'
one() { echo "=== $1"; if [ -n "$2" ]; then echo "$2" > /home/me/.srt-settings.json; else rm -f /home/me/.srt-settings.json; fi; me "cd ~/projects/shop && $SRT -c 'bash /names.sh' 2>&1 | cut -c1-260 | head -5"; }
echo "outside:"; me 'bash /names.sh' | sed 's/all:.*uid_map/uid_map/'
one "srt without any settings file" ""
one "srt usual" "{\"network\":{\"allowedDomains\":[\"registry.npmjs.org\"],\"deniedDomains\":[]},$FS}"
one "srt usual, all unix sockets" "{\"network\":{\"allowedDomains\":[\"registry.npmjs.org\"],\"deniedDomains\":[],\"allowAllUnixSockets\":true},$FS}"
one "srt weaker" "{\"enableWeakerNestedSandbox\":true,\"network\":{\"allowedDomains\":[\"registry.npmjs.org\"],\"deniedDomains\":[]},$FS}"
one "srt weaker, all unix sockets" "{\"enableWeakerNestedSandbox\":true,\"network\":{\"allowedDomains\":[\"registry.npmjs.org\"],\"deniedDomains\":[],\"allowAllUnixSockets\":true},$FS}"
echo "=== the library itself, without a network rule"
cat > /home/me/lib.mjs <<'E'
import { wrapCommandWithSandboxLinux } from '/opt/srt/node_modules/@anthropic-ai/sandbox-runtime/dist/sandbox/linux-sandbox-utils.js'
import { spawnSync } from 'child_process'
for (const allowAllUnixSockets of [false, true]) { const c = await wrapCommandWithSandboxLinux({ command: 'bash /names.sh', needsNetworkRestriction: false, writeConfig: { allowOnly: ['/home/me/projects/shop'], denyWithinAllow: [] }, allowAllUnixSockets }); const line = typeof c === 'string' ? c : c.command ?? c.wrappedCommand ?? JSON.stringify(c); const r = spawnSync('bash', ['-c', line], { encoding: 'utf8', cwd: '/home/me/projects/shop' }); console.log('all unix sockets:', allowAllUnixSockets, (r.stdout + r.stderr).slice(0, 400)) }
E
me 'cd ~/projects/shop && LD_LIBRARY_PATH=/opt/extra/lib/x86_64-linux-gnu PATH=/opt/extra/bin:$PATH node ~/lib.mjs 2>&1 | head -12'
C=/opt/claude-code/bin/claude; mkdir -p /home/me/.local/share/claude/versions; ln -s $C /home/me/.local/share/claude/versions/2.1.215
B='/opt/extra/bin/bwrap --new-session --die-with-parent --unshare-net --ro-bind / / --bind /home/me/projects/shop /home/me/projects/shop --dev /dev --unshare-pid --unshare-user --proc /proc -- bash -c'
echo "=== Claude Code's own program as the helper, called claude, then 2.1.215 as its installer calls it"; me "cd ~/projects/shop && $B 'ARGV0=apply-seccomp $C bash -c \"bash /names.sh\"' 2>&1 | cut -c1-260 | head -5; $B 'ARGV0=apply-seccomp /home/me/.local/share/claude/versions/2.1.215 bash -c \"bash /names.sh\"' 2>&1 | cut -c1-260 | head -5"
X=/opt/cdx/node_modules/@openai/codex-linux-x64/vendor/x86_64-unknown-linux-musl/bin/codex
echo "=== codex sandbox"; me "cd ~/projects/shop && $X sandbox -- bash /names.sh 2>&1 | cut -c1-260 | head; $X sandbox -c 'sandbox_mode=\"workspace-write\"' -- bash /names.sh 2>&1 | cut -c1-260 | head -4; $X sandbox -c 'sandbox_mode=\"danger-full-access\"' -- bash /names.sh 2>&1 | cut -c1-200 | head -3"
