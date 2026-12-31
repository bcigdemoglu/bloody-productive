#!/bin/bash
# ask.sh HOUND IMAGE [FROM]: asks Hound about every single folder on a copy of a disk, four at once. It only looks. Prints every answer that isn't one.
if [ -z "$IN_BOX" ]; then exec env IN_BOX=1 unshare --mount --pid --fork --kill-child --mount-proc bash "$0" "$@"; fi
top=/dev/shm/hound-every; mkdir -p $top; mount -t tmpfs -o size=4G tmpfs $top || exit 2; cd $top || exit 2
cp --sparse=always $2 a.img; mkdir now; mount -o loop a.img now || exit 2; cp $1 hound
export top; find now${3:+/$3} -xdev -type d -printf '%p\n' > folders
ask() { while read -r f; do timeout 60 $top/hound "$top/$f" > page.$1 2>&1; code=$?; if [ $code != 0 ] || grep -q "blood trap" page.$1; then echo "$f: code $code: $(grep -m1 "blood trap" page.$1 || head -c 300 page.$1)"; fi; done; }
for i in 0 1 2 3; do awk "NR % 4 == $i" folders | ask $i > said.$i & done; wait
echo "$(wc -l < folders) folders, $(cat said.? | wc -l) without an answer"; cat said.? | head -${LINES_MOST:-12} | cut -c1-260
