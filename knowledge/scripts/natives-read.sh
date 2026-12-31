# natives-read.sh RUN DIR: fetches the logs of the finished jobs and shows every package that didn't come back at the first try.
R=repos/bcigdemoglu/bloody-productive; D=$2; mkdir -p $D
gh api "$R/actions/runs/$1/jobs?per_page=40" --jq '.jobs[] | select(.status=="completed") | "\(.id)|\(.name)"' | tr ' ' '_' | while IFS='|' read id name; do
  [ -s $D/$name.txt ] || gh api $R/actions/jobs/$id/logs 2>/dev/null | cut -c30- > $D/$name.txt
done
cat $D/*.txt | grep "^| with-" | sort -u > $D/all.table
echo "$(ls $D/*.txt | wc -l) jobs, $(wc -l < $D/all.table) rows"
echo "-- not back where it was:"; awk -F'|' '$5 !~ /^ yes $/' $D/all.table
echo "-- with CMake, after a move:"; awk -F'|' '$3+0 > 0 {print $7}' $D/all.table | sort | uniq -c
echo "-- without CMake, after a move:"; awk -F'|' '$3+0 == 0 {print $7}' $D/all.table | sort | uniq -c
echo "-- without CMake, not back at the first try:"; awk -F'|' '$3+0 == 0 && $7 !~ /^ yes $/' $D/all.table
echo "-- with CMake, back at the first try or never:"; awk -F'|' '$3+0 > 0 && $7 !~ /try/' $D/all.table
