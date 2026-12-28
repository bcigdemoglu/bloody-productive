#!/bin/bash
# box.sh IMAGE root|user: a stranger with a fresh clone in a bare image. Each line gets a new shell, as harnesses do
# it, and after the setup the network is gone.
set -u
image=$1 who=$2 prefix= sum=
s=$(date +%s)
docker pull -q "$image" >/dev/null || { echo "SUMMARY|$image|$who|no such image"; exit 1; }
echo "### $image as $who: pulled in $(($(date +%s) - s)) s, $(docker image inspect -f '{{.Size}}' "$image" | numfmt --to=si), its own user: '$(docker image inspect -f '{{.Config.User}}' "$image")'"
docker run -d --name box --entrypoint "" "$image" sleep 100000 >/dev/null
git clone -q -b "$GITHUB_REF_NAME" "https://github.com/$GITHUB_REPOSITORY" /tmp/repo
docker exec -u 0 box mkdir -p /work && docker cp -q /tmp/repo box:/work/repo
user=root
if [ "$who" = user ]; then
  user=$(docker exec -u 0 box id -nu 1000 2>/dev/null) || { docker exec -u 0 box useradd -m -u 1000 somebody; user=somebody; }
fi
docker exec -u 0 box chown -R "$user" /work
sh_as() { docker exec -u "$1" -w /work/repo box sh -c "$2"; }
try() { # LABEL COMMAND [LINES [USER]]
  local s; s=$(date +%s%N)
  sh_as "${4:-$user}" "$prefix$2" >/tmp/out 2>&1; code=$?
  local t=$((($(date +%s%N) - s) / 100000000))
  printf '%6d.%d s  exit %-3d %s\n' $((t / 10)) $((t % 10)) $code "$1"
  tail -n "${3:-2}" /tmp/out | cut -c1-360 | sed 's/^/                    | /'
  sum="$sum|$1 $((t / 10)).$((t % 10))$([ $code = 0 ] || echo " FAILED")"
}
echo "--- what's there, for $user"
sh_as "$user" 'grep -h PRETTY /etc/os-release; id; echo "umask $(umask), HOME=$HOME, $(nproc) cores"; echo "PATH=$PATH"
  for p in curl wget tar gzip sha256sum shasum git clang ld.lld gcc strip sudo bash npm cargo; do command -v $p >/dev/null && printf "%s " $p || printf "[no %s] " $p; done; echo
  ls /usr/bin/clang-[0-9]* /usr/lib/llvm*/bin/clang 2>/dev/null | tr "\n" " "; clang --version 2>/dev/null | head -1; ldd --version 2>&1 | head -1; sudo -n true 2>/dev/null && echo "sudo works without a password"'
try setup1 'sh .github/install-blood.sh' 8
get=$(grep -A1 '^Still missing' /tmp/out | tail -1 | sed 's/^  //')
case $get in your*) echo "$get"; get= ;; esac
if [ -n "$get" ]; then
  # As printed if that user can do it, otherwise somebody with the rights types it without the `sudo`.
  if sh_as "$user" 'sudo -n true' 2>/dev/null || [ $user = root ]; then try packages "$get" 2; else try packages "$(echo "$get" | sed 's/sudo //g')" 2 root; fi
  try setup2 'sh .github/install-blood.sh' 6
fi
line=$(grep '^  export PATH' /tmp/out | sed 's/^  //')
try setup3 'sh .github/install-blood.sh' 4
echo "--- plain blood in the next shell"
for shell in "sh -c" "bash -c" "bash -lc" "bash -ic"; do printf '%10s: ' "$shell"; docker exec -u "$user" -w /work/repo box $shell 'blood --version' 2>&1 | tail -1 | cut -c1-120; done
sh_as "$user" 'command -v blood >/dev/null' || { prefix="$line; "; echo "so from here on, each line starts with: $line"; }
docker network disconnect bridge box
try offline 'curl -sS -m 5 https://github.com' 1
if [ "$who" = root ]; then
  try check-hound 'blood run .github/steps.blood -- check hound' 3
  try build 'blood run .github/steps.blood -- build hound out/hound' 3
else
  try blood-check 'cd hound && blood check'
  try blood-lint 'cd hound && blood lint'
  try blood-test 'cd hound && blood test --timeout 90'
  try build 'blood run .github/steps.blood -- build hound out/hound' 3
  try check-hound 'blood run .github/steps.blood -- check hound' 3
fi
try hound 'out/hound --help | head -1'
try own-build 'cd hound && blood build -o ../out/hound-own'
try own-build-dev 'cd hound && blood build --dev -o ../out/hound-dev'
try own-hound 'out/hound-own --help | head -1'
try check-rest 'blood run .github/steps.blood -- check .github hound/strange hound/eval hound/race hound/trials' 3
sh_as "$user" 'du -sh ~/.cache/blood ~/.local /usr/local/share/blood-* .git hound/.blood 2>/dev/null; git status --short 2>&1 | head -5'
echo "SUMMARY|$image|$who|$(uname -m)$sum"
