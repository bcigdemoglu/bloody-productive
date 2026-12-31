# match.py: finds the conditions that no test had noticed (line numbers of 1907adf) in today's code.
import subprocess,re,json
B="/WORK/lead/"; H=B+"holes-cargo/holes"
OLD=B+"holes-cargo/tree/hound"; NEW=B+"cargo/hound"
def conditions(folder,name):
    out=subprocess.run([H,folder,"list",name],capture_output=True,text=True).stdout
    lines=open(folder+"/"+name,encoding="utf-8").read().split("\n"); seen={}; r=[]
    for l in out.split("\n"):
        m=re.match(r"\S+:(\d+) #(\d+) (.*)$",l)
        if not m: continue
        line=int(m.group(1)); text=lines[line-1].strip(); key=(text,m.group(3)); seen[(line,key)]=seen.get((line,key),0)+1
        r.append((line,int(m.group(2)),key,seen[(line,key)]))
    return r
missed={}
for l in open(B+"holes-cargo/unnoticed-all.txt",encoding="utf-8"):
    m=re.match(r"(\S+?):(\d+) #(\d+) ",l)
    if m: missed.setdefault(m.group(1),[]).append(int(m.group(3)))
found={}; lost=[]
for name,numbers in missed.items():
    old={n:(line,key,k) for line,n,key,k in conditions(OLD,name)}
    new=conditions(NEW,name)
    for n in numbers:
        line,key,k=old[n]
        hits=[(l2,n2) for l2,n2,key2,k2 in new if key2==key and k2==k]
        if len(hits)==1: found["%s #%d"%(name,n)]=(name,hits[0][1],hits[0][0],line)
        else: lost.append((name,line,n,len(hits),key[1][:100]))
json.dump(found,open(B+"holes-cargo/match.json","w"))
print(len(found),"found,",len(lost),"not")
for x in lost: print(*x)
