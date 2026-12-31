#!/bin/bash
# together.sh DIR HOUND SECONDS: builds with the real Go while Hound clears the very same cache, again and again.
# Each round starts from the same disk image, in which everything is three days old. So whatever the build needs, it needs for the first time in days, right
# while Hound is deleting. Needs root and Linux. Works only in DIR, on disk images, and Hound sees nothing but those.
dir=$1 hound=$2 seconds=$3
export PATH=$PATH:/usr/sbin:/sbin
[ -n "$TOOLS" ] && export PATH=$TOOLS/bin:$TOOLS/sbin:$PATH LD_LIBRARY_PATH=$TOOLS/lib:$TOOLS/lib/x86_64-linux-gnu:$TOOLS/usr/lib/x86_64-linux-gnu
if [ -z "$IN_BOX" ]; then exec env IN_BOX=1 unshare --mount --pid --fork --kill-child --mount-proc bash "$0" "$@"; fi
now=$dir/now go=${GO:-/usr/local/go/bin/go}
mkdir -p $now
in_app() { (cd $now/home/me/app && env -i HOME=$now/home/me PATH=/usr/bin:/bin GOCACHE=$now/home/me/.cache/go-build GOPROXY=off GOTOOLCHAIN=local GOFLAGS=-mod=mod $go "$@"); }
free() { for try in 1 2 3 4 5 6 7 8 9 10; do umount $now 2> /dev/null; mountpoint -q $now || return 0; sleep 0.2; done; echo "something still works in $now"; exit 2; }
if [ ! -e $dir/old.img ]; then
    truncate -s 600M $dir/new.img && mkfs.ext4 -q -m 0 -O ^has_journal $dir/new.img && mount -o loop $dir/new.img $now || exit 2
    mkdir -p $now/proc $now/tmp $now/home/me/app && cp $hound $now/hound && cd $now/home/me/app || exit 2
    printf 'module app\n\ngo 1.22\n' > go.mod; printf 'package main\n\nimport "fmt"\n\nfunc main() { fmt.Println("fine") }\n' > main.go
    in_app build -o app . && in_app vet . && in_app run . && in_app build -gcflags=-N -o /dev/null . || exit 2
    cd $dir; (cd $now && find . -xdev -printf '%i %T@ %A@ %C@\n') | sort -u | awk '{ for (i = 2; i <= 4; i++) { split($i, p, "."); print "set_inode_field <" $1 "> " (i == 2 ? "mtime" : i == 3 ? "atime" : "ctime") " " strftime("%Y%m%d%H%M%S", p[1] - 259200, 1) } }' > dates
    echo "the cache has $(find $now/home/me/.cache/go-build -type f | wc -l) files"
    free; debugfs -w -f dates new.img > /dev/null 2>&1; mv new.img old.img
fi
end=$((SECONDS + seconds)) n=0 red=0 again=0; : > $dir/saved
while [ $SECONDS -lt $end ]; do
    n=$((n + 1)); cp --sparse=always $dir/old.img $dir/round.img && mount -o loop $dir/round.img $now || exit 2
    cp $hound $now/hound; mount -t proc proc $now/proc; echo "// $n" >> $now/home/me/app/main.go
    (cd $now/home/me/.cache/go-build && find . -type f -name '*-[ad]' -printf '%i %p\n' | sort) > $dir/before
    # Hound first looks and asks who's running. So it starts a few milliseconds earlier.
    env -i HOME=/home/me $(command -v chroot) $now /hound clean /home/me/.cache/go-build > $dir/page & cleaning=$!
    sleep 0.0$(printf %02d $((RANDOM % ${LATEST:-30})))
    in_app build -o app . > $dir/said 2>&1; built=$?
    wait $cleaning; code=$?
    if [ $built != 0 ]; then
        red=$((red + 1)); [ $red -gt 5 ] || { echo "round $n: go build ended with $built"; head -4 $dir/said | cut -c1-300; }
        in_app build -o app . > $dir/said 2>&1 || { again=$((again + 1)); echo "and the second time, too"; head -4 $dir/said | cut -c1-300; }
    fi
    [ "$($now/home/me/app/app)" = fine ] || { echo "round $n: the program is broken"; exit 1; }
    [ $code = 0 ] || { echo "round $n: hound ended with $code"; head -20 $dir/page; }
    left=$(find $now/home/me/.cache/go-build -type f -name '*-[ad]' -mmin +1500 | wc -l); [ $left = 0 ] || echo "round $n: $left old files are still there"
    # How many of the old files the build has saved by needing them in time.
    (cd $now/home/me/.cache/go-build && find . -type f -name '*-[ad]' -printf '%i %p\n' | sort) | comm -12 - $dir/before | wc -l >> $dir/saved
    umount $now/proc; free
done
most=$(sort -n $dir/saved | tail -1)
echo "$n rounds with $(wc -l < $dir/before) files each, $red builds failed once, $again failed twice. Needed in time: $(awk -v m=$most '{ if ($1 == 0) none++; else if ($1 < m) some++; else all++; s += $1 } END { print none+0 " times nothing, " some+0 " times a part, " all+0 " times all " m ", " s " files in all" }' $dir/saved)"
[ $again = 0 ]
