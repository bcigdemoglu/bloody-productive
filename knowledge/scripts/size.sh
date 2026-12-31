#!/bin/bash
# size.sh NAME: build the work tree statically as mem/NAME, and say how big it is, also packed.
S=/WORK; export PATH=$S/blood-sdk:$PATH; cd $S/look/lead2/tree/hound || exit 1
BLOOD_MUSL_SYSROOT=$S/blood-limits/musl/root BLOOD_CPU=generic timeout 110 blood build --target x86_64-unknown-linux-musl --opt z --strip-blame -o $S/look/lead2/mem/$1 . 2>&1 | tail -1 | cut -c1-60
echo "$1: $(stat -c %s $S/look/lead2/mem/$1) bytes, packed $(gzip -9 -n < $S/look/lead2/mem/$1 | wc -c) (new21: $(stat -c %s $S/look/lead2/mem/new21), $(gzip -9 -n < $S/look/lead2/mem/new21 | wc -c))"
