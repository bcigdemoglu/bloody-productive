#!/bin/bash
# make.sh: a real Rust project with C code in it, built by two kinds of Cargo, on a disk where everything is 21 days old. Leaves /dev/shm/hound-parts-rust.img.
set -e; img=/dev/shm/hound-parts-rust.img; at=/dev/shm/hound-parts-now; mkdir -p $at; rm -f $img; truncate -s 3G $img; mkfs.ext4 -q -F -N 60000 $img; mount -o loop $img $at
mkdir -p $at/home/me; cd $at/home/me; cargo +1.99.0 new -q --vcs none tool; cd tool
cargo +1.99.0 add -q rusqlite --features bundled; cargo +1.99.0 add -q ring serde_json regex; cargo +1.99.0 add -q serde --features derive; cargo +1.99.0 add -q libz-sys --features static
echo target > .gitignore; git init -q; git add .; git -c user.name=a -c user.email=a@b commit -qm one
for v in 1.99.0 1.101.0; do CARGO_INCREMENTAL=1 cargo +$v build -q; done; mkdir -p ../two; cp -a Cargo.* src .gitignore ../two; cd ../two; git init -q; git add .; git -c user.name=a -c user.email=a@b commit -qm one; CARGO_INCREMENTAL=1 cargo +1.101.0 build -q --offline
cd /; du -sh $at/home/me/*/target; ago=$(date -d '21 days ago' '+%F %T'); find $at -xdev -exec touch -h -d "$ago" {} +; find $at -xdev -printf "$(date -u -d "$ago" '+set_inode_field <%%i> ctime %Y%m%d%H%M%S\nset_inode_field <%%i> ctime_extra 0\n')" > /dev/shm/hound-parts-dates
umount $at; debugfs -w -f /dev/shm/hound-parts-dates $img &> /dev/null; rm /dev/shm/hound-parts-dates; ls -lsh $img
