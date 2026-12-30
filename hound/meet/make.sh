# Compiles the test with the newest Go there is.
set -e
go=$(ls -d "$RUNNER_TOOL_CACHE"/go/*/*/bin/go | sort -V | tail -1)
cd hound/meet && "$go" version && "$go" build -o ../../out/meet .
