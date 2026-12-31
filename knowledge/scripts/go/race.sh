#!/bin/bash
# Lets Go build again and again while somebody deletes what Go hasn't used for a day. Before each build, everything is a day old.
#   race.sh SECONDS WHAT      WHAT is "old" (only what's old goes) or "all" (everything goes, like go clean -cache)
cd "$(dirname "$0")/app" || exit 2
export GOCACHE=$PWD/../cache GOFLAGS=-mod=mod GOPROXY=off PATH=/usr/local/go/bin:$PATH
end=$((SECONDS + $1)) n=0 red=0
(while :; do if [ $2 = old ]; then find $GOCACHE -mindepth 2 -type f -not -path "$GOCACHE/fuzz/*" -mmin +1500 -delete; else find $GOCACHE -mindepth 2 -type f -not -path "$GOCACHE/fuzz/*" -delete; fi 2> /dev/null; done) & w=$!
while [ $SECONDS -lt $end ]; do
    n=$((n + 1)); echo "// $n" >> main.go
    find $GOCACHE -mindepth 2 -type f -exec touch -c -d '30 hours ago' {} + 2> /dev/null
    if ! out=$(go build ./... 2>&1 && go vet ./... 2>&1); then red=$((red + 1)); [ $red -gt 3 ] || echo "$out" | head -4 | cut -c1-220; fi
done
kill $w; wait $w 2> /dev/null
echo "$2: $n builds, $red failed"
