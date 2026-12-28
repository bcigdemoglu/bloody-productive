[ "$X" != up ] || { DIR=/work/shop; VOL='..:/work'; }
. /case-docker.sh
ps -eo pid,user,args --no-headers | grep "server.js" | grep -v grep
export LATER=7200
hound clean | grep "node_modules\|eleted" | grep -v "/opt\|/var/lib"; left shop old
AS=me hound clean $P/shop | grep "node_modules\|eleted"
AS=root hound clean $P/shop | grep "node_modules\|eleted"
left shop old; up 3000 2
echo "--- after docker compose stop"
$D docker compose stop 2>&1 | tail -1; AS=me hound clean $P/shop | grep "node_modules\|eleted\|ontainer"; left shop
$D docker compose start 2>&1 | tail -1; sleep 2; docker ps -a --format '{{.Names}} {{.Status}}'; docker logs shop-web-1 2>&1 | grep Error | tail -1
$D docker compose down 2>&1 | tail -1
