#!/bin/bash
# least.sh IMAGE: which packages does each step need? Each round gets a fresh copy and an empty cache.
set -u
image=$1
docker pull -q "$image" >/dev/null; docker run -d --name box --entrypoint "" "$image" sleep 100000 >/dev/null
git clone -q -b "$GITHUB_REF_NAME" "https://github.com/$GITHUB_REPOSITORY" /tmp/repo
docker exec box mkdir -p /work && docker cp -q /tmp/repo box:/work/clean
case $image in fedora*) add="dnf -q -y install --setopt=install_weak_deps=False" sets="tar@clang@lld@git@musl-libc-static" ;; *) docker exec box apt-get -qq update; add="apt-get -qq -y install --no-install-recommends" sets="ca-certificates curl@clang@lld@git@musl-dev" ;; esac
n=0; IFS=@
for set in $sets; do
  unset IFS; n=$((n + 1)); s=$(date +%s)
  docker exec -e DEBIAN_FRONTEND=noninteractive box sh -c "$add $set" >/tmp/add 2>&1 || tail -3 /tmp/add
  echo "=== with $set, too ($(($(date +%s) - s)) s, $(docker exec box sh -c 'du -shx / 2>/dev/null | cut -f1') on disk)"
  docker exec box sh -c "cp -r /work/clean /work/r$n; mkdir /home/r$n"
  for line in 'sh .github/install-blood.sh | grep -A1 "Still missing"' 'cd hound && blood check' 'cd hound && blood lint' 'blood run .github/steps.blood -- check hound' 'blood run .github/steps.blood -- build hound out/hound' 'cd hound && blood build -o ../out/own' 'blood run .github/steps.blood -- check hound/eval'; do
    s=$(date +%s); docker exec -e HOME=/home/r$n -w /work/r$n box sh -c "$line" >/tmp/out 2>&1; code=$?
    printf '%4d s  exit %-3d %s\n' $(($(date +%s) - s)) $code "$line"; [ $code = 0 ] && [ "${line#sh}" = "$line" ] || tail -n 3 /tmp/out | cut -c1-300 | sed 's/^/                | /'
  done; IFS=@
done
