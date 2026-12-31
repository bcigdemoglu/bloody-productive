#!/bin/bash
# Waits until the final round of 0.3.0 is through, merges pull request 77, and follows the release.
B=/WORK/lead; R=repos/bcigdemoglu/bloody-productive; SHA=$1
for n in $(seq 1 400); do
    grep -q RED $B/logs/final030 && { echo "RED"; tail -5 $B/logs/final030; exit 1; }
    grep -q THROUGH $B/logs/final030 && break
    sleep 20
done
for r in 52890432648 52890429072 52890410947 52890410855; do c=$(gh api $R/actions/runs/$r --jq .conclusion); echo "$r $c"; [ "$c" = success ] || exit 1; done
[ "$(gh api "$R/pulls/77/comments?per_page=100" --jq length)" = 0 ] || { echo "somebody has said something in 77"; exit 1; }
out=$(bash $B/merge-when-green.sh 77 $SHA "Hound 0.3.0" $B/merge030.txt) || { echo "$out"; exit 1; }
echo "$out"; M=$(echo "$out" | tail -1 | cut -f2)
for n in $(seq 1 30); do ID=$(gh api "$R/actions/workflows/hound-release.yml/runs?head_sha=$M&per_page=1" --jq '.workflow_runs[0].id // empty'); [ -n "$ID" ] && break; sleep 10; done
echo "merged as $M, release run $ID"
bash $B/after-merge030.sh $ID
