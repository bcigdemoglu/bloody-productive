# Adds up the long test by kind of disk: python3 -I tally2.py LOG…
import sys, re, collections
by = collections.defaultdict(collections.Counter)
for f in sys.argv[1:]:
    for line in open(f, encoding="utf-8", errors="replace"):
        m = re.match(r"(ok|WRONG): real Cargo on (\w+), seed (\d+), (\d+) rounds", line)
        if not m: continue
        by[m[2]]["rounds"] += int(m[4])
        for n, what in re.findall(r"(\d+) × ([^;]+?)(?:;|$)", line.split(" ms: ", 1)[1].strip()): by[m[2]][re.sub(r"\(.*", "", what).strip()] += int(n)
for kind in by:
    print("==", kind)
    for what, n in by[kind].most_common(): print("  ", n, what)
