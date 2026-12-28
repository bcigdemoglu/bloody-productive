# Compose in the project, but the folder above is mounted, as in many dev containers and monorepos
DIR=/work/shop; VOL='..:/work'
. /case-docker.sh
cd /; docker exec shop-web-1 node -e 'const fs=require("fs"); console.log("in Docker: uid_map", fs.readFileSync("/proc/self/uid_map","utf8").trim().replace(/ +/g," "), "| 1 is", fs.readFileSync("/proc/1/comm","utf8").trim())'
export LATER=7200
AS=me hound clean $P/shop | grep "node_modules\|eleted" | cut -c1-200; AS=me hound clean $P | grep "node_modules\|eleted" | cut -c1-200; left shop old; up 3000 2
AS=root hound clean $P | grep "node_modules\|eleted" | cut -c1-200; left shop old; up 3000 2
$D docker compose -f $P/shop/docker-compose.yml down 2>&1 | tail -1
