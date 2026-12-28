#!/bin/bash
# mac.sh: the same on a Mac of GitHub's, once as our workflows do it, and then in the ways of strangers. It's red
# unless step 2 is green.
set -u
sum= bad=
now() { python3 -c 'import time; print(int(time.time()*10))'; }
try() { # LABEL COMMAND [LINES]
  local s; s=$(now)
  bash -c "$2" >/tmp/out 2>&1; code=$?
  local t=$(($(now) - s))
  printf '%6d.%d s  exit %-3d %s\n' $((t / 10)) $((t % 10)) $code "$1"
  tail -n "${3:-2}" /tmp/out | cut -c1-500 | sed 's/^/                    | /'
  sum="$sum|$1 $((t / 10)).$((t % 10))$([ $code = 0 ] || echo " FAILED")"
}
must() { try "$@"; [ $code = 0 ] || bad="$bad $1"; }
red() { grep -v '^skipped\|^ok \|^$' /tmp/out | cut -c1-300 | head -70 | sed 's/^/          red       | /'; }
sw_vers | tr '\n' ' '; uname -sm; id -un; echo "PATH=$PATH"; xcode-select -p; clang --version | head -1; ls /opt/homebrew/bin | grep '^clang' | tr '\n' ' '
must setup1 'sh .github/install-blood.sh' 8
echo "GITHUB_PATH got: $(cat "$GITHUB_PATH")"
must setup2 'sh .github/install-blood.sh' 4
must next-shell 'command -v blood; blood --version'
must check-hound "blood run .github/steps.blood -- check hound" 3
[ $code = 0 ] || red
off='(version 1)(allow default)(deny network*)'
try offline "sandbox-exec -p '$off' curl -sS -m 5 https://github.com" 1
must build "sandbox-exec -p '$off' blood run .github/steps.blood -- build hound out/hound" 3
must own-build "cd hound && blood build -o ../out/hound-own"
must check-rest "sandbox-exec -p '$off' blood run .github/steps.blood -- check .github hound/strange hound/eval hound/race hound/trials" 3
must check-hound-offline "sandbox-exec -p '$off' blood run .github/steps.blood -- check hound" 3
[ $code = 0 ] || red
echo "--- the folders of the tests on a disk of its own, in memory"
ram=$(hdiutil attach -nomount ram://4194304 | tr -d " \t"); diskutil eraseDisk APFS ram "$ram" | tail -1; df -k / "$TMPDIR" /Volumes/ram; mkdir /Volumes/ram/tmp
must check-hound-ram "TMPDIR=/Volumes/ram/tmp blood run .github/steps.blood -- check hound" 3
[ $code = 0 ] || red
echo "--- a stranger with a plain PATH"; h=$(mktemp -d); bare="env -i HOME=$h PATH=/usr/bin:/bin:/usr/sbin:/sbin"
must bare "$bare sh .github/install-blood.sh" 8
line=$(sed -n 's/^  \(export PATH=.*\)/\1/p' /tmp/out) once=$(sed -n 's/^  \(sudo mkdir .*\)/\1/p' /tmp/out)
try bare-next "$bare zsh -lc 'command -v blood; blood --version'"
must bare-line "$bare zsh -c '$line; command -v blood; blood --version'"
must once "$once"; ls -la /usr/local/bin/blood "$h/.local/bin"
must once-next "$bare zsh -lc 'command -v blood; blood --version; sh .github/install-blood.sh'" 4
sudo rm -f /usr/local/bin/blood
echo "--- a stranger with Homebrew's PATH"; h=$(mktemp -d)
rm -f /opt/homebrew/bin/blood; must brew "env -i HOME=$h PATH=/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin sh .github/install-blood.sh" 6; ls -la /opt/homebrew/bin/blood
echo "--- an Intel shell without /usr/sbin"; h=$(mktemp -d)
try intel "arch -x86_64 /bin/sh -c 'uname -m; env -i HOME=$h PATH=/usr/bin:/bin sh .github/install-blood.sh'" 9
line=$(sed -n 's/.*so type: //p' /tmp/out)
must intel-typed "arch -x86_64 /bin/sh -c 'uname -m; env -i HOME=$h PATH=/usr/bin:/bin $line'" 9
echo "--- root"; must root "sudo env -i HOME=/var/root PATH=/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin sh .github/install-blood.sh" 6; ls -la /usr/local/bin/blood /usr/local/share | grep blood
echo "--- without Apple's tools"; h=$(mktemp -d)
for x in /Library/Developer/CommandLineTools /Applications/Xcode*.app; do sudo mv "$x" "$x.off"; done; sudo xcode-select --reset
try bare-no-tools "env -i HOME=$h PATH=/usr/bin:/bin:/usr/sbin:/sbin sh .github/install-blood.sh" 8
echo "SUMMARY|$(sw_vers -productVersion)|mac|$(uname -m)$sum"
[ -z "$bad" ] || { echo "RED:$bad"; exit 1; }
