#!/bin/bash
# again-here.sh WHAT HOUND MINUTES BOXES LOG: the counting test here, each Hound in its own box
S=/WORK
T=$S/build/lead/disks/tools
export PATH=$T/bin:$T/sbin:$PATH LD_LIBRARY_PATH=$T/lib:$T/lib/x86_64-linux-gnu:$T/usr/lib/x86_64-linux-gnu
date -u +%T > $5
timeout 3000 unshare --mount bash $S/look/lead2/again/hound/again/again.sh $1 $2 $3 $4 >> $5 2>&1
echo "ended with $?" >> $5
date -u +%T >> $5
