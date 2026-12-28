#!/bin/bash
# base.sh IMG PROJECTS…  makes a disk image with real projects, each installed on it by a real `npm ci --offline`, all dates 60 days back.
set -u
R=/tmp/claude-0/s/544318948915/scratchpad/realtools
if [ "$1" != inside ]; then exec nice -n 10 unshare --mount --propagation private bash "$0" inside "$@"; fi
shift; IMG=$1; shift; export PATH=/opt/node22/bin:$PATH GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=$R/gitconfig
printf '[safe]\n\tdirectory = *\n[init]\n\tdefaultBranch = main\n[user]\n\tname = a\n\temail = a@b\n' > $R/gitconfig
rm -f $IMG; truncate -s 5G $IMG; mkfs.ext4 -q -F -m 0 -N 400000 -O ^has_journal $IMG; M=/mnt; mount -o loop,noatime $IMG $M
cd $M; mkdir -p usr opt/node22 opt/global proc dev sys run tmp var/tmp etc root home/me/projects home/me/.npm; chmod 1777 tmp var/tmp; for l in bin sbin lib lib64; do ln -s usr/$l $l; done
cp -r /etc/ssl /etc/alternatives /etc/ld.so.conf /etc/ld.so.conf.d /etc/ld.so.cache /etc/nsswitch.conf /etc/os-release /etc/bash.bashrc /etc/shells etc/ 2>/dev/null
echo 'root:x:0:0:root:/root:/bin/bash
nobody:x:65534:65534:nobody:/nonexistent:/bin/false
me:x:1000:1000:me:/home/me:/bin/bash' > etc/passwd; echo 'root:x:0:
nogroup:x:65534:
me:x:1000:' > etc/group; echo '127.0.0.1 localhost' > etc/hosts; echo box > etc/hostname
cp $R/gitconfig home/me/.gitconfig; cp $R/gitconfig root/.gitconfig; cp -a $R/cache/_cacache home/me/.npm/; chown -R 1000:1000 home/me
[ -d $R/global ] && cp -a $R/global/. opt/global/
for p in "$@"; do from=${p%%:*}; to=${p##*:}; d=home/me/projects/$to; mkdir -p $d; (cd $R/src/$from && tar cf - --exclude=node_modules --exclude=.git .) | tar xf - -C $d; chown -R 1000:1000 $d
 (cd $d; setpriv --reuid 1000 --regid 1000 --clear-groups env HOME=$M/home/me npm_config_cache=$M/home/me/.npm PATH=$PATH GIT_CONFIG_GLOBAL=$M/home/me/.gitconfig bash -c 'git init -q; git add -A; git commit -qm one; npm ci --offline --no-audit --no-fund > /tmp/npmsaid.$$ 2>&1 || { echo "npm ci failed in '$to'"; tail -5 /tmp/npmsaid.$$; }; rm -f /tmp/npmsaid.$$; git status --short | head -3'); echo "$to: $(du -sm $d/node_modules | cut -f1)M"; done
[ -f $R/more.sh ] && . $R/more.sh
cd $R; python3 -I $R/age.py $M ${DAYS:-60} ${READ_H:-3} ${READ:-} > $R/dates.txt; while ! umount $M; do sleep 0.1; done; TZ=UTC debugfs -w -f $R/dates.txt $IMG > $R/logs/debugfs.log 2>&1; grep -ci error $R/logs/debugfs.log; rm -f $R/dates.txt; du -sm $IMG
