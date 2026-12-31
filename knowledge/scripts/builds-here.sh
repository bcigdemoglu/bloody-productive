#!/bin/bash
# builds-here.sh PROGRAM HOUND SEED KIND MINUTES LOG: the long test with real Cargo here, on one kind of disk in memory, each Hound in its own box.
S=/WORK
T=$S/build/lead/disks/tools
export PATH=$T/bin:$T/sbin:$PATH LD_LIBRARY_PATH=$T/lib:$T/lib/x86_64-linux-gnu:$T/usr/lib/x86_64-linux-gnu
mkdir -p $S/look/lead2/mem/empty $S/look/lead2/mem/builds
cd $S/look/lead2/mem/empty || exit 1
date -u +%T > $6
timeout 1500 unshare --mount --pid --fork --kill-child --mount-proc $1 builds-on $S/look/lead2/mem/builds $2 $3 $4 $5 >> $6 2>&1
echo "ended with $?" >> $6
date -u +%T >> $6
