#!/bin/bash
# after-merge75.sh RUN: waits for the release run, then for npm, then starts Homebrew's own update and waits for that.
R=repos/bcigdemoglu/bloody-productive; T=repos/bloody-productive/homebrew-tap
# If GitHub had no Mac for it, the job never started, and starts again here, at most six times.
end=$((SECONDS + 6300)); again=0
while [ $SECONDS -lt $end ]; do
    s=$(gh api $R/actions/runs/$1 --jq '"\(.status) \(.conclusion)"' 2> /dev/null)
    case "$s" in
        "completed success") break ;;
        completed*)
            jobs=$(gh api "$R/actions/runs/$1/jobs?per_page=40" --jq '.jobs[] | select(.conclusion != "success" and .conclusion != "skipped") | "\(.id) \(.steps | length)"')
            if echo "$jobs" | grep -qv ' 0$' || [ $again = 6 ]; then break; fi
            again=$((again + 1)); echo "$(date -u +%T) no machine, start again ($again)"; gh api -X POST $R/actions/runs/$1/rerun-failed-jobs > /dev/null; sleep 40 ;;
    esac
    sleep 20
done
echo "$(date -u +%T) release run: $s"; gh api "$R/actions/runs/$1/jobs?per_page=40" --jq '.jobs[] | "  \(.name): \(.conclusion) \(.completed_at)"'
gh api $R/releases/tags/hound-v0.3.0 --jq '"release \(.name), draft \(.draft), published \(.published_at), at \(.target_commitish)", (.assets[] | "  \(.name) \(.size) \(.digest)")'
for n in {1..40}; do v=$(curl -s https://registry.npmjs.org/@bloody-productive%2fhound/0.3.0 | python3 -I -c 'import json,sys; d=json.load(sys.stdin); print(d.get("version") if isinstance(d, dict) else d, (d.get("dist") or {}).get("fileCount"), (d.get("dist") or {}).get("attestations", {}).get("provenance", {}).get("predicateType"), (d.get("_npmUser") or {}).get("name"))' 2> /dev/null); case "$v" in 0.3.0*) break ;; esac; sleep 15; done
echo "$(date -u +%T) npm: $v"; curl -s https://registry.npmjs.org/-/package/@bloody-productive%2fhound/dist-tags; echo
case "$s" in *success) ;; *) exit 1 ;; esac
gh api -X POST $T/actions/workflows/new-version.yml/dispatches -f ref=main; sleep 30
for n in {1..30}; do h=$(gh api $T/contents/hound.rb --jq .content | base64 -d | grep -m1 -o 'hound-v[0-9.]*[0-9]'); [ "$h" = hound-v0.3.0 ] && break; sleep 15; done
echo "$(date -u +%T) Homebrew's tap: $h"; gh api "$T/commits?per_page=1" --jq '.[0] | "\(.sha[:7]) \(.commit.message | split("\n")[0]) \(.commit.committer.date)"'
