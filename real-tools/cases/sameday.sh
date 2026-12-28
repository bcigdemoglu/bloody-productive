. /in.sh
F=$(df -k / | awk 'NR==2{print $2,$3}'); set -- $F; fallocate -l $(( ($1*97/100-$2) ))K /var/big; df -h / | tail -1
echo "installed: $(date -d @$(stat -c %Z $P/wp/node_modules/.package-lock.json) +%T), first read since: $(date -d @$(stat -c %X $P/wp/node_modules/jest/package.json) +%T), now $(date +%T)"
me 'cd ~ && pm2 start ~/projects/crash/server.js --name crash --restart-delay=5000 2>&1 | grep -c online'; sleep 4
me 'cd ~/projects/wp && npx jest 2>&1 | grep "^Tests"; node ~/projects/hooks/check.js'
hound clean | grep "node_modules\|eleted"; left old wp hooks crash
