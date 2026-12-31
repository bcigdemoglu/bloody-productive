#!/bin/bash
# big.sh DIR FILES: a disk image with a Go cache of that many files, their sizes taken from a real one, everything three days old.
# big.sh DIR time WORDS...: starts something on a fresh copy of it, with the disk as /, and says how long that took. "cold" in front forgets what Linux knows.
dir=$1 what=$2; shift 2
export PATH=$PATH:/usr/sbin:/sbin LD_LIBRARY_PATH=$TOOLS/lib:$TOOLS/lib/x86_64-linux-gnu:$TOOLS/usr/lib/x86_64-linux-gnu
[ -n "$TOOLS" ] && export PATH=$TOOLS/bin:$TOOLS/sbin:$PATH
if [ -z "$IN_BOX" ]; then exec env IN_BOX=1 unshare --mount --pid --fork --kill-child --mount-proc bash "$0" "$dir" "$what" "$@"; fi
now=$dir/now; mkdir -p $now
free() { for try in 1 2 3 4 5 6 7 8 9 10; do umount -R $now 2> /dev/null; mountpoint -q $now || return 0; sleep 0.2; done; echo "something still works in $now"; exit 2; }
if [ "$what" != time ]; then
    truncate -s 60G $dir/big.img && mkfs.ext4 -q -m 0 -O ^has_journal -N $((what + 20000)) $dir/big.img && mount -o loop $dir/big.img $now || exit 2
    mkdir -p $now/{proc,tmp,bin,lib,lib64,dev} $now/home/me/.cache/go-build
    python3 -I - "$what" "$SAMPLE" $now/home/me/.cache/go-build <<'END'
import os, random, sys, hashlib
count, sample, at = int(sys.argv[1]), sys.argv[2], sys.argv[3]
random.seed(23)
sizes = {"-a": [], "-d": []}
for top, _, names in os.walk(sample):
    for n in names:
        if n[-2:] in sizes and len(n) == 66: sizes[n[-2:]].append(os.path.getsize(os.path.join(top, n)))
for i in range(256): os.mkdir("%s/%02x" % (at, i))
open(at + "/README", "w").write('This directory holds cached build artifacts from the Go build system.\nRun "go clean -cache" if the directory is getting too large.\nRun "go clean -fuzzcache" to delete the fuzz cache.\nSee go.dev to learn more about Go.\n')
open(at + "/trim.txt", "w").write("1")
total = 0
for i in range(count):
    kind = "-a" if random.random() < len(sizes["-a"]) / (len(sizes["-a"]) + len(sizes["-d"])) else "-d"
    name = hashlib.sha256(b"%d" % i).hexdigest() + kind
    size = random.choice(sizes[kind]); total += size
    f = os.open("%s/%s/%s" % (at, name[:2], name), os.O_CREAT | os.O_WRONLY)
    if size: os.posix_fallocate(f, 0, size)
    os.close(f)
print("%d files, %.1f GB" % (count, total / 2**30))
END
    (cd $now && find . -xdev -printf '%i %T@ %A@ %C@\n') | sort -u | awk '{ for (i = 2; i <= 4; i++) { split($i, p, "."); print "set_inode_field <" $1 "> " (i == 2 ? "mtime" : i == 3 ? "atime" : "ctime") " " strftime("%Y%m%d%H%M%S", p[1] - 259200, 1) } }' > $dir/dates
    free; debugfs -w -f $dir/dates $dir/big.img > /dev/null 2>&1; ls -lah --block-size=1 $dir/big.img | awk '{print $5}'; du -h $dir/big.img; exit
fi
cold=; [ "$1" = cold ] && { cold=1; shift; }
cp --sparse=always $dir/big.img $dir/copy.img && mount -o loop $dir/copy.img $now || exit 2
mount -t proc proc $now/proc; for f in bin lib lib64; do mount --bind /$f $now/$f 2> /dev/null; done
mkdir -p $now/usr; mount --bind /usr $now/usr; [ -n "$HOUND" ] && cp $HOUND $now/hound; [ -n "$BEFORE" ] && eval "$BEFORE" > /dev/null 2>&1
[ -n "$cold" ] || (cd $now/home && find . -xdev -printf '%s\n' > /dev/null)
start=${EPOCHREALTIME/[.,]}
env -i HOME=/home/me PATH=/usr/local/go/bin:/usr/bin:/bin $(command -v chroot) $now "$@" > $dir/page 2>&1; code=$?
took=$((${EPOCHREALTIME/[.,]} - start))
echo "$((took / 1000)) ms, code $code, $(find $now/home/me/.cache/go-build -type f | wc -l) files left: ${cold:+cold }$*"
free; rm $dir/copy.img
