. /in.sh
# counterpart: nobody read these packages in the last 24 h before (all 60 days old) -> the first reading counts
F=$(df -k / | awk 'NR==2{print $2,$3}'); set -- $F; [ -n "${NOTFULL:-}" ] || fallocate -l $(( ($1*97/100-$2) ))K /var/big
df -h / | tail -1
me 'cd ~/projects/wp && npx jest 2>&1 | tail -5 | head -2'
hound clean | grep "node_modules\|eleted" | grep "wp/\|old/\|shop/"
left old wp shop
