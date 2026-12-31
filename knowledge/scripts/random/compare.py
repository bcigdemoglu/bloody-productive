import collections, glob, sys
D = "/WORK/lead/random"
def read(who):
    all = {}
    for f in sorted(glob.glob(f"{D}/out.{who}.?")):
        for l in open(f, encoding="utf-8", errors="replace"):
            p = l.rstrip("\n").split("\t")
            if len(p) == 5: all[tuple(p[:4])] = p[4]
            elif len(p) > 1: all[tuple(p[:2])] = "FAILED"
    return all
old, new = read("old"), read("new")
kinds, less, more = collections.Counter(), [], collections.defaultdict(list)
short = lambda s: "running" if "is running" in s else s
for k in sorted(set(old) | set(new), key = lambda k: (int(k[0]),) + k[1:]):
    a, b = short(old.get(k, "MISSING")), short(new.get(k, "MISSING"))
    kinds[(k[1], a, b)] += 1
    if a != b:
        (less.append((k, a, b)) if a == "running" or a.startswith("by name") and b == "goes" else more[(k[0], k[1])].append((k, a, b)))
for (k, n) in sorted(kinds.items(), key = lambda x: -x[1]): print(n, *k, sep = " | ")
print("WORSE:", len(less), "in", len({k[0] for k, _, _ in less}), "projects;", "more careful:", sum(map(len, more.values())), "in", len({k for k, _ in more}), "projects")
for x in less[:int(sys.argv[1]) if len(sys.argv) > 1 else 10]: print("  WORSE", x)
print("more careful in:", " ".join(f"{n}{m[0]}" for n, m in list(more)[:40]))
