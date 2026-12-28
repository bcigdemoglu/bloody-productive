#!/bin/bash
# box.sh IMAGE root|user [newer|old-clang|memory|volumes]: a stranger with a fresh clone in a bare image. They type the script, then what it
# says, then the script again, and then step 2 of AGENTS.md. Each line gets a new shell, as harnesses do it. It's red
# unless step 2 is green. `newer`: their own, newer Blood comes first in PATH. `old-clang`: they have all but a new Clang.
# `memory`: /tmp is in memory. `volumes`: it's a volume, on the same disk as another one that comes before it.
set -u
image=$1 who=$2 newer=${3:-} prefix= sum= bad=
s=$(date +%s)
docker pull -q "$image" >/dev/null || { echo "SUMMARY|$image|$who|no such image"; exit 1; }
echo "### $image as $who $newer: pulled in $(($(date +%s) - s)) s, $(docker image inspect -f '{{.Size}}' "$image" | numfmt --to=si), its own user: '$(docker image inspect -f '{{.Config.User}}' "$image")'"
more=()
[ "$newer" != memory ] || more=(--tmpfs /tmp:exec)
[ "$newer" != volumes ] || more=(-v /aaa -v /tmp)
docker run -d --name box "${more[@]}" --entrypoint "" "$image" sleep 100000 >/dev/null
docker exec -u 0 box chmod 1777 /tmp; docker exec box sh -c 'df -PT / /tmp'
git clone -q -b "$GITHUB_REF_NAME" "https://github.com/$GITHUB_REPOSITORY" /tmp/repo
docker exec -u 0 box mkdir -p /work && docker cp -q /tmp/repo box:/work/repo
user=root
if [ "$who" = user ]; then
  user=$(docker exec -u 0 box id -nu 1000 2>/dev/null) || { docker exec -u 0 box useradd -m -u 1000 somebody; user=somebody; }
fi
docker exec -u 0 box chown -R "$user" /work
home=$(docker exec -u 0 box sh -c "grep ^$user: /etc/passwd | cut -d: -f6")
path=$(docker exec -u "$user" box sh -c 'echo $PATH')
[ "$newer" != newer ] || path=$home/.blood/bin:$path
sh_as() { docker exec -u "$1" -e HOME="$([ "$1" = "$user" ] && echo "$home" || echo /root)" -e PATH="$path" -w /work/repo box sh -c "$2"; }
try() { # LABEL COMMAND [LINES [USER]]
  local s; s=$(date +%s%N)
  sh_as "${4:-$user}" "$prefix$2" >/tmp/out 2>&1; code=$?
  local t=$((($(date +%s%N) - s) / 100000000))
  printf '%6d.%d s  exit %-3d %s\n' $((t / 10)) $((t % 10)) $code "$1"
  tail -n "${3:-2}" /tmp/out | cut -c1-500 | sed 's/^/                    | /'
  sum="$sum|$1 $((t / 10)).$((t % 10))$([ $code = 0 ] || echo " FAILED")"
}
must() { try "$@"; [ $code = 0 ] || bad="$bad $1"; }
red() { # Which tests, and why.
  grep -v '^skipped\|^ok \|^$' /tmp/out | cut -c1-300 | head -70 | sed 's/^/          red       | /'
}
echo "--- what's there, for $user"
sh_as "$user" 'grep -h PRETTY /etc/os-release; id; echo "umask $(umask), HOME=$HOME, $(nproc) cores"; echo "PATH=$PATH"
  for p in curl wget tar gzip sha256sum git clang ld.lld gcc strip ps fallocate chattr sudo bash npm cargo; do command -v $p >/dev/null && printf "%s " $p || printf "[no %s] " $p; done; echo
  ls /usr/bin/clang-[0-9]* 2>/dev/null | tr "\n" " "; clang --version 2>/dev/null | head -1; ldd --version 2>&1 | head -1; sudo -n true 2>/dev/null && echo "sudo works without a password"'
