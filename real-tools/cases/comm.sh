. /in.sh
SRT='LD_LIBRARY_PATH=/opt/extra/lib/x86_64-linux-gnu PATH=/opt/extra/bin:$PATH node /opt/srt/node_modules/@anthropic-ai/sandbox-runtime/dist/cli.js'
cat > /names.sh <<'E'
echo "/proc/1/comm: $(cat /proc/1/comm)   exe: $(readlink /proc/1/exe || echo unreadable)"
for p in $(ls /proc | grep '^[0-9]*$' | sort -n); do echo "   $p $(cat /proc/$p/comm 2>/dev/null) <- $(sed 's/.*) . \([0-9]*\) .*/\1/' /proc/$p/stat 2>/dev/null)"; done
echo "   pid namespace $(readlink /proc/self/ns/pid)"
E
FS='"filesystem":{"denyRead":[],"allowWrite":["."],"denyWrite":[]}'
one() { echo "=== $1"; echo "$2" > /home/me/.srt-settings.json; chown 1000:1000 /home/me/.srt-settings.json; me "cd ~/projects/shop && $SRT ${3:-} -c 'bash /names.sh' 2>&1 | cut -c1-200 | head -30"; }
echo "outside: $(readlink /proc/self/ns/pid)"
one "usual, some domains allowed" "{\"network\":{\"allowedDomains\":[\"registry.npmjs.org\"],\"deniedDomains\":[]},$FS}"
one "usual, no domain allowed" "{\"network\":{\"allowedDomains\":[],\"deniedDomains\":[]},$FS}"
one "usual, all unix sockets allowed (no seccomp)" "{\"network\":{\"allowedDomains\":[\"registry.npmjs.org\"],\"deniedDomains\":[],\"allowAllUnixSockets\":true},$FS}"
one "weaker, some domains allowed" "{\"enableWeakerNestedSandbox\":true,\"network\":{\"allowedDomains\":[\"registry.npmjs.org\"],\"deniedDomains\":[]},$FS}"
one "weaker, all unix sockets allowed" "{\"enableWeakerNestedSandbox\":true,\"network\":{\"allowedDomains\":[\"registry.npmjs.org\"],\"deniedDomains\":[],\"allowAllUnixSockets\":true},$FS}"
echo "=== plain bwrap, --unshare-pid, with and without --as-pid-1"
B='/opt/extra/bin/bwrap --ro-bind / / --dev /dev --proc /proc --unshare-pid'
me "$B bash /names.sh; $B --as-pid-1 bash /names.sh"
