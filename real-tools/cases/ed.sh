. /in.sh
# Each of these is one way in which an editor or an agent has something of a project loaded
printf '{"seq":1,"type":"request","command":"open","arguments":{"file":"/home/me/projects/shop/src/main.tsx","projectRootPath":"/home/me/projects/shop"}}\n{"seq":2,"type":"request","command":"semanticDiagnosticsSync","arguments":{"file":"/home/me/projects/shop/src/main.tsx"}}\n' > /tmp/open; chmod 644 /tmp/open
echo 'import { useState } from "react"; let unused = 1; export const x = 1' > /tmp/new.js
cat > /home/me/ed.sh <<'E'
case $1 in
ts) cd ~; (cat /tmp/open; sleep 9999) | exec node --max-old-space-size=3072 /opt/global/lib/ts5/typescript/lib/tsserver.js --useInferredProjectPerProjectRoot --enableTelemetry --locale en --noGetErrOnBackgroundUpdate --canUseWatchEvents --validateDefaultNpmLocation;;
tsls) cd ~/projects; LSP="$(echo ~/projects ~/projects/shop/src/main.tsx) typescript-language-server --stdio" node /lsp.js;;
tsls-in) cd ~/projects/shop; LSP="$(echo ~/projects/shop ~/projects/shop/src/main.tsx) typescript-language-server --stdio" node /lsp.js;;
eslint) cd ~/projects; LSP="$(echo ~/projects ~/projects/shop/server.js) vscode-eslint-language-server --stdio" node /lsp.js;;
eslint-in) cd ~; SERVER_CWD=/home/me/projects/shop LSP="$(echo ~/projects/shop ~/projects/shop/server.js) vscode-eslint-language-server --stdio" node /lsp.js;;
eslint_d) cd ~/projects/old; eslint_d index.js; cd ~/projects/shop; eslint_d server.js; eslint_d status; sleep 9999;;
prettierd) cd ~/projects/old; echo 'a  =1' | prettierd index.js; cd ~/projects/shop; echo 'a  = 1' | prettierd server.js; prettierd status; cd ~; sleep 9999;;
esac
E
bg "bash /home/me/ed.sh $X" ed
sleep 7; head -c 900 /tmp/out.ed; echo
[ $X = ts ] && sed -i 's/.*//' /dev/null
# whoever only started it isn't there any more
procs
export LATER=7200
[ -n "${WHOLE:-}" ] && hound clean $P
hound clean $P/shop | grep "node_modules\|deleted\|Deleted"
hound clean $P/wp | grep "node_modules\|deleted\|Deleted"
left shop wp
