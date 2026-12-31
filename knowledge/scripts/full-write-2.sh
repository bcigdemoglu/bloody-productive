#!/bin/bash
# full-write.sh: what a btrfs without any room does with a line added to a small old file. Runs in a mount list of its own, in memory.
T=/WORK/build/lead/disks/tools
export PATH=$T/bin:$T/sbin:$PATH LD_LIBRARY_PATH=$T/lib:$T/lib/x86_64-linux-gnu:$T/usr/lib/x86_64-linux-gnu
D=/WORK/lead/mem/empty
mount -t tmpfs -o size=1G tmpfs $D && cd $D || exit 1
uname -r
for turn in 1 2 3 4 5 6; do
    mkdir now$turn from$turn
    for i in $(seq 1 400); do echo 'int c7(void) { return 7; }' > from$turn/c$i.c; touch -d '2 months ago' from$turn/c$i.c; done
    truncate -s $((100 + turn * 7))M $turn.img
    mkfs.btrfs -q --mixed --rootdir from$turn $turn.img || exit 1
    mount -o loop $turn.img now$turn || exit 1
    n=0
    for size in 64M 32M 16M 8M 4M 2M 1M 512K 256K 128K 64K 32K 16K 8K 4K; do while fallocate -l $size now$turn/rest$((n++)); do :; done; done 2> /dev/null
    while sync; mv now$turn/rest0 now$turn/rest && mv now$turn/rest now$turn/rest0; do while mkdir now$turn/rest$((n++)); do :; done; done 2> /dev/null
    umount now$turn; mount -o loop $turn.img now$turn
    good=0; bad=0; dated=0; there=0
    mkdir -p now$turn/m 2> /dev/null
    for w in 1 2 3; do (end=$((SECONDS + 4)); while [ $SECONDS -lt $end ]; do mv now$turn/rest$w now$turn/m$w; mv now$turn/m$w now$turn/rest$w; mkdir now$turn/more$w; done) 2> /dev/null & done
    for i in $(seq 1 400); do
        f=now$turn/c$i.c; before=$(stat -c %Y.%Z $f)
        if echo '/* mine */' >> $f; then good=$((good + 1)); else
            bad=$((bad + 1)); [ "$(stat -c %Y.%Z $f)" = "$before" ] || dated=$((dated + 1)); grep -q mine $f && there=$((there + 1))
        fi
    done 2> /dev/null
    echo "turn $turn: written $good, no room $bad, of those with a new date $dated, with the line in it $there"
    i=400; stat -c '%s bytes, written %y, changed %z' now$turn/c$i.c
    wait; umount now$turn
done
