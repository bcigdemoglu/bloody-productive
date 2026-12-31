#!/bin/bash
# Builds Hound and the strange machines of the worktree "cargo" as static files.
S=/WORK
export PATH=$S/blood-sdk:$PATH BLOOD_MUSL_SYSROOT=$S/blood-limits/musl/root BLOOD_CPU=generic
mkdir -p $S/look/lead2/cargo-out
cd $S/look/lead2/${TREE:-cargo}/$1 || exit 1
timeout 110 blood build --target x86_64-unknown-linux-musl --opt z --strip-blame -o $S/look/lead2/cargo-out/$2 . 2>&1 | grep -v "^ok" | head -5
ls -l $S/look/lead2/cargo-out/$2 | cut -c24-
