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
cat > /tmp/late.sh <<'END'
# How long after the first link the file gets its last change: as the test did it, and as it does now.
for way in before now; do for i in 1 2 3 4 5 6 7 8; do
  d=$(mktemp -d); cd "$d" || exit; mkdir -p ms .bin; echo 3 > ms/index.js; echo {} > list; sleep 0.02
  ln -s ../ms/index.js .bin/ms; [ $way = before ] || touch -h -r .bin/ms ms/index.js
  ln -s ../part part; sleep 0.02; cp list list2; sleep 0.02; [ $way = now ] || touch -h -r .bin/ms ms/index.js
  echo "$(stat -f %Fc ms/index.js) $(stat -f %FB .bin/ms)" | awk '{printf "%d ", ($1 - $2) * 1000}'
done; echo "ms, $way"; done
END
echo "--- $(sysctl -n hw.ncpu) cores, nothing else running"; bash /tmp/late.sh
pids=; for i in 1 2 3 4 5 6 7 8; do while :; do :; done & pids="$pids $!"; done
echo "--- with eight busy programs"; bash /tmp/late.sh; kill $pids; wait 2>/dev/null
run plain blood run .github/steps.blood -- check hound
run sandbox sandbox-exec -p '(version 1)(allow default)(deny network*)' blood run .github/steps.blood -- check hound
h=$(mktemp -d); npm install --ignore-scripts --no-audit --no-fund --silent --prefix "$h" @openai/codex@0.180.0
export CODEX_HOME=$HOME/.codex-try; mkdir -p "$CODEX_HOME"; codex=$h/node_modules/.bin/codex; "$codex" --version
"$codex" sandbox -P :workspace -C "$PWD" -- bash -c 'for d in . ~ ~/.cache /tmp "$TMPDIR"; do touch "$d/x" 2>/dev/null && { echo "may write $d"; rm -f "$d/x"; } || echo "may not write $d"; done; ps -o comm= -p $$; lsof -p $$ | head -2'
run codex "$codex" sandbox -P :workspace -C "$PWD" -- blood run .github/steps.blood -- check hound
[ -z "$bad" ] || { echo "RED:$bad"; exit 1; }
