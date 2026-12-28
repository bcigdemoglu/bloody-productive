. /in.sh
ALL="${WS:-old shop mono mcp site lib app scr}"
sed "s|^|&|" /dev/null; cat > /list.py <<'E'
import os,sys,hashlib
r=sys.argv[1]
for d,ds,fs in os.walk(r):
    ds.sort()
    for x in sorted(ds+fs):
        p=os.path.join(d,x); q=os.path.relpath(p,r); s=os.lstat(p)
        if q.split('/')[0] in ('.cache','.vite','.package-lock.json'): continue
        if os.path.islink(p): print(q,'->',os.readlink(p))
        elif os.path.isdir(p): print(q+'/',oct(s.st_mode))
        else: print(q,oct(s.st_mode),hashlib.sha256(open(os.open(p,os.O_RDONLY|os.O_NOATIME),'rb').read()).hexdigest()[:16])
E
for p in $ALL; do python3 -I /list.py $P/$p/node_modules > /tmp/$p.before; done
LATER=5000; for p in $ALL; do hound clean $P/$p > /tmp/x; [ -d $P/$p/node_modules ] && { echo "$p stays"; grep "node_modules" /tmp/said; }; done; LATER=
again() { for p in $ALL; do me "cd ~/projects/$p && $1 > /tmp/$p.ci 2>&1; echo \"   $p \$SECONDS s: code \$?, \$(grep -c . /tmp/$p.ci) lines\"" | tr '\n' ' '; python3 -I /list.py $P/$p/node_modules > /tmp/$p.after 2>/dev/null; echo "different: $(diff /tmp/$p.before /tmp/$p.after | grep -c '^[<>]')"; done; }
echo "--- plain npm ci, without a network, npm $(npm -v)"; again "npm ci"
grep -i "warn\|error" /tmp/scr.ci | head -3
echo "--- npm $(PATH=/opt/node24/bin:$PATH /opt/node24/bin/npm -v) of node $(/opt/node24/bin/node -v), --offline"; for p in $ALL; do rm -rf $P/$p/node_modules; done; again "env PATH=/opt/node24/bin:\$PATH npm ci --offline"
grep -i "warn\|error" /tmp/scr.ci | head -5
