#!/bin/bash
# Starts Hound again and again, to see whether it ever doesn't end:
#   again.sh clean HOUND MINUTES BOXES   as root on Linux: `hound clean` on fresh copies of a little btrfs disk
#   again.sh look HOUND MINUTES BOXES    anywhere: `hound FOLDER` on a little folder
# BOXES of them run at once, and every second time, two Hounds clean the same project. If one doesn't end within 30 seconds, this says what each of its threads waits for.
what=$1 hound=$(realpath "$2") minutes=$3 boxes=$4 box=$5 me=$(realpath "$0")

# Says who hangs, and where. Then it ends that one, so that the rest goes on.
watch_it() {
    local before= now p t
    while sleep 15; do
        now=$(cat count 2> /dev/null)
        if [ -n "$now" ] && [ "$now" = "$before" ]; then
            [ $what = look ] || ps -eo pid,ppid,stat,etimes,wchan:30,args
            for p in ${now#* }; do
            kill -0 $p 2> /dev/null || continue
            echo "HANGS: box $box, round ${now%% *}, program $p"
            if [ -d /proc/self ]; then
                for t in /proc/$p/task/*; do echo "${t##*/} $(sed 's/.*) //' $t/stat | cut -c1) $(cat $t/wchan) | $(cat $t/syscall) | $(head -5 $t/stack | tr '\n' ' ')"; done
                gdb -p $p -batch -ex 'thread apply all bt 16' 2> /dev/null | grep '^#\|^Thread' | head -300
            else
                ps -o pid,ppid,stat,etime,wchan,args -p $p
                sample $p 1 -mayDie | head -300
            fi
            echo "what it has said so far:"; cat page page2
            kill -KILL $p
            done
        fi
        before=$now
    done
}

rounds() {
    local n=0 wrong=0 p q code
    while [ $SECONDS -lt $((minutes * 60)) ]; do
        n=$((n + 1))
        if [ $what = clean ]; then
            btrfs -q subvolume snapshot top top/$n > /dev/null && mount -o subvol=$n $disk root && mount -t proc proc root/proc || { echo "WRONG: box $box has no new disk in round $n"; break; }
            chroot root /hound clean /home/me/shop > page 2>&1 & p=$!
            [ $((n % 2)) = 0 ] || { chroot root /hound clean /home/me/shop > page2 2>&1 & q=$!; }
        else
            "$hound" folder > page 2>&1 & p=$!
        fi
        echo "$n $p $q" > count
        wait $p; code=$?
        # Of two, one can come too late.
        [ -z "$q" ] || { wait $q; code=$((code < $? ? code : $?)); q=; }
        if [ $code != 0 ] || { [ $what = clean ] && [ -e root/home/me/shop/node_modules ]; }; then
            wrong=$((wrong + 1)); echo "WRONG: box $box, round $n ended with $code"
            [ $wrong -gt 3 ] || cat page page2
        fi
        if [ $what = clean ]; then umount root/proc root; btrfs -q subvolume delete top/$n > /dev/null; fi
    done
    echo "box $box: $n rounds, $wrong wrong"
}

if [ -n "$box" ]; then
    # In a box of its own, where it only sees itself.
    cd "$6" || exit 2
    if [ $what = clean ]; then
        mkdir top root; disk=$(losetup --find --show box.img) && mount $disk top || exit 2
        export HOME=/home/me
    else
        mkdir folder; for i in $(seq 100); do mkdir -p folder/$i/a/b folder/$i/c; echo $i > folder/$i/a/b/file; done
    fi
    touch page page2
    watch_it & w=$!
    rounds
    kill $w
    [ $what = look ] || { umount top; losetup -d $disk; }
    exit
fi

dir=$(mktemp -d)
if [ $what = clean ]; then
    mount -t tmpfs -o size=$((boxes * 220 + 400))M tmpfs $dir && cd $dir && truncate -s 180M old.img && mkfs.ext4 -q -m 0 -O ^has_journal old.img && mkdir now && mount -o loop old.img now || exit 2
    mkdir -p now/proc now/tmp now/home/me/shop; cp "$hound" now/hound; chmod 755 now/hound
    (cd now/home/me/shop && export HOME=$dir/now/home/me GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0=maintenance.auto GIT_CONFIG_VALUE_0=false && echo '{"name":"shop","private":true}' > package.json &&
        npm install --no-audit --no-fund --logs-max=0 --no-update-notifier ms@2.1.3 semver@7.7.2 chalk@5.6.0 && echo node_modules > .gitignore && git init -q && git add . && git -c user.name=a -c user.email=a@b commit -qm one) || exit 2
    # Nobody has used it for two months. The order stays.
    export TZ=UTC0
    (cd now && find . -xdev -printf '%i %T@ %A@ %C@\n') | while read -r i m a c; do
        printf "set_inode_field <$i> mtime %(%Y%m%d%H%M%S)T\nset_inode_field <$i> atime %(%Y%m%d%H%M%S)T\nset_inode_field <$i> ctime %(%Y%m%d%H%M%S)T\n" $((${m%.*} - 5184000)) $((${a%.*} - 5184000)) $((${c%.*} - 5184000))
    done > dates
    for n in 1 2 3 4 5; do umount now && break; sleep 1; done
    debugfs -w -f dates old.img > /dev/null 2>&1; mount -o loop,ro old.img now
else
    cd $dir
fi
for box in $(seq $boxes); do
    mkdir box-$box
    if [ $what = clean ]; then
        # Each has another name, because Linux doesn't take two of the same.
        truncate -s 200M box-$box/box.img; mkfs.btrfs -q -m single --rootdir now box-$box/box.img || exit 2
        unshare --mount --pid --fork --kill-child --mount-proc bash "$me" $what "$hound" $minutes $boxes $box $dir/box-$box &
    else
        bash "$me" $what "$hound" $minutes $boxes $box $dir/box-$box &
    fi
done
wait
[ $what = look ] || { umount now; cd /; umount $dir; rmdir $dir; }
