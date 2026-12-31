import os, sys, hashlib
top = sys.argv[1]; n = int(sys.argv[2]); os.makedirs(top)
open(top + "/README", "w").write("This directory holds cached build artifacts from the Go build system.\n")
for i in range(256): os.mkdir(top + "/%02x" % i)
for i in range(n):
    a = hashlib.sha256(b"a%d" % i).hexdigest(); d = hashlib.sha256(b"d%d" % i).hexdigest()
    open(f"{top}/{a[:2]}/{a}-a", "w").write("v1 %s %s %20d %20d\n" % (a, d, 5000, 1)); open(f"{top}/{d[:2]}/{d}-d", "wb").write(b"x" * 5000)
