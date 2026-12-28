. /in.sh
cat > /names.sh <<'E'
echo "   uid_map: $(tr -s ' ' < /proc/self/uid_map | tr '\n' ';')   /proc/1/comm: $(cat /proc/1/comm)   programs in /proc: $(ls /proc | grep -c '^[0-9]')"
E
FS='"filesystem":{"denyRead":[],"allowWrite":["."],"denyWrite":[]}'; NET='"network":{"allowedDomains":["registry.npmjs.org"],"deniedDomains":[]'
git config --global --add safe.directory '*'
export PATH=/opt/extra/bin:$PATH LD_LIBRARY_PATH=/opt/extra/lib/x86_64-linux-gnu HOME=/root; chown -R 0:0 $P/shop; cd $P/shop
SRT="node /opt/srt/node_modules/@anthropic-ai/sandbox-runtime/dist/cli.js"
one() { echo "root, $1"; echo "$2" > /root/.srt-settings.json; $SRT -c 'bash /names.sh' 2>&1 | cut -c1-260 | head -4; }
echo "root, outside"; bash /names.sh
one "sandbox-runtime, usual" "{$NET},$FS}"
one "sandbox-runtime, allowAllUnixSockets" "{$NET,\"allowAllUnixSockets\":true},$FS}"
one "sandbox-runtime, weaker" "{\"enableWeakerNestedSandbox\":true,$NET},$FS}"
one "sandbox-runtime, weaker, allowAllUnixSockets" "{\"enableWeakerNestedSandbox\":true,$NET,\"allowAllUnixSockets\":true},$FS}"
echo "root, Codex"; env -u LD_LIBRARY_PATH /opt/cdx/node_modules/@openai/codex-linux-x64/vendor/x86_64-unknown-linux-musl/bin/codex sandbox -- bash /names.sh 2>&1 | cut -c1-200 | head -4
B="/opt/extra/bin/bwrap --ro-bind / / --dev /dev --proc /proc --unshare-pid"
echo "root, plain bubblewrap without asking for a user list"; $B bash /names.sh
echo "root, plain bubblewrap --unshare-user"; $B --unshare-user bash /names.sh
echo "root, Claude Code's own helper below bubblewrap as root"; $B --unshare-user --cap-add ALL bash -c 'ARGV0=apply-seccomp /opt/claude-code/bin/claude bash -c "bash /names.sh"' 2>&1 | cut -c1-200 | head -4
$B bash -c 'ARGV0=apply-seccomp /opt/claude-code/bin/claude bash -c "bash /names.sh"' 2>&1 | cut -c1-200 | head -4
