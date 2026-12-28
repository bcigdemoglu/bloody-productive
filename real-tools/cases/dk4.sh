DIR=/work/shop; VOL='..:/work'; USR=$X
. /case-docker.sh > /dev/null 2>&1
cd /; F=$(df -k / | awk 'NR==2{print $2,$3}'); set -- $F; fallocate -l $(( ($1*97/100-$2) ))K /var/big
docker ps --format '{{.Names}} {{.Status}}'; export LATER=7200
echo "whole machine, disk 97% full, as $AS"; hound clean | grep "node_modules\|eleted" | grep "eleted\|shop/\|old/" | cut -c1-200; left shop old
hound clean $P/shop | grep "node_modules\|eleted" | cut -c1-200; left shop; up 3000 2
