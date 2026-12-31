#!/bin/bash
# pair4.sh FROM TO: run these random projects through new3/hound (0.1.1) and wide/hound (Cargo's branch), at the same time.
L=/WORK/lead; export PATH=/WORK/blood-sdk:$PATH
echo "$1 $2" > $L/random/range
sed 's/"VERSION"/"old"/' $L/random/random_tests.blood > $L/new3/hound/random_tests.blood; sed 's/"VERSION"/"new"/' $L/random/random_tests.blood > $L/wide/hound/random_tests.blood
for d in new3/hound wide/hound; do (cd $L/$d; BLOOD_NO_VERDICT_CACHE=1 nice -n 5 timeout 1500 blood test --timeout 1400 -k "random" 2>&1 | grep -E '^"|assert|trap|timeout|listed=|rejected|error' | cut -c1-200) & done; wait
date -u +%T
