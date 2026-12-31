#!/bin/bash
# gv.sh LOG SEED…: the round of stops in gVisor, on this machine. In there, this machine's disk can only be read, except for gv/volume.
S=/WORK; B=$S/look/lead2; D=$B/gv; LOG=$1; shift
export PATH=$S/blood-sdk:$PATH BLOOD_MUSL_SYSROOT=$S/blood-limits/musl/root BLOOD_CPU=generic
date -u +%T > $LOG
if [ ! -x $D/runsc ]; then
  cd $D && curl -fsSL --retry 3 -o gvisor.tar.bz2 https://storage.googleapis.com/gvisor/releases/release/20261225/x86_64/gvisor.tar.bz2 || exit 1
  sha512sum gvisor.tar.bz2 | grep -q "^$(sed -n 's/^priv const GVISOR_HASH: str = "\(.*\)"/\1/p' $B/cargo/hound/strange/stop.blood) " || { echo "another gVisor" >> $LOG; exit 1; }
  tar -xjf gvisor.tar.bz2
fi
for f in $B/cargo/hound/*.blood; do case $f in *_tests.blood) ;; *) sed -e 's/^\(.*const TEN_MINUTES: i64 = \)600$/\12/' -e 's/^\(.*const HOUR: i64 = \)3600$/\14/' -e 's/^\(.*const WEEK: i64 = \)604800$/\14/' $f > $D/hound/${f##*/};; esac; done
grep -h "const TEN_MINUTES\|const HOUR\|const WEEK" $D/hound/check.blood >> $LOG
cd $D/hound && timeout 110 blood build --target x86_64-unknown-linux-musl --opt z --strip-blame -o $D/quick . >> $LOG 2>&1
for seed in "$@"; do $D/runsc --network=none do -volume $D/volume $B/cargo-out/strange-gv rounds $D $seed gvisor >> $LOG 2>&1; echo "seed $seed ended with $?" >> $LOG; done
date -u +%T >> $LOG
