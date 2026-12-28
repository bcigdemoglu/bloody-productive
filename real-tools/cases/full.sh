. /in.sh
# Packages of site, wp, hooks and crash were first read three hours ago today. Everything else is 60 days old. The disk is ${FULL:-97}% full.
F=$(df -k / | awk 'NR==2{print $2,$3}'); set -- $F; [ -n "${NOTFULL:-}" ] || fallocate -l $(( ($1*97/100-$2) ))K /var/big
df -h / | tail -1; grep " / " /proc/mounts
mkdir -p /etc/nginx /var/log/nginx /var/lib/nginx; printf 'worker_processes 1;\nevents {}\nhttp { types { text/css css; }\n server { listen 8080; root /home/me/projects/site; } }\n' > /etc/nginx/nginx.conf; echo 'www-data:x:33:33:www-data:/var/www:/usr/sbin/nologin' >> /etc/passwd; echo 'www-data:x:33:' >> /etc/group; chmod 755 /home/me /home/me/projects
/opt/extra/sbin/nginx -c /etc/nginx/nginx.conf; sleep 0.3
css() { echo "   the site: page $(curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:8080/), its styles $(curl -s -o /dev/null -w '%{http_code}' http://127.0.0.1:8080/node_modules/bootstrap/dist/css/bootstrap.min.css)"; }
css
me 'cd ~ && pm2 start ~/projects/crash/server.js --name crash --exp-backoff-restart-delay=100 2>&1 | tail -3 | head -1'
sleep 12
hook() { me 'cd ~/projects/old && node ~/projects/hooks/check.js 2>&1 | grep -v "^ *at\|^$" | head -4'; }
test() { me 'cd ~/projects/wp && npx jest 2>&1 | tail -5 | head -4'; }
hook; test
procs
echo "last read: $(date -d @$(stat -c %X $P/hooks/node_modules/yaml/package.json) +%T), now $(date +%T)"
hound clean
left old site hooks wp crash
css; hook; test
tail -3 /home/me/.pm2/logs/crash-error.log | cut -c1-200
