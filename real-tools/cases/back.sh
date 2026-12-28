. /in.sh
ALL="old shop mono wp mcp nxw site crash lib app tool scr hooks"
cat > /list.py <<'E'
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
F=$(df -k / | awk 'NR==2{print $2,$3}'); set -- $F; fallocate -l $(( ($1*97/100-$2) ))K /var/big
hound clean | grep "node_modules\|eleted\|usable"; rm /var/big
left $ALL
for p in $ALL; do me "cd ~/projects/$p && npm ci --offline --no-audit --no-fund > /tmp/$p.ci 2>&1 || { echo '$p: npm ci --offline FAILED'; tail -4 /tmp/$p.ci; }; git status --short | sed 's/^/   git: /'"; python3 -I /list.py $P/$p/node_modules > /tmp/$p.after 2>/dev/null; echo "$p: before $(wc -l < /tmp/$p.before), after $(wc -l < /tmp/$p.after), different lines: $(diff /tmp/$p.before /tmp/$p.after | grep -c '^[<>]')"; diff /tmp/$p.before /tmp/$p.after | grep '^[<>]' | head -6; done
echo "--- does everything run?"
me 'cd ~/projects/shop && npx vitest run 2>&1 | grep "Tests"; npx eslint server.js | tail -2; npx tsc -p . | tail -2; npx vite build 2>&1 | tail -1; npx tailwindcss -i src/in.css -o /tmp/o.css 2>&1 | tail -1'
me 'cd ~/projects/wp && npx jest 2>&1 | grep "^Tests"; npx webpack 2>&1 | tail -1; cd ../nxw && NX_DAEMON=false npx nx run a:hi 2>&1 | grep Success; cd ../mono && npx turbo --version; cd ../old && node index.js; cd ../tool && node cli.js once; cd ../app && node -e "console.log(require(\"lib\").v())"; cd ../hooks && node check.js'
me 'cd ~/projects/scr && node -e "
const e=require(\"esbuild\"); console.log(\"esbuild\", e.transformSync(\"let a: number = 1\",{loader:\"ts\"}).code.trim());
require(\"sharp\")({create:{width:9,height:9,channels:3,background:\"red\"}}).png().toBuffer().then(b=>console.log(\"sharp\", b.length));
console.log(\"bcrypt\", require(\"bcrypt\").hashSync(\"a\",4).length); console.log(\"swc\", require(\"@swc/core\").transformSync(\"const a = 1\").code.trim())"; ls -la made-by-postinstall.txt'
