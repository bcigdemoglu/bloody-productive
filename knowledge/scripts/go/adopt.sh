#!/bin/bash
# adopt.sh DIR HOUND SECONDS [FILES] [LATEST]: "go list -export" while Hound clears the very same cache, which also has FILES more old files, so that Hound needs longer.
# Tools such as golangci-lint read the files that Go names there, after Go has ended. If one of them is gone by then, they fail.
# The old image comes from together.sh: DIR/old.img. Needs root and Linux. Works only in DIR, on disk images, and Hound sees nothing but those.
dir=$1 hound=$2 seconds=$3 files=${4:-60000} latest=${5:-700}
export PATH=$PATH:/usr/sbin:/sbin
[ -n "$TOOLS" ] && export PATH=$TOOLS/bin:$TOOLS/sbin:$PATH LD_LIBRARY_PATH=$TOOLS/lib:$TOOLS/lib/x86_64-linux-gnu:$TOOLS/usr/lib/x86_64-linux-gnu
if [ -z "$IN_BOX" ]; then exec env IN_BOX=1 unshare --mount --pid --fork --kill-child --mount-proc bash "$0" "$@"; fi
now=$dir/now go=${GO:-/usr/local/go/bin/go} cache=$dir/now/home/me/.cache/go-build
mkdir -p $now $dir/was
in_app() { (cd $now/home/me/app && env -i HOME=$now/home/me PATH=/usr/bin:/bin GOCACHE=$cache GOPROXY=off GOTOOLCHAIN=local GOFLAGS=-mod=mod $go "$@"); }
free() { for try in 1 2 3 4 5 6 7 8 9 10; do umount $1 2> /dev/null; mountpoint -q $1 || return 0; sleep 0.2; done; echo "something still works in $1"; exit 2; }
if [ ! -e $dir/mixed.img ]; then
    truncate -s 60G $dir/new.img && mkfs.ext4 -q -m 0 -O ^has_journal -N $((files + 30000)) $dir/new.img && mount -o loop $dir/new.img $now || exit 2
    mount -o loop,ro $dir/old.img $dir/was && cp -a $dir/was/. $now/ && free $dir/was || exit 2
    in_app list -export -deps . > /dev/null || exit 2
    python3 -I - $files $cache <<'END'
import os, random, sys, hashlib
count, at = int(sys.argv[1]), sys.argv[2]
random.seed(23)
for i in range(count):
    name = hashlib.sha256(b"%d" % i).hexdigest() + random.choice(["-a", "-d"])
    f = os.open("%s/%s/%s" % (at, name[:2], name), os.O_CREAT | os.O_WRONLY)
    os.posix_fallocate(f, 0, 175 if name[-1] == "a" else random.choice([900, 9000, 90000]))
    os.close(f)
END
    (cd $now && find . -xdev -printf '%i %T@ %A@ %C@\n') | sort -u | awk '{ for (i = 2; i <= 4; i++) { split($i, p, "."); print "set_inode_field <" $1 "> " (i == 2 ? "mtime" : i == 3 ? "atime" : "ctime") " " strftime("%Y%m%d%H%M%S", p[1] - 259200, 1) } }' > $dir/dates
    echo "the cache has $(find $cache -type f | wc -l) files"
    free $now; debugfs -w -f $dir/dates $dir/new.img > /dev/null 2>&1; mv $dir/new.img $dir/mixed.img
fi
end=$((SECONDS + seconds)) n=0 red=0 lost=0 bad=0; : > $dir/rounds
while [ $SECONDS -lt $end ]; do
    n=$((n + 1)); cp --sparse=always $dir/mixed.img $dir/round.img && mount -o loop $dir/round.img $now || exit 2
    cp $hound $now/hound; mount -t proc proc $now/proc
    find $cache -type f -name '*-d' -printf '%i %p\n' | sort > $dir/before
    env -i HOME=/home/me $(command -v chroot) $now /hound clean /home/me/.cache/go-build > $dir/page & cleaning=$!
    sleep 0.$(printf %03d $((RANDOM % latest)))
    in_app list -export -deps -f '{{if .Export}}{{.Export}}{{end}}' . > $dir/exports 2> $dir/said || { red=$((red + 1)); head -3 $dir/said; }
    # Just as a tool would, only quicker.
    gone=$(while read f; do [ -r $f ] || echo $f; done < $dir/exports | wc -l)
    wait $cleaning || { bad=$((bad + 1)); head -5 $dir/page; }
    later=$(while read f; do [ -r $f ] || echo $f; done < $dir/exports | wc -l)
    # Old results that Go has taken as they are.
    same=$(while read f; do [ -r $f ] && stat -c '%i %n' $f; done < $dir/exports | sort | comm -12 - $dir/before | wc -l)
    echo "$(wc -l < $dir/exports) $gone $later $same" >> $dir/rounds
    [ $later = 0 ] || lost=$((lost + 1))
    umount $now/proc; free $now
done
awk -v n=$n -v red=$red -v lost=$lost -v bad=$bad '{ all += $1; gone += $2; later += $3; if ($4 && $4 < $1) some++; same += $4 } END { print n " rounds, " some+0 " with a part of it saved, " all " results named, " same " of them old ones, " gone+0 " missing right away, " later+0 " after Hound, in " lost " rounds; go failed " red " times, hound " bad }' $dir/rounds
