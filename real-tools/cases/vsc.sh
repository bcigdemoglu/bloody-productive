. /in.sh
F=${X:-shop/src/main.tsx}; PR=${F%%/*}
mkdir -p /home/me/.local/share/code-server/User; echo '{"security.workspace.trust.enabled":false,"telemetry.telemetryLevel":"off","workbench.startupEditor":"none","extensions.autoCheckUpdates":false}' > /home/me/.local/share/code-server/User/settings.json; chown -R 1000:1000 /home/me/.local
bg 'cd ~ && /opt/cs/bin/code-server --auth none --bind-addr 127.0.0.1:8088 --disable-telemetry --disable-update-check' cs
up 8088
setsid env -i HOME=/root PATH=$PATH PLAYWRIGHT_BROWSERS_PATH=/opt/pw-browsers FOLDER=${WS:-$P/$PR} FILE=$(basename $F) node /vsc.js > /tmp/vsc.log 2>&1 &
for i in $(seq 200); do [ -f /tmp/open.done ] && break; sleep 0.3; done; cat /tmp/open.done /tmp/vsc.log; echo
ps -eo pid,ppid,user,args --no-headers | grep " me \|^ *[0-9]* *[0-9]* me" | grep -v chrom | while read -r a b u c; do echo "   $a<$b [$(readlink /proc/$a/cwd)] ${c:0:230}"; done
export LATER=${LATER:-7200}
hound clean $P/$PR
left $PR old
hound clean | grep "node_modules\|eleted"
left $PR old
touch /tmp/again; for i in $(seq 60); do [ -f /tmp/again.done ] && break; sleep 0.3; done
cp /tmp/shot*.png /out/ 2>/dev/null
