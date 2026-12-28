. /in.sh
# How often is a server gone that crashes all the time? One box, one try per project copy isn't needed: ask only (no clean) many times whether Hound would take it
F=$(df -k / | awk 'NR==2{print $2,$3}'); set -- $F; fallocate -l $(( ($1*97/100-$2) ))K /var/big
me "cd ~ && pm2 start ~/projects/crash/server.js --name crash $X 2>&1 | tail -3 | head -1"
sleep ${WAIT:-15}; me 'pm2 ls 2>&1 | grep crash'
g=0; s=0; for i in $(seq 40); do setpriv --reuid 1000 --regid 1000 --clear-groups $E /hound $P/crash > /tmp/s 2>&1; if grep -q 'crash/node_modules    "npm ci"' /tmp/s; then g=$((g+1)); else s=$((s+1)); fi; sleep 0.$((RANDOM%9)); done; echo "would go: $g, would stay: $s"; grep node_modules /tmp/s
me 'pm2 ls 2>&1 | grep crash'
