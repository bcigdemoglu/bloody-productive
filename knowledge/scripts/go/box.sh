#!/bin/bash
# box.sh COMMAND...: runs something with a memory disk as /, which has this machine's programs only to read. For meet, without its clock.
if [ -z "$IN_BOX" ]; then exec env IN_BOX=1 unshare --mount --pid --fork --kill-child --mount-proc --net bash "$0" "$@"; fi
top=/dev/shm/hound-box; mkdir -p $top; mount -t tmpfs -o size=3G tmpfs $top || exit 2
mkdir -p $top/{usr,bin,lib,lib64,proc,dev,tmp,work,etc}
for f in usr bin lib lib64; do mount --bind /$f $top/$f && mount -o remount,bind,ro $top/$f || exit 2; done
mount -t proc proc $top/proc; for f in null zero urandom random; do touch $top/dev/$f; mount --bind /dev/$f $top/dev/$f; done
cp $MEET $top/meet; cp $HOUND $top/hound
exec chroot $top /usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin HOME=/work NO_CLOCK=$NO_CLOCK bash -c "cd /work && $*"
