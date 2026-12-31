#!/bin/bash
# busy.sh HOUND SECONDS LOOKERS: how often a disk that nobody uses any more can't be let go, while some Hounds look at who's running. They only look.
if [ -z "$IN_BOX" ]; then exec env IN_BOX=1 unshare --mount --pid --fork --kill-child --mount-proc bash "$0" "$@"; fi
hound=$1; seconds=$2; lookers=$3; cd /dev/shm/hound-busy || exit 2
mkdir -p a cache; truncate -s 60M a.img; mkfs.ext4 -q -F a.img; [ -e cache.img ] || cp --sparse=always ../hound-together/old.img cache.img; mount -o loop,ro cache.img cache || exit 2
place=$(dirname "$(find cache -name trim.txt -path '*go-build*' | head -1)"); [ -d "$place" ] || exit 2
end=$((SECONDS + seconds)); pids=
for ((i = 0; i < lookers; i++)); do (n=0; while [ $SECONDS -lt $end ]; do $hound "$PWD/$place" > /dev/null; n=$((n + 1)); done; echo "$n looks" >> looks) & pids="$pids $!"; done
: > looks; rounds=0; busy=0
while [ $SECONDS -lt $end ]; do
    mount -o loop a.img a || exit 2
    (cd a; for k in 1 2 3 4; do /bin/true; done; exec /bin/sleep 0.0$((RANDOM % 5)))
    if ! umount a 2> said; then busy=$((busy + 1)); [ $busy -gt 2 ] || cat said; until umount a 2> /dev/null; do sleep 0.001; done; fi
    rounds=$((rounds + 1))
done
wait $pids; echo "$rounds rounds, $busy of them busy, beside $lookers Hounds: $(tr '\n' ' ' < looks)"
umount cache
