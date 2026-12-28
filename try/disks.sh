#!/bin/bash
# disks.sh: step 2 with the folders of the tests on other kinds of disks, as an ordinary user and as root. On GitHub's own machine.
bad=
sudo chown -R "$(id -un)" . # The step before was root.
sudo apt-get install --update --yes --no-install-recommends btrfs-progs xfsprogs >/dev/null 2>&1
one() { # NAME WHO COMMAND...
  name=$1 who=$2; shift 2
  s=$(date +%s); "$@" >/tmp/out-$who 2>&1; code=$?
  echo "### $name as $who: exit $code after $(($(date +%s) - s)) s: $(grep 'listed=' /tmp/out-$who)"; grep "^Left out" /tmp/out-$who
  [ $code = 0 ] || { bad="$bad $name-$who"; grep -v '^skipped\|^ok \|^$' /tmp/out-$who | cut -c1-500 | head -40; }
}
for kind in btrfs xfs ext4 memory; do
  if [ $kind = memory ]; then place=/dev/shm; else
    place=/mnt/$kind; truncate -s 4G /mnt/$kind.img 2>/dev/null || sudo truncate -s 4G /mnt/$kind.img
    sudo mkfs.$kind -q /mnt/$kind.img && sudo mkdir -p $place && sudo mount -o loop /mnt/$kind.img $place && sudo chmod 1777 $place
  fi
  df -PT $place | tail -1
  one $kind user env TMPDIR=$place blood run .github/steps.blood -- check hound
done
for kind in btrfs xfs ext4 memory; do
  place=/mnt/$kind; [ $kind != memory ] || place=/dev/shm
  one $kind root sudo TMPDIR=$place blood run .github/steps.blood -- check hound
done
[ -z "$bad" ] || { echo "RED:$bad"; exit 1; }
