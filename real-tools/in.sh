# Helpers in the box
P=/home/me/projects
# me 'LINE': the ordinary user types LINE. meb 'LINE' &: the same in the background, in a session of its own
E="env -i HOME=/home/me USER=me LOGNAME=me SHELL=/bin/bash TERM=xterm LANG=C.UTF-8 NEXT_TELEMETRY_DISABLED=1 TURBO_TELEMETRY_DISABLED=1 PATH=/opt/global/bin:/opt/node22/bin:/usr/local/bin:/usr/bin:/bin"
me() { setpriv --reuid 1000 --regid 1000 --clear-groups $E bash -c "$1"; }
bg() { setsid setpriv --reuid 1000 --regid 1000 --clear-groups $E bash -c "$1" < /dev/null > /tmp/out.${2:-x} 2>&1 & }
# hound WORDS: as `me`, or as root with AS=root, from AT
hound() { local L=; [ -z "${LATER:-}" ] || L="/later $LATER"; echo "\$ hound $*   (as $AS, in ${AT:-/home/me}${LATER:+, $LATER s later})"; if [ "$AS" = root ]; then (cd ${AT:-/home/me}; env -i HOME=${RHOME:-/home/me} PATH=/usr/bin:/bin $L /hound "$@"); else (cd ${AT:-/home/me}; setpriv --reuid 1000 --regid 1000 --clear-groups $E $L /hound "$@"); fi > /tmp/said 2>&1; c=$?; cat /tmp/said | cut -c1-${WIDE:-330}; echo "[code $c]"; }
left() { for p in "$@"; do if [ -d $P/$p/node_modules ]; then echo "   $p: stays ($(ls $P/$p/node_modules | wc -l) in there)"; else echo "   $p: GONE"; fi; done; }
up() { for i in $(seq ${2:-100}); do curl -s -o /dev/null --max-time 5 http://127.0.0.1:$1/ && { echo "   port $1 answers"; return; }; sleep 0.2; done; echo "   port $1 DOESN'T answer"; return 1; }
procs() { ps -eo pid,ppid,user,args --no-headers | grep -v "ps -eo\|grep\|cut -c" | tail -n +2 | cut -c1-200 | while read -r a b u c; do echo "   $a<$b $u [$(readlink /proc/$a/cwd)] $c"; done; }
