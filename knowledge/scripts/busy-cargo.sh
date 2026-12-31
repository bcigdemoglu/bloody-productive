#!/bin/bash
# busy-cargo.sh HOUND TOOLCHAIN: a real project whose script writes something big, three weeks old by its dates; then only looks at several folders.
if [ -z "$IN_BOX" ]; then exec env IN_BOX=1 unshare --mount --pid --fork --kill-child --mount-proc bash "$0" "$@"; fi
hound=$1; v=$2; top=/dev/shm/hound-parts; mkdir -p $top; mount -t tmpfs -o size=2G tmpfs $top || exit 2; cd $top || exit 2
truncate -s 900M a.img; mkfs.ext4 -q -F a.img; mkdir now; mount -o loop a.img now || exit 2
mkdir -p now/home/me/tool/src now/home/me/lib/src; cd now/home/me
printf "[package]\nname = 'lib'\nversion = '1.0.0'\nedition = '2021'\n" > lib/Cargo.toml; echo 'pub static BIG: [u8; 9000000] = [7; 9000000];' > lib/src/lib.rs
cd tool; printf "[package]\nname = 'tool'\nedition = '2021'\n[dependencies]\nlib = { path = '../lib' }\n" > Cargo.toml
echo 'fn main() { println!("cargo:rerun-if-changed=build.rs"); std::fs::write(std::env::var("OUT_DIR").unwrap() + "/big", vec![7u8; 4000000]).unwrap() }' > build.rs
echo 'fn main() { println!("{}", lib::BIG[5]) }' > src/main.rs; echo target > .gitignore
export CARGO_INCREMENTAL=1; cargo +$v build -q --offline 2>&1 | tail -3; git init -q; git add .; git -c user.name=a -c user.email=a@b commit -qm one > /dev/null 2>&1
cd $top; ago=$(date -d '21 days ago' '+%F %T'); find now -xdev -exec touch -h -d "$ago" {} +; find now -xdev -printf "$(date -u -d "$ago" '+set_inode_field <%%i> ctime %Y%m%d%H%M%S\nset_inode_field <%%i> ctime_extra 0\n')" > dates
umount now; debugfs -w -f dates a.img &> /dev/null; mount -o loop,ro a.img now
for at in "" /target /target/debug /target/debug/build; do echo "=== hound …/tool$at"; $hound $top/now/home/me/tool$at 2>&1 | grep -v "^$\|usable\|^Next\|^Look closer\|^Left out\|^  #\|^backtrace" | cut -c1-230; done
