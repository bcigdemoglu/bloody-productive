#!/bin/bash
# mac-ps.sh: step 2 on a Mac of GitHub's: plainly, in a sandbox without a network, and in Codex's own sandbox.
set -u
bad=
sh .github/install-blood.sh
run() { # NAME COMMAND...
  name=$1; shift
  s=$(date +%s); "$@" >/tmp/out 2>&1; code=$?
  echo "### $name: exit $code after $(($(date +%s) - s)) s: $(grep 'listed=' /tmp/out)"; grep "^Left out" /tmp/out
  [ $code = 0 ] || { bad="$bad $name"; grep -v '^skipped\|^ok \|^$' /tmp/out | cut -c1-500 | head -60; }
}
run plain blood run .github/steps.blood -- check hound
run sandbox sandbox-exec -p '(version 1)(allow default)(deny network*)' blood run .github/steps.blood -- check hound
h=$(mktemp -d); npm install --ignore-scripts --no-audit --no-fund --silent --prefix "$h" @openai/codex@0.180.0
export CODEX_HOME=$HOME/.codex-try; mkdir -p "$CODEX_HOME"; codex=$h/node_modules/.bin/codex; "$codex" --version
"$codex" sandbox -P :workspace -C "$PWD" -- bash -c 'for d in . ~ ~/.cache /tmp "$TMPDIR"; do touch "$d/x" 2>/dev/null && { echo "may write $d"; rm -f "$d/x"; } || echo "may not write $d"; done; ps -o comm= -p $$; lsof -p $$ | head -2'
cat > /tmp/old-disk.sh <<'END'
cd "$(mktemp -d)" && mkdir old
for i in 1 2; do
  hdiutil create -ov -size 5m -fs HFS+ old.dmg; echo "create: $?"
  hdiutil attach -nobrowse -mountpoint old old.dmg; echo "attach: $?"
done
hdiutil detach -force old; echo "detach: $?"
END
echo "--- an old disk, plainly"; bash /tmp/old-disk.sh 2>&1
echo "--- an old disk, in a sandbox without a network"; sandbox-exec -p '(version 1)(allow default)(deny network*)' bash /tmp/old-disk.sh 2>&1
echo "--- an old disk, in Codex's sandbox"; "$codex" sandbox -P :workspace -C "$PWD" -- bash /tmp/old-disk.sh 2>&1
run codex "$codex" sandbox -P :workspace -C "$PWD" -- blood run .github/steps.blood -- check hound
[ -z "$bad" ] || { echo "RED:$bad"; exit 1; }
