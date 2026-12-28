. /in.sh
cat > /names.sh <<'E'
echo "/proc/1/comm: $(cat /proc/1/comm)   exe: $(readlink /proc/1/exe || echo unreadable)"
for p in $(ls /proc | grep '^[0-9]*$' | sort -n); do echo "   $p $(cat /proc/$p/comm 2>/dev/null) <- $(sed 's/.*) . \([0-9]*\) .*/\1/' /proc/$p/stat 2>/dev/null)"; done
echo "   pid namespace $(readlink /proc/self/ns/pid)"
E
X=/opt/cdx/node_modules/@openai/codex-linux-x64/vendor/x86_64-unknown-linux-musl/bin/codex
echo "outside: $(readlink /proc/self/ns/pid)"
me "$X --version; $X sandbox --help 2>&1 | head -30"
for w in "sandbox --" "sandbox linux --" "sandbox linux --full-auto --" "debug landlock --full-auto --"; do echo "=== codex $w"; me "cd ~/projects/shop && timeout 20 $X $w bash /names.sh 2>&1 | cut -c1-160 | head -16"; done
C=/opt/claude-code/bin/claude; ls /opt/claude-code/bin
B='/opt/extra/bin/bwrap --new-session --die-with-parent --unshare-net --ro-bind / / --bind /home/me/projects/shop /home/me/projects/shop --dev /dev --unshare-pid --unshare-user --proc /proc -- bash -c'
echo "=== Claude Code's own program as the helper"; me "cd ~/projects/shop && $B 'ARGV0=apply-seccomp $C bash -c \"bash /names.sh\"' 2>&1 | cut -c1-200 | head -14"
echo "=== the same, exec -a"; me "cd ~/projects/shop && $B 'exec -a apply-seccomp $C bash -c \"bash /names.sh\"' 2>&1 | cut -c1-200 | head -14"
