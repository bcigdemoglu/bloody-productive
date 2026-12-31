set -e; B=/WORK/lead; D=$B/vet; cd $D; mkdir -p big; mount -t tmpfs vet big; cd big
truncate -s 1G d.img; mkfs.ext4 -q -N 150000 -O ^has_journal d.img; mkdir now; mount -o loop d.img now; python3 -I $D/speed.py $D/big/now/go-build 40000; sync
for h in hound-030a hound-030b hound-030a hound-030b; do
  for k in cold warm warm; do [ $k = cold ] && { sync; echo 3 > /proc/sys/vm/drop_caches; }
    s=$(date +%s%N); env -i HOME=/nowhere PATH=/usr/bin:/bin $B/cargo-out/$h $D/big/now > out; echo "$h $k $(( ($(date +%s%N) - s) / 1000000 )) ms"; done; done
tail -3 out | cut -c1-200
