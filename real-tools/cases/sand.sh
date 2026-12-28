. /in.sh
# The user's own server runs in a terminal. An agent works in a sandbox as Claude Code makes them on Linux: bubblewrap, with a process list of its own.
bg 'cd ~/projects/shop && PORT=3000 node server.js' srv; up 3000 30
export LATER=7200
case $X in
pid) SB='/opt/extra/bin/bwrap --ro-bind / / --dev /dev --proc /proc --unshare-pid --unshare-net --bind /home/me/projects /home/me/projects --bind /tmp /tmp';;
nopid) SB='/opt/extra/bin/bwrap --ro-bind / / --dev /dev --proc /proc --bind /home/me/projects /home/me/projects --bind /tmp /tmp';;
esac
echo "\$ hound clean ~/projects/shop, in a sandbox ($X)"
setpriv --reuid 1000 --regid 1000 --clear-groups $E bash -c "cd ~/projects/old && $SB /later 7200 /hound clean ~/projects/shop; echo code \$?; echo '\$ hound ~/projects (in there)'; $SB /later 7200 /hound ~/projects | head -30"
left shop old
sleep 1; up 3000 5; tail -5 /tmp/out.srv
echo "   the server asks for one more package: $(curl -s http://127.0.0.1:3000/)"
