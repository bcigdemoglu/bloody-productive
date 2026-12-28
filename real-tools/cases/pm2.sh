. /in.sh
# pm2 from npm's global folder, started in the home folder, as after `pm2 resurrect` at boot. X=fork, cluster or crash
case $X in
fork) me 'cd ~ && PORT=3000 pm2 start ~/projects/shop/server.js --name shop 2>&1 | tail -4';;
cluster) me 'cd ~ && PORT=3000 pm2 start ~/projects/mono/apps/api/index.js -i 2 --name api 2>&1 | tail -4';;
npm) me 'cd ~ && PORT=3000 pm2 start npm --name api --cwd ~/projects/mono/apps/api -- run dev 2>&1 | tail -4';;
esac
up 3000 20; sleep 1; procs
export LATER=7200
hound clean | grep "node_modules\|eleted"
hound clean $P/shop | grep "node_modules\|eleted"
hound clean $P/mono | grep "node_modules\|eleted"
left old shop mono
up 3000 1
