#!/bin/bash
# all.sh RUN…: until all these runs are through (three hours at most). Ends early if a job is red. Jobs that GitHub cancelled because no Mac was free start again.
R=repos/bcigdemoglu/bloody-productive
for i in $(seq 1 360); do
  open=0; text=""
  for r in "$@"; do
    s=$(gh api "$R/actions/runs/$r" --jq '.status' 2>/dev/null); [ "$s" = completed ] || open=1
    jobs=$(gh api "$R/actions/runs/$r/jobs?per_page=100" --jq '.jobs[]|"\(.conclusion) \(.name) \(.id)"' 2>/dev/null)
    red=$(echo "$jobs" | grep '^failure\|^timed_out\|^startup_failure'); [ -n "$red" ] && { echo "RED $(date -u +%H:%M) $r: $red"; exit 1; }
    if [ "$s" = completed ] && echo "$jobs" | grep -q '^cancelled'; then text="$text again $r: $(echo "$jobs" | grep '^cancelled' | cut -d' ' -f2- | tr '\n' ';')"; gh api -X POST "$R/actions/runs/$r/rerun-failed-jobs" >/dev/null 2>&1; open=1; echo "$(date -u +%H:%M)$text"; sleep 40; fi
  done
  [ $open = 0 ] && { echo "THROUGH $(date -u +%H:%M)"; for r in "$@"; do echo "$r: $(gh api "$R/actions/runs/$r/jobs?per_page=100" --jq '[.jobs[].conclusion]|group_by(.)|map("\(length) \(.[0])")|join(", ")')"; done; exit 0; }
  sleep 30
done
echo "still not through after three hours"; exit 1
