#!/bin/sh
# Installs Blood on a GitHub runner, after checking the download against the hash written here.
# The version has to match `toolchain` in package.blood.
set -eu
version=0.0.22
case "$(uname -sm)" in
  "Linux x86_64") build=linux-x86_64 hash=f2189452575967f00d754e8a9c67dc6a915f9d8e8110b65514dcf52547e20b7b ;;
  "Linux aarch64") build=linux-arm64 hash=2a40114ff137097ea3910351f8859762712af567d5d4387ccf92ed15071da468 ;;
  "Darwin arm64") build=macos-arm64 hash=c25990eff1787df0a1be04a66173f5f46c32d0c9c90766ec3b28a70d6f17d5c4 ;;
  *) echo "There is no Blood build for $(uname -sm)." >&2; exit 1 ;;
esac
# Outside the checkout, because Blood would compile its own example files along with ours.
cd "$RUNNER_TEMP"
file=blood-$version-$build.tar.gz
curl -fsSLO --retry 3 "https://github.com/anomalyco/blood/releases/download/v$version/$file"
echo "$hash  $file" | shasum -a 256 -c -
mkdir blood
tar -xzf "$file" -C blood
echo "$RUNNER_TEMP/blood" >> "$GITHUB_PATH"
