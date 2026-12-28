#!/bin/bash
# codex.sh: what's odd about OpenAI's image, and what Blood needs there.
set -u
image=ghcr.io/openai/codex-universal:latest
s=$(date +%s); docker pull -q $image >/dev/null; echo "pulled in $(($(date +%s) - s)) s"
docker run -d --name box --entrypoint "" $image sleep 100000 >/dev/null
git clone -q -b "$GITHUB_REF_NAME" "https://github.com/$GITHUB_REPOSITORY" /tmp/repo
docker exec box mkdir -p /work && docker cp -q /tmp/repo box:/work/repo
in_box() { docker exec -w /work/repo box bash -c "$1" 2>&1 | cut -c1-300 | tail -n "${2:-30}"; }
echo "=== compilers"
in_box 'ls -la /root/.swiftly/bin 2>/dev/null | grep -i "clang\|lld\|total"; ls -la /usr/bin/*clang* /usr/bin/*lld* 2>/dev/null; ls -d /usr/lib/llvm-*; for c in clang clang-17 clang-18 clang-19 clang-20 clang-21 clang-22; do printf "%s: " $c; command -v $c || echo -; $c --version 2>&1 | head -2; done' 60
echo "=== its entrypoint"; in_box 'cat /opt/entrypoint.sh; env | grep -v "^_=" | sort | cut -c1-150' 80
echo "=== setup"; in_box 'sh .github/install-blood.sh' 8; in_box 'apt-get update >/dev/null 2>&1; time apt-get install -y musl-dev procps >/dev/null 2>&1; ps --version; command -v fallocate chattr'
docker network disconnect bridge box
for cc in "" "BLOOD_CC=clang" "BLOOD_CC=clang-20" "BLOOD_CC=/usr/bin/clang-20"; do
  echo "=== with '$cc'"
  in_box "rm -rf ~/.cache/blood; export $cc; time blood run .github/steps.blood -- check .github" 8
  in_box "export $cc; time blood run .github/steps.blood -- build hound out/hound; out/hound --help | head -1" 9
done
in_box "export BLOOD_CC=clang-20; time blood run .github/steps.blood -- check hound" 8
in_box "export BLOOD_CC=clang-20; cd hound; blood test --timeout 90 | grep -A3 '^hound\.' | cut -c1-300" 20
echo "=== as an ordinary user"
docker network connect bridge box
docker exec -u 0 box chown -R 1000 /work
docker exec -u 1000 -e HOME=/home/ubuntu -w /work/repo box bash -c 'id; ls -ld /home/ubuntu; sudo -n true && echo "sudo works"; git config --global --add safe.directory /work/repo; sh .github/install-blood.sh; export PATH="$HOME/.local/bin:$PATH"; time blood run .github/steps.blood -- check hound' 2>&1 | cut -c1-300 | tail -30
