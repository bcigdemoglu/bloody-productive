#!/bin/bash
# times.sh HOUND IMAGE FOLDER N: asks N times about one folder on a copy of a disk, and counts the exit codes. It only looks.
if [ -z "$IN_BOX" ]; then exec env IN_BOX=1 unshare --mount --pid --fork --kill-child --mount-proc bash "$0" "$@"; fi
top=/dev/shm/hound-every; mkdir -p $top; mount -t tmpfs -o size=4G tmpfs $top || exit 2; cd $top || exit 2
cp --sparse=always $2 a.img; mkdir now; mount -o loop a.img now || exit 2; cp $1 hound
for i in $(seq $4); do $top/hound $top/now/$3 > /dev/null 2>&1; echo "code $?"; done | sort | uniq -c
