#!/bin/bash
# mac.sh: the same on a Mac of GitHub's, once as our workflows do it, and then in the ways of strangers.
set -u
sum=
try() { # LABEL COMMAND [LINES]
  local s; s=$(python3 -c 'import time; print(int(time.time()*10))')
  bash -c "$2" >/tmp/out 2>&1; code=$?
  local t=$(($(python3 -c 'import time; print(int(time.time()*10))') - s))
  printf '%6d.%d s  exit %-3d %s\n' $((t / 10)) $((t % 10)) $code "$1"
  tail -n "${3:-2}" /tmp/out | cut -c1-360 | sed 's/^/                    | /'
  sum="$sum|$1 $((t / 10)).$((t % 10))$([ $code = 0 ] || echo " FAILED")"
}
sw_vers | tr '\n' ' '; uname -sm; id -un; echo "PATH=$PATH"; xcode-select -p; clang --version | head -1; ls -ld /usr/local/bin /opt/homebrew/bin ~/.local/bin ~/bin 2>&1; for p in sha256sum shasum curl tar git; do echo "$p: $(command -v $p)"; done
try setup1 'sh .github/install-blood.sh' 8
echo "GITHUB_PATH got: $(cat "$GITHUB_PATH")"
try setup2 'sh .github/install-blood.sh' 4
try next-shell 'command -v blood; blood --version'
off='(version 1)(allow default)(deny network*)'
try offline "sandbox-exec -p '$off' curl -sS -m 5 https://github.com" 1
try check-hound "sandbox-exec -p '$off' blood run .github/steps.blood -- check hound" 3
try build "sandbox-exec -p '$off' blood run .github/steps.blood -- build hound out/hound" 3
try own-build "cd hound && blood build -o ../out/hound-own"
try own-build-dev "cd hound && blood build --dev -o ../out/hound-dev"
try check-rest "sandbox-exec -p '$off' blood run .github/steps.blood -- check .github hound/strange hound/eval hound/race hound/trials" 3
echo "--- a stranger with a plain PATH"; h=$(mktemp -d); bare="env -i HOME=$h PATH=/usr/bin:/bin:/usr/sbin:/sbin"
try bare "$bare sh .github/install-blood.sh" 6
try bare-next "$bare zsh -lc 'command -v blood; blood --version'"; ls -la "$h/.local/bin"
echo "--- a stranger with Homebrew's PATH"; h=$(mktemp -d)
rm -f /opt/homebrew/bin/blood; try brew "env -i HOME=$h PATH=/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin sh .github/install-blood.sh" 6; ls -la /opt/homebrew/bin/blood
echo "--- an Intel shell"; h=$(mktemp -d)
try intel "arch -x86_64 /bin/sh -c 'uname -m; env -i HOME=$h PATH=/usr/bin:/bin sh .github/install-blood.sh'" 6
echo "--- root"; try root "sudo env -i HOME=/var/root PATH=/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin sh .github/install-blood.sh" 6; ls -la /usr/local/bin/blood /usr/local/share | grep blood
echo "--- without Apple's tools"; h=$(mktemp -d)
for x in /Library/Developer/CommandLineTools /Applications/Xcode*.app; do sudo mv "$x" "$x.off"; done; sudo xcode-select --reset
try bare-no-tools "env -i HOME=$h PATH=/usr/bin:/bin:/usr/sbin:/sbin sh .github/install-blood.sh" 8
echo "SUMMARY|$(sw_vers -productVersion)|mac|$(uname -m)$sum"
