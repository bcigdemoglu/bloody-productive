#!/usr/bin/env python3
"""make.py FROM TO: random projects with parts, copies, shared folders and links, as shell scripts that run inside of $a/shop."""
import os, random, sys
D = os.path.dirname(os.path.abspath(__file__)) + "/cases"
PARTS = ["libs/web/ui", "libs/web", "libs", "libs/core", "packages/a", "packages/b", "apps/x/y", "web", "b\\374cher/ui", "b\\374cher"]
def make(seed):
    r = random.Random(seed); out = []
    q = lambda p: "\"$(printf '%s')\"" % p if "\\" in p else "'%s'" % p
    def folder(p): out.append("mkdir -p " + q(p))
    def link(target, at):
        # Either with its full name, or from where the link is.
        t = target if r.random() < 0.4 else os.path.relpath(target, os.path.dirname(at))
        out.append(f"mkdir -p {q(os.path.dirname(at))}; [ -e {q(at)} ] || [ -L {q(at)} ] || ln -s {q(t)} {q(at)}")
    a = "/A"
    parts = r.sample(PARTS, r.randint(1, 4))
    for p in parts: folder(f"{a}/shop/{p}/node_modules")
    trees = [f"{a}/{t}" for t in r.sample(["tree1", "tree2", "more/deep/tree3", "tree1/in/tree4", "shop/.claude/tree5"], r.randint(1, 3))]
    trees.sort(key = len)
    for t in trees: out.append(f"git worktree add -q {q(t)} 2> /dev/null")
    shared = [f"{a}/{s}" for s in r.sample(["shared", "shared2", "other", "far/away"], r.randint(1, 3))]
    for s in shared:
        folder(s)
        if r.random() < 0.3: out.append(f"git init -q {q(s)}")
    pre = lambda p: ["/".join(p.split("/")[:i]) for i in range(1, len(p.split("/")) + 1)]
    everywhere = [f"{a}/shop"] + trees + shared
    def goal():
        # Where a package's link can lead.
        k = r.random()
        if k < 0.35: return r.choice([f"{a}/shop", f"{a}/shop/node_modules/ms", f"{a}/shop/node_modules/@types/node", f"{a}/shop/{r.choice(parts)}"])
        if k < 0.7: return r.choice(everywhere) + "/" + r.choice(pre(r.choice(parts)))
        if k < 0.8: return f"{a}/links/l{r.randint(1, 3)}"
        return r.choice(everywhere)
    def packages(at):
        k = r.random()
        if k < 0.35: link(r.choice([f"{a}/shop/node_modules", f"{a}/shop/{r.choice(parts)}/node_modules", r.choice(everywhere) + "/" + r.choice(parts) + "/node_modules", f"{a}/links/l{r.randint(1, 3)}"]), f"{at}/node_modules")
        else:
            folder(f"{at}/node_modules")
            for i in range(r.randint(0, 2)): link(goal(), f"{at}/node_modules/{r.choice(['shop', 'lib', '@me/x', 'part' + str(i)])}")
            # A single tool, such as one that somebody linked by hand.
            if r.random() < 0.25: link(r.choice([f"{a}/shop/node_modules/ms/index.js", f"{a}/shop/node_modules/.package-lock.json", f"{a}/shop/package.json"]), f"{at}/node_modules/.bin/tool")
            if r.random() < 0.15: link(r.choice([f"{a}/shop/node_modules/@types", a, r.choice(everywhere), r.choice(everywhere) + "/" + r.choice(parts)]), f"{at}/node_modules/@all")
    for i in range(1, 4):
        if r.random() < 0.4: link(goal() if r.random() < 0.7 else f"{a}/shop/node_modules", f"{a}/links/l{i}")
    for t in trees:
        for p in parts:
            k = r.random()
            if k < 0.25: continue
            if k < 0.5: packages(f"{t}/{p}")
            else:
                w = r.choice(pre(p)); g = r.choice([g for g in everywhere if g != t])
                link(g if r.random() < 0.35 else g + "/" + (w if r.random() < 0.7 else r.choice(pre(r.choice(parts)))), f"{t}/{w}")
        if r.random() < 0.2: packages(t)
    for s in shared:
        for p in parts:
            for w in {p, "/".join(p.split("/")[1:]), p.split("/")[-1]}:
                if w and r.random() < 0.35:
                    if r.random() < 0.2: link(r.choice(everywhere) + "/" + r.choice(pre(p)), f"{s}/{w}")
                    else: packages(f"{s}/{w}")
        if r.random() < 0.2: packages(s)
    r2 = "\n".join(out).replace("/A", "$a")
    # A single quote would keep the shell from filling in `$a`.
    return "set +e\na=$(cd ..; pwd -P)\n" + r2.replace("'$a", "\"$a\"'") + "\ntrue\n"
for n in range(int(sys.argv[1]), int(sys.argv[2])): open(f"{D}/{n}.sh", "w").write(make(n))
