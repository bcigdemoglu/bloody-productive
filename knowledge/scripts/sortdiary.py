# Puts the diary's entries back in order of time. Changes nothing else, and says so if anything looks unusual.
import sys
p=sys.argv[1]; s=open(p).read(); L=s.split('\n')
i=[n for n,l in enumerate(L) if l.startswith('- **2026-')]
assert i==list(range(i[0], i[0]+len(i))), "something stands between the entries"
e=sorted((L[n] for n in i), key=lambda l: l[4:20])
assert sorted(e)==sorted(L[n] for n in i)
for n,l in zip(i,e): L[n]=l
open(p,'w').write('\n'.join(L)); print(len(e), "entries in order")
