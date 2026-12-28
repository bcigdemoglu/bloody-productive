. /case-docker.sh > /dev/null 2>&1
# The most ordinary crash loop: Compose with `restart: unless-stopped`, and the database isn't there. Packages first read three hours ago today, disk 97% full.
$D docker compose -f $P/shop/docker-compose.yml down > /dev/null 2>&1
cd $P/crash; echo "services: {web: {image: 'node:22', working_dir: /app, volumes: ['.:/app'], command: node server.js, restart: unless-stopped, network_mode: host}}" > /tmp/dc.yml; cp /tmp/dc.yml /home/me/dc.yml; cd /
$D docker compose -p crash --project-directory $P/crash -f /home/me/dc.yml up -d 2>&1 | tail -1; sleep 14; docker ps -a --format '{{.Names}} {{.Status}}'
F=$(df -k / | awk 'NR==2{print $2,$3}'); set -- $F; fallocate -l $(( ($1*97/100-$2) ))K /var/big
g=0; s=0; for i in $(seq 25); do setpriv --reuid 1000 --regid 1000 --clear-groups $E /hound $P/crash > /tmp/s 2>&1; if grep -q 'crash/node_modules    "npm ci"' /tmp/s; then g=$((g+1)); else s=$((s+1)); fi; sleep 0.$((RANDOM%9)); done; echo "would go: $g, would stay: $s"
hound clean | grep "crash/"; left crash; $D docker compose -p crash --project-directory $P/crash -f /home/me/dc.yml down 2>&1 | tail -1
