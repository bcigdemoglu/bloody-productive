# Puts two versions of Go where GitHub's machines have theirs, if this one has none. That's so on its Macs.
set -e
all=$RUNNER_TOOL_CACHE/go
ls "$all" 2> /dev/null && exit
while read -r version hash; do
    mkdir -p "$all/$version"
    curl -fsSL --retry 3 -o go.tar.gz "https://go.dev/dl/go$version.darwin-arm64.tar.gz"
    echo "$hash  go.tar.gz" | shasum -a 256 -c
    tar -xzf go.tar.gz -C "$all/$version" && mv "$all/$version/go" "$all/$version/arm64"
done <<END
1.27.5 fc3e42ad253316ca380b8c79650e5949a2070035240bcba14020400eef19d2b0
1.26.12 8b4ad658d0e26c675a8ea1577dd19720e0abaa71d1b74745fb780e271889674d
END
ls "$all"
