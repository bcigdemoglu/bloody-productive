#!/bin/bash
# strange-go.sh HOUND LOG STRANGE [WORDS]: runs the strange machines of the program STRANGE (in cargo-out) here, each in its own box.
S=/WORK
T=$S/build/lead/disks/tools
export PATH=$T/bin:$T/sbin:$PATH LD_LIBRARY_PATH=$T/lib:$T/lib/x86_64-linux-gnu:$T/usr/lib/x86_64-linux-gnu
mkdir -p $S/look/lead2/mem/empty
cd $S/look/lead2/mem/empty || exit 1
date -u +%T > $2
timeout 1500 $S/look/lead2/cargo-out/$3 $1 "${@:4}" >> $2 2>&1
echo "ended with $?" >> $2
date -u +%T >> $2
