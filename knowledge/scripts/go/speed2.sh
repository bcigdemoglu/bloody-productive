set -e; B=/WORK/lead; D=$B/vet; cd $D; mkdir -p big; mount -t tmpfs vet big; cd big
truncate -s 1G d.img; mkfs.ext4 -q -N 150000 -O ^has_journal d.img; mkdir now; mount -o loop d.img now; python3 -I $D/speed.py $D/big/now/go-build 40000; sync; find now -name "[0-7]*-?" -exec touch -d "10 days ago" {} +; find now -xdev -type f -printf "set_inode_field <%i> ctime 20261001000000\n" > dates; umount now; debugfs -w -f dates d.img &> /dev/null; cp --sparse=always d.img old.img; mount -o loop d.img now
for h in hound-030a hound-030b hound-030a hound-030b; do
  umount now; cp --sparse=always old.img d.img; mount -o loop d.img now; for k in cold; do [ $k = cold ] && { sync; echo 3 > /proc/sys/vm/drop_caches; }
    s=$(date +%s%N); env -i HOME=/nowhere PATH=/usr/bin:/bin $B/cargo-out/$h clean $D/big/now/go-build > out; echo "$h $k $(( ($(date +%s%N) - s) / 1000000 )) ms"; done; done
tail -3 out | cut -c1-200
