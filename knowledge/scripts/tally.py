# Adds up what the long test with real Cargo says: python3 -I tally.py LOG…
import sys,re,collections
kinds=collections.Counter(); rounds=collections.Counter(); bad=[]
for f in sys.argv[1:]:
    for line in open(f,encoding="utf-8",errors="replace"):
        m=re.match(r"(ok|WRONG): real Cargo on (\w+), seed (\d+), (\d+) rounds",line)
        if not m: continue
        rounds[m[2]]+=int(m[4])
        if m[1]=="WRONG": bad.append((f[-16:],m[2],m[3],m[4]))
        for n,what in re.findall(r"(\d+) × ([^;]+?)(?:;|$)",line.split(" ms: ",1)[1].strip()):
            kinds[what]+=int(n)
print(dict(rounds),"together",sum(rounds.values()),"rounds; red:",bad)
kill=sum(n for w,n in kinds.items() if "killed" in w)
come=sum(n*int(re.match(r"(\d+) files landed",w)[1]) for w,n in kinds.items() if re.match(r"\d+ files landed",w))
fix={w:n for w,n in kinds.items() if "fix" in w}
print("killed",kill,"; files landed",come,"; fixes",fix)
print("Cargo beside",sum(n for w,n in kinds.items() if w.startswith("Cargo beside")),"; cargo clean beside",sum(n for w,n in kinds.items() if w.startswith("cargo clean")))
