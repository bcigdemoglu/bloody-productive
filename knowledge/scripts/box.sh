#!/bin/bash
# A throwaway disk for trying "hound clean". Hound gets it as its whole world and can't see anything else.
#   box.sh new DIR [GB]          makes DIR/now, an ext4 disk in a file, with /home/me and /tmp on it
#   box.sh older DIR DAYS        makes everything on it that many days older: written, read and changed. Keeps the order.
#   box.sh hound DIR WORDS...    starts Hound with that disk as /, such as: box.sh hound DIR clean /home/me/app
#   box.sh beside DIR 'COMMANDS' runs them in bash, in one list of programs with every "$HOUND" that they start.
#                                In there, $NOW is the disk and $HOUND starts Hound with it as /, such as:
#                                (cd $NOW/home/me/app && sleep 60) & sleep 1; $HOUND clean /home/me/app
#   box.sh gone DIR              takes the disk away again
S=/WORK
B=$S/look/lead2
T=$S/build/lead/disks/tools
export PATH=$T/bin:$T/sbin:$PATH LD_LIBRARY_PATH=$T/lib:$T/lib/x86_64-linux-gnu:$T/usr/lib/x86_64-linux-gnu
what=$1 dir=$2
case $dir in $B/attack/?*) ;; *) echo "DIR has to be in $B/attack"; exit 2;; esac
now=$dir/now
free() { for n in 1 2 3 4 5 6 7 8 9 10; do mountpoint -q $now || return 0; umount $now 2> /dev/null && return 0; sleep 0.5; done; echo "something still works in $now"; return 1; }
case $what in
new)
    mkdir -p $now && truncate -s ${3:-3}G $dir/disk.img && mkfs.ext4 -q -m 0 -O ^has_journal $dir/disk.img && mount -o loop $dir/disk.img $now || exit 1
    mkdir -p $now/proc $now/tmp $now/home/me; cp $B/cargo-out/hound-merged $now/hound; echo "$now is ready";;
older)
    age=$(($3 * 86400)); dates=$dir/dates
    (cd $now && find . -xdev -printf '%i %T@ %A@ %C@\n') | sort -u | awk -v age=$age '{
        for (i = 2; i <= 4; i++) { split($i, p, "."); t = strftime("%Y%m%d%H%M%S", p[1] - age, 1); print "set_inode_field <" $1 "> " (i == 2 ? "mtime" : i == 3 ? "atime" : "ctime") " " t } }' > $dates
    free && debugfs -w -f $dates $dir/disk.img > /dev/null 2>&1; mount -o loop $dir/disk.img $now;;
hound)
    shift 2; unshare --mount --pid --fork --kill-child --mount-proc=$now/proc env -i HOME=/home/me $(command -v chroot) $now /hound "$@"; echo "(ended with $?)";;
beside)
    export NOW=$now HOUND="env -i HOME=/home/me $(command -v chroot) $now /hound"
    unshare --mount --pid --fork --kill-child --mount-proc bash -c "mount -t proc proc $now/proc; $3";;
gone) free && rm -r $dir/now $dir/disk.img && rm -f $dir/dates && echo "gone";;
*) sed -n 2,11p "$0";;
esac
