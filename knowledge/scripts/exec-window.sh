#!/bin/bash
# How often is a program's command line empty right when the test stops waiting, on a busy machine?
cd "$(mktemp -d)" || exit 1
for i in $(seq 24); do timeout 50 bash -c 'while :; do :; done' & done
end=$((SECONDS + 45)); n=0; empty=0; still=0
while [ $SECONDS -lt $end ]; do
    n=$((n + 1))
    (exec bash -c 'read -t 5' x --folder=/some/where) > /dev/null 2>&1 < /dev/null & p=$!
    while grep -aq 'exec-window' /proc/$p/cmdline 2> /dev/null; do :; done
    a=$(tr '\0' ' ' < /proc/$p/cmdline 2> /dev/null)
    if [ -z "$a" ] && kill -0 $p 2> /dev/null; then
        empty=$((empty + 1)); sleep 0.01
        b=$(tr '\0' ' ' < /proc/$p/cmdline 2> /dev/null); [ -n "$b" ] || still=$((still + 1))
    fi
    kill -9 $p 2> /dev/null
done 2> /dev/null
echo "$n starts, $empty with an empty line at first, $still still empty 10 ms later"
