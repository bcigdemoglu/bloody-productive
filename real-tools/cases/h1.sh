. /in.sh
ALL="old shop mono wp mcp nextapp nxw"
me 'cd ~/projects/mono && npx turbo daemon start 2>&1 | tail -2; npx turbo daemon status 2>&1 | tail -5'
me 'cd ~/projects/nxw && NX_DAEMON=true npx nx run a:hi 2>&1 | grep Success'
# VS Code with its own TypeScript: the server gets no folder on its command line, and stands where VS Code stands (the home folder, if it was started from the desktop)
bg '(echo "{\"seq\":1,\"type\":\"request\",\"command\":\"open\",\"arguments\":{\"file\":\"/home/me/projects/shop/src/main.tsx\",\"projectRootPath\":\"/home/me/projects/shop\"}}"; echo "{\"seq\":2,\"type\":\"request\",\"command\":\"semanticDiagnosticsSync\",\"arguments\":{\"file\":\"/home/me/projects/shop/src/main.tsx\"}}"; sleep 10000) | node --max-old-space-size=3072 /opt/global/lib/node_modules/typescript/lib/tsserver.js --useInferredProjectPerProjectRoot --enableTelemetry --cancellationPipeName /tmp/vscode-typescript1000/x/tscancellation-1.tmp* --locale en --noGetErrOnBackgroundUpdate --canUseWatchEvents --validateDefaultNpmLocation' ts
sleep 6; tail -c 600 /tmp/out.ts; echo
procs
echo "watches of tsserver: $(for p in $(pgrep -f tsserver.js); do cat /proc/$p/fdinfo/* 2>/dev/null | grep -c ^inotify; done | tr '\n' ' ')"
export LATER=7200
hound clean
left $ALL
hound clean $P/shop
hound clean $P/mono | tail -5
hound clean $P/nxw | tail -5
left $ALL
