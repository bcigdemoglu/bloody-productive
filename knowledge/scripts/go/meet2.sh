#!/bin/bash
# meet.sh DIR HOUND SECONDS [LATEST]: like together.sh (which has to have made DIR/old.img), but with ../go/mark/mark in place of a build. It wants every file in the cache.
dir=$1 hound=$2 seconds=$3 latest=${4:-20} here=$(cd "$(dirname "$0")" && pwd)
export PATH=$PATH:/usr/sbin:/sbin
if [ -z "$IN_BOX" ]; then exec env IN_BOX=1 unshare --mount --pid --fork --kill-child --mount-proc bash "$0" "$@"; fi
now=$dir/now; mkfifo $dir/go 2> /dev/null
free() { for try in 1 2 3 4 5 6 7 8 9 10; do umount $now 2> /dev/null; mountpoint -q $now || return 0; sleep 0.2; done; echo "something still works in $now"; exit 2; }
end=$((SECONDS + seconds)); : > $dir/marks
while [ $SECONDS -lt $end ]; do
    cp --sparse=always $dir/old.img $dir/round.img && mount -o loop $dir/round.img $now || exit 2
    cp $hound $now/hound; mount -t proc proc $now/proc; : > $dir/said
    $here/${WHO:-mark/mark} $now/home/me/.cache/go-build < $dir/go > $dir/said & marking=$!
    exec 4> $dir/go; until [ -s $dir/said ]; do sleep 0.01; done
    env -i HOME=/home/me $(command -v chroot) $now /hound clean /home/me/.cache/go-build > $dir/page & cleaning=$!
    late=$((${FIRST:-0} + RANDOM % latest)); sleep 0.$(printf %03d $late); echo >&4; exec 4>&-
    wait $marking; wait $cleaning || head -20 $dir/page
    echo "$(tail -1 $dir/said) $late" >> $dir/marks; umount $now/proc; free
done
awk '{ n++; if ($2 > 2 && $2 < $1) some++; all += $1; found += $2; lost += $3; notes += $4; if ($3) rounds++ } END { print n " rounds, " some+0 " with a part found, " all " files wanted, " found " found, " lost+0 " results lost in " rounds+0 " rounds, and " notes+0 " notes" }' $dir/marks
