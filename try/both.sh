cp ../../try/timed /tmp/timed; chmod 755 /tmp/timed
for hound in new old new; do
  start=$(date +%s); ../../out/trials ../../out/$hound > /tmp/said 2>&1; echo "== $hound: exit $?, $(($(date +%s) - start)) s in all"; cat /tmp/took; : > /tmp/took; grep "Hound failed\|unfair\|broke" /tmp/said | head -3 | cut -c1-200
done
