. /in.sh
# A real Docker daemon in the box, and an image with real Node
ln -s /run /var/run 2>/dev/null; umount /sys 2>/dev/null; mount -t sysfs sysfs /sys; mount -t cgroup2 cgroup2 /sys/fs/cgroup 2>&1 | head -2; mkdir -p /var/lib/docker /etc/docker; echo 'docker:x:999:me' >> /etc/group
dockerd --bridge=none --iptables=false --ip6tables=false --cgroup-parent=/realtools-box -G docker > /tmp/dockerd.log 2>&1 &
for i in $(seq 60); do docker version > /dev/null 2>&1 && break; sleep 0.5; done
T=/tmp/img; mkdir -p $T/bin $T/usr/bin $T/tmp $T/etc $T/proc $T/dev; cp -L /opt/node22/bin/node $T/usr/bin/node; cp -L /bin/dash $T/bin/sh; cp -L /usr/bin/sleep $T/bin/sleep; for l in $(ldd /opt/node22/bin/node /bin/dash /usr/bin/sleep | grep -o '/[^ )]*' | sort -u); do mkdir -p $T$(dirname $l); cp -L $l $T$l 2>/dev/null; done; mkdir -p $T/lib64; cp -L /lib64/ld-linux-x86-64.so.2 $T/lib64/; echo 'ID=test' > $T/etc/os-release
tar -C $T -c . | docker import - node:22 | cut -c1-20; rm -rf $T
D="setpriv --reuid 1000 --regid 1000 --groups 999 $E"
cd $P/shop; echo "services: {web: {image: 'node:22', working_dir: ${DIR:-/app}, volumes: ['${VOL:-.:/app}'], command: node server.js, restart: unless-stopped, network_mode: host, ${USR:+user: '$USR', }environment: {PORT: 3000}}}" > docker-compose.yml; cat docker-compose.yml
$D docker compose up -d 2>&1 | tail -2; up 3000 30; docker ps --format '{{.Names}} {{.Status}}'
