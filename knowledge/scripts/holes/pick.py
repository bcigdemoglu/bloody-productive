# Which conditions stand in lines that are new since 0.1.1?
import subprocess,re,sys
W="/WORK/lead/cargo"; H="/WORK/lead/holes-cargo/holes"
total=0; words=[]
for f in ["cargo","check","clean","npm","walk","page","main","linux_use","git","typed","show","biggest","known","linux","disk"]:
    d=subprocess.run(["git","-C",W,"diff","-U0","facec1f","--","hound/%s.blood"%f],capture_output=True,text=True).stdout
    new=set()
    for l in d.split("\n"):
        m=re.match(r"@@ -\S+ \+(\d+)(?:,(\d+))? @@",l)
        if m:
            a=int(m.group(1)); n=int(m.group(2) or 1); new.update(range(a,a+n))
    if not new: continue
    out=subprocess.run([H,W+"/hound","list","%s.blood"%f],capture_output=True,text=True).stdout
    pick=[]
    for l in out.split("\n"):
        m=re.match(r"\S+:(\d+) #(\d+) ",l)
        if m and int(m.group(1)) in new: pick.append(m.group(2))
    print(f,len(new),"new lines,",out.count("\n"),"conditions,",len(pick),"in new lines")
    total+=len(pick)
    if pick: words.append("%s.blood:%s"%(f,",".join(pick)))
print("all:",total)
open("/WORK/lead/holes-cargo/words.txt","w").write(" ".join(words))
