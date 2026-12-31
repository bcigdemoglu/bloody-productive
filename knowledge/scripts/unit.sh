# [TREE=gotree] unit.sh LOG [WORDS]: the small tests of the worktree `cargo`, in a box of their own.
export PATH=/WORK/blood-sdk:$PATH
cd /WORK/lead/${TREE:-cargo}/hound
if [ -n "$2" ]; then set -- "$1" -k "$2"; fi
log=$1; shift
timeout 118 unshare --mount --pid --fork --kill-child --mount-proc blood test --timeout 90 "$@" > $log 2>&1; echo "ended with $?" >> $log
