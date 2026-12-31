set -e; B=/WORK/lead; D=$B/vet; cd $D; mkdir -p big; mount -t tmpfs vet big; cd big
z=$(printf %062d 0); truncate -s 300M d.img; mkfs.ext4 -q -N 9000 -O ^has_journal d.img; mkdir now; mount -o loop d.img now; C=now/me/.cache/go-build; mkdir -p $C/aa $C/bb
echo 'This directory holds cached build artifacts from the Go build system.' > $C/README; fallocate -l 3M $C/aa/aa$z-d
find now -xdev -printf "set_inode_field <%i> mtime 20261001000000\nset_inode_field <%i> ctime 20261001000000\n" > dates; umount now; debugfs -w -f dates d.img &> /dev/null; mount -o loop d.img now
printf 'v1 %s %s %20d %20d\n' bb$z aa$z 5 6 > $C/bb/bb$z-a
run() { env -i HOME=$PWD/now/me PATH=/usr/bin:/bin $B/cargo-out/hound-030b "$@"; echo "-- $?"; }
run now; run clean $C; ls $C/aa
