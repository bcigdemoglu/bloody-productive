#!/bin/bash
# rbox.sh IMG CASE   Runs CASE (a bash file) in a machine of its own: own mounts, processes and network, `/` is a throwaway copy of the disk image IMG.
# Nothing of the real machine can be written in there: /usr and node come from it, but read-only.
R=/tmp/claude-0/s/544318948915/scratchpad/realtools
if [ "$1" != inside ]; then
  W=$(mktemp -d "$R/box.XXXXXX")
  nice -n 10 timeout -s KILL ${LIMIT:-240} unshare --mount --propagation private --net --ipc --uts --pid --fork --kill-child --mount-proc bash "$0" inside "$W" "$@"; c=$?
  rmdir "$W" 2>/dev/null || echo "left: $W"
  exit $c
fi
W=$2; IMG=$R/$3; CASE=$R/cases/$4.sh; shift 4
mount -t tmpfs -o size=${SIZE:-5G} tmpfs $W || exit 9
cp --sparse=always $IMG $W/root.img; mkdir $W/root; mount -o loop,${OPTS:-relatime} $W/root.img $W/root || exit 9
cd $W/root; cp $R/hound ${HOUNDBIN:-hound} 2>/dev/null; cp $R/hound hound; cp $R/later later; mkdir -p opt/srt; cp -r $R/srt/. opt/srt/; mkdir -p opt/extra; cp -r $R/extra/usr/. opt/extra/; cp -r $R/global/lib/ts5 opt/global/lib/; cp $R/lsp.js lsp.js; cp $R/vsc.js vsc.js; cp $CASE case.sh; cp $R/cases/docker.sh case-docker.sh; cp $R/in.sh in.sh
for d in usr:/usr opt/node22:/opt/node22; do mount --bind ${d#*:} ${d%%:*}; mount -o remount,bind,ro ${d%%:*}; done
[ -d /opt/node24 ] && { mkdir -p opt/node24; mount --bind /opt/node24 opt/node24; mount -o remount,bind,ro opt/node24; }
if [ -n "${CDX:-}" ]; then for d in opt/cdx:$R/cdx opt/claude-code:/opt/claude-code; do mkdir -p ${d%%:*}; mount --bind ${d#*:} ${d%%:*}; mount -o remount,bind,ro ${d%%:*}; done; fi
if [ -n "${VSC:-}" ]; then for d in opt/cs:$R/cs opt/pw-browsers:/opt/pw-browsers opt/node-tools:/opt/node-tools; do mkdir -p ${d%%:*}; mount --bind ${d#*:} ${d%%:*}; mount -o remount,bind,ro ${d%%:*}; done; fi
mount -t proc proc proc; mount -t sysfs -o ro sysfs sys 2>/dev/null; mount -t tmpfs tmpfs run; mount -t tmpfs -o mode=755 tmpfs dev
for n in "null 1 3" "zero 1 5" "full 1 7" "random 1 8" "urandom 1 9" "tty 5 0"; do set -- $n; mknod -m 666 dev/$1 c $2 $3; done
mkdir dev/pts dev/shm; mount -t devpts -o newinstance,ptmxmode=0666,mode=620 devpts dev/pts; ln -s pts/ptmx dev/ptmx; mount -t tmpfs tmpfs dev/shm; ln -s /proc/self/fd dev/fd; ln -s /proc/self/fd/0 dev/stdin; ln -s /proc/self/fd/1 dev/stdout; ln -s /proc/self/fd/2 dev/stderr
python3 -c "import socket,fcntl,struct; fcntl.ioctl(socket.socket(),0x8914,struct.pack('16sh14x',b'lo',1|8|64))"; hostname box
[ -z "${VSC:-}" ] || { mkdir -p out $R/out; mount --bind $R/out out; }; mkdir -p old; pivot_root . old; cd /; umount -l /old; rmdir /old
exec env -i PATH=/opt/global/bin:/opt/node22/bin:/usr/bin:/bin:/usr/sbin HOME=/root TERM=xterm AS="${AS:-me}" X="${X:-}" WS="${WS:-}" LATER="${LATER:-}" NOTFULL="${NOTFULL:-}" bash /case.sh
