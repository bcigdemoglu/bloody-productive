#!/bin/bash
# page.sh HOUND IMAGE FOLDER…: Hound's pages about these folders on a copy of a disk. It only looks.
if [ -z "$IN_BOX" ]; then exec env IN_BOX=1 unshare --mount --pid --fork --kill-child --mount-proc bash "$0" "$@"; fi
top=/dev/shm/hound-every; mkdir -p $top; mount -t tmpfs -o size=4G tmpfs $top || exit 2; cd $top || exit 2
cp --sparse=always $2 a.img; mkdir now; mount -o loop a.img now || exit 2; cp $1 hound; shift 2
for f in "$@"; do echo "\$ hound $f"; $top/hound $top/now/$f 2>&1 | sed "s|$top/now||g"; echo "=== $(( ${PIPESTATUS[0]} ))"; done
