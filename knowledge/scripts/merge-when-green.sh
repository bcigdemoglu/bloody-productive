#!/bin/bash
# merge-when-green.sh NUMBER SHA TITLE MESSAGE-FILE: merges once every check of that commit is green, at least eight of our own among them, else says which isn't. Only CodeRabbit may skip.
R=repos/bcigdemoglu/bloody-productive
for i in $(seq 1 110); do
  S=$(gh api "$R/commits/$2/check-runs?per_page=100" --jq '[([.check_runs[]|select(.app.slug=="github-actions" and .conclusion=="success")]|length),([.check_runs[]|select(.status!="completed")]|length),([.check_runs[]|select(.status=="completed" and .conclusion!="success" and ((.name=="CodeRabbit" and .conclusion=="skipped")|not))|.name]|join("; "))]|@tsv' 2>/dev/null) || { sleep 20; continue; }
  T=$(echo "$S" | cut -f1); W=$(echo "$S" | cut -f2); B=$(echo "$S" | cut -f3)
  [ -n "$B" ] && { echo "not green: $B"; exit 1; }
  [ "${T:-0}" -ge 8 ] && [ "$W" = 0 ] && { echo "$T of our own green"; gh api -X PUT "$R/pulls/$1/merge" -f merge_method=merge -f sha="$2" -f commit_title="$3" -F commit_message=@"$4" --jq '[.merged,.sha]|@tsv'; exit; }
  sleep 20
done
echo "still not done"; exit 1
