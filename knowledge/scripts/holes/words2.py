# words2.py: today's conditions for the counter-check: those that no test had noticed, and all in lines that are new since then.
import subprocess,re,json
B="/WORK/lead/"; W=B+"cargo"; H=B+"holes-cargo/holes"
found=json.load(open(B+"holes-cargo/match.json")); want={}
for name,n,line,old in found.values(): want.setdefault(name,set()).add(n)
print("missed before:",sum(len(v) for v in want.values())); fresh=0
for f in subprocess.run(["git","-C",W,"diff","--name-only","1907adf","--","hound/*.blood"],capture_output=True,text=True).stdout.split():
    name=f.split("/")[-1]
    if f.count("/")!=1 or name.endswith("_tests.blood"): continue
    d=subprocess.run(["git","-C",W,"diff","-U0","1907adf","--",f],capture_output=True,text=True).stdout; new=set()
    for l in d.split("\n"):
        m=re.match(r"@@ -\S+ \+(\d+)(?:,(\d+))? @@",l)
        if m: a=int(m.group(1)); n=int(m.group(2) or 1); new.update(range(a,a+n))
    out=subprocess.run([H,W+"/hound","list",name],capture_output=True,text=True).stdout
    pick={int(m.group(2)) for m in (re.match(r"\S+:(\d+) #(\d+) ",l) for l in out.split("\n")) if m and int(m.group(1)) in new}
    print(name,len(new),"new lines,",len(pick),"conditions"); fresh+=len(pick-want.get(name,set())); want.setdefault(name,set()).update(pick)
print("in new lines, besides those:",fresh)
words=" ".join("%s:%s"%(k,",".join(map(str,sorted(v)))) for k,v in want.items())
open(B+"holes-cargo/words2.txt","w").write(words); print(sum(len(v) for v in want.values()),"in all"); print(words)