type_it() { # What the script says, as printed if that user can do it. Otherwise somebody with the rights types it.
  get=$(sed -n '/^Still missing/,$p' /tmp/out | sed -n '2s/^  //p')
  case $image in
    # What LLVM's own page says, after what our script says.
    ubuntu:22.04) get="$(echo "$get" | sed 's/sudo //g') && curl -fsSL -o /etc/apt/trusted.gpg.d/apt.llvm.org.asc https://apt.llvm.org/llvm-snapshot.gpg.key && echo 'deb https://apt.llvm.org/jammy/ llvm-toolchain-jammy-19 main' > /etc/apt/sources.list.d/llvm.list && apt-get update && apt-get install -y --no-install-recommends clang-19 lld-19" ;;
    # Our script only names what's missing there.
    archlinux:latest) get='pacman -Sy --noconfirm --needed clang git lld musl util-linux && ln -sfn /usr/lib/musl/lib /usr/lib/x86_64-linux-musl' ;;
  esac
  echo "typed: $get"
  if [ "$user" = root ] || sh_as "$user" 'sudo -n true' 2>/dev/null; then must packages "$get" 2; else must packages "$(echo "$get" | sed 's/sudo //g')" 2 root; fi
}
if [ "$newer" = old-clang ]; then
  must before 'apt-get update && apt-get install -y --no-install-recommends ca-certificates curl git clang && clang --version | head -1' 1 root
fi
if [ "$newer" = newer ]; then
  must packages 'apt-get update && apt-get install -y --no-install-recommends ca-certificates curl git musl-dev clang lld' 1 root
  must newer-blood 'curl -fsSLO https://github.com/anomalyco/blood/raw/HEAD/tools/install/install.sh && sh install.sh; rm install.sh; blood --version; ls -la ~/.blood/bin' 6
  try newer-refuses 'cd hound && blood check' 4
fi
try setup1 'sh .github/install-blood.sh' 8
if [ $code != 0 ] || grep -q '^Still missing' /tmp/out; then
  case $image in alpine* | amazonlinux* | rocky*) echo "SUMMARY|$image|$who|$(uname -m)$sum"; exit ;; esac
  type_it
  must setup2 'sh .github/install-blood.sh' 8
fi
line=$(sed -n 's/^  \(export PATH=.*\)/\1/p' /tmp/out)
once=$(sed -n 's/^  \(sudo mkdir .*\)/\1/p' /tmp/out)
must setup3 'sh .github/install-blood.sh' 8
if [ -n "$once" ] && sh_as "$user" 'sudo -n true' 2>/dev/null; then must once "$once"; must setup4 'sh .github/install-blood.sh' 2; fi
echo "--- plain blood in the next shell"
for shell in "sh -c" "bash -c" "bash -lc" "bash -ic"; do printf '%10s: ' "$shell"; docker exec -u "$user" -e HOME="$home" -e PATH="$path" -w /work/repo box $shell 'blood --version' 2>&1 | tail -1 | cut -c1-120; done
if ! sh_as "$user" 'blood --version 2>/dev/null | grep -q "blood 0.0.22 "'; then prefix="$line; "; echo "so from here on, each line starts with: $line"; fi
docker network disconnect bridge box
try offline 'curl -sS -m 5 https://github.com' 1
must check-hound 'blood run .github/steps.blood -- check hound' 4
[ $code = 0 ] || red
grep '^Left out' /tmp/out
must build 'blood run .github/steps.blood -- build hound out/hound' 3
must hound 'out/hound --help | head -1'
must own-build 'cd hound && blood build -o ../out/hound-own'
must check-rest 'blood run .github/steps.blood -- check .github hound/strange hound/eval hound/race hound/trials' 3
for again in 2 3; do try "check-hound-$again" 'blood run .github/steps.blood -- check hound' 1; [ $code = 0 ] || red; done
sh_as "$user" 'du -sh ~/.cache/blood ~/.local /usr/local/share/blood-* .git hound/.blood 2>/dev/null; git status --short 2>&1 | head -5; ls -la $(command -v blood) 2>/dev/null; cat $(command -v blood) | head -c 300 | grep -a "^export\|^exec\|^#!"'
docker exec -u 0 box sh -c 'du -shx / 2>/dev/null' | sed 's/^/in all: /'
echo "SUMMARY|$image|$who|$(uname -m)$sum"
[ -z "$bad" ] || { echo "RED:$bad"; exit 1; }
