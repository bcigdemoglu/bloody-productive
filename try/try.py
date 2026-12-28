"""Compares two builds of Hound on real projects, on a machine that GitHub throws away. Nothing gets cleaned: `hound <folder>` only looks.
Both builds have a clock that's 20 days ahead and print their verdicts. python3 try.py <old> <new>"""
import ctypes, json, os, random, re, shutil, statistics, subprocess, sys, time
MAC = sys.platform == 'darwin'; T = os.path.realpath(os.environ['RUNNER_TEMP']) + '/try'; os.makedirs(T + '/home')
OLD, NEW = map(os.path.abspath, sys.argv[1:3]); ENV = dict(os.environ, HOME=T + '/home', npm_config_audit='false', npm_config_fund='false', npm_config_ignore_scripts='true', npm_config_loglevel='error', npm_config_update_notifier='false', HUSKY='0', GIT_AUTHOR_NAME='a', GIT_AUTHOR_EMAIL='a@b', GIT_COMMITTER_NAME='a', GIT_COMMITTER_EMAIL='a@b')
def sh(line, cwd=T, ok=True):
    r = subprocess.run(['bash', '-c', line], cwd=cwd, env=ENV, capture_output=True, text=True, errors='replace')
    if ok and r.returncode: print('FAILS', line, (r.stdout + r.stderr)[-300:], flush=True)
    return r
def look(build, at):
    t = time.perf_counter(); p = subprocess.Popen([build, at], cwd='/', env=ENV, stdout=subprocess.PIPE, stderr=subprocess.STDOUT); text = p.stdout.read().decode(errors='replace'); _, _, use = os.wait4(p.pid, 0); took = time.perf_counter() - t
    v = [l.split('\t') for l in text.split('\n') if l.startswith('VERDICT')]; mine = [y for y in v if y[2].strip("'") == f'{at}/node_modules'] or [['', 'none', '', text[-300:]]]
    m = re.search(r'ASKED (\d+) of (\d+), in order: (\w+)', mine[0][3]); why = re.sub(r'(, )?ASKED \d+ of \d+, in order: \w+:[^,|]*', '', mine[0][3]).replace('"npm ci" next to it brings it back', '')
    return mine[0][1], why.strip()[:110], m and f'{m[1]}/{m[2]} {m[3]}', took, use.ru_maxrss / (1 << 20 if MAC else 1 << 10)
def both(label, at):
    a, b = look(OLD, at), look(NEW, at); print(f'{label:52} before {a[0]:7} {a[1][:70]:70} | now {b[0]:7} {b[1][:90]:90} compared {b[2]}', flush=True); return a[0], b[0]
def dates(p):
    s = os.lstat(p)
    if MAC: return s.st_birthtime, s.st_ctime, s.st_mtime
    return 0, s.st_ctime, s.st_mtime
def files(nm):
    out = []
    for q, ds, fs in os.walk(nm):
        ds[:] = [d for d in ds if d[0] != '.']
        if q != nm: out += [os.path.join(q, f) for f in fs if not os.path.islink(os.path.join(q, f))]
    return sorted(out)
if MAC:
    libc = ctypes.CDLL(None, use_errno=True)
    def clone(a, b):
        if libc.clonefile(os.fsencode(a), os.fsencode(b), 0): print('clonefile', os.strerror(ctypes.get_errno()))
WAYS = [('cp -R', 'cp -R'), ('cp -Rp', 'cp -Rp'), ('rsync -a', 'rsync -a')] + ([('cp -cR', 'cp -cR'), ('cp -cRp', 'cp -cRp'), ('ditto', 'ditto'), ('one clone of the whole folder', None)] if MAC else [('cp -a', 'cp -a'), ('cp -al', 'cp -al')])
print(sh('uname -a; node --version; npm --version; df -h . | tail -1').stdout)
def fresh(project, name):
    at = f'{T}/{name}'; sh(f'git clone -q {T}/{project}.git {at}'); sh('npm ci', at); return at
def fetch(project):
    sh(f'git clone -q --depth 1 https://github.com/{project} {T}/first'); sh(f'git clone -q --bare {T}/first {T}/{project.split("/")[1]}.git'); shutil.rmtree(f'{T}/first'); return project.split('/')[1]
small = fetch(os.environ.get('SMALL', 'nodemailer/nodemailer'))
n = 0
for label, how in [w for w in WAYS if not w[1] or shutil.which(w[1].split()[0])] + [('chmod -R and chown -R', 'touch'), ('a package moved away and back', 'mv'), ('nothing', 'nothing')]:
    for edit in ('', 'edit', 'edit, old date'):
        n += 1; at = fresh(small, f's{n}'); nm = f'{at}/node_modules'; f = random.Random(n).choice(files(nm)); before = dates(f), dates(os.path.dirname(f)); s = os.lstat(f)
        if edit:
            open(f, 'ab').write(b'\n')
            if 'old' in edit: os.utime(f, ns=(s.st_atime_ns, s.st_mtime_ns))
        if how == 'touch': sh(f'chmod -R u+rwX {nm}; chown -R $(id -u) {nm}; chmod -R go-w {nm}')
        elif how == 'mv': sh(f'mv {nm}/eslint {at}/..; mv {at}/../eslint {nm}/eslint')
        elif how != 'nothing':
            os.rename(nm, f'{T}/was{n}')
            if how: sh(f'{how} {T}/was{n}{"/" if "rsync" in how else ""} {nm}')
            else: clone(f'{T}/was{n}', nm)
        if not edit:
            now = dates(f), dates(os.path.dirname(f)); print(f'-- {label}: file born {now[0][0] - before[0][0]:+.1f} s, changed {now[0][1] - before[0][1]:+.1f}, written {now[0][2] - before[0][2]:+.1f}; its folder born {now[1][0] - before[1][0]:+.1f}, changed {now[1][1] - before[1][1]:+.1f}, written {now[1][2] - before[1][2]:+.1f}')
        both(f'{label}, {edit or "no edit"}', at); sh('npm install left-pad@1.3.0', at); both(f'{label}, {edit or "no edit"}, another install', at)
        shutil.rmtree(at, ignore_errors=True); shutil.rmtree(f'{T}/was{n}', ignore_errors=True)
print('== times: middle of 11 runs each, one after the other, and the most memory')
for project in os.environ.get('BIG', '11ty/eleventy twbs/bootstrap').split():
    p = fetch(project); at = fresh(p, p); mb = sum(os.lstat(f).st_size for f in files(f'{at}/node_modules')) / 1e6
    def times(label):
        a, b = [], []
        for _ in range(11): a.append(look(OLD, at)); b.append(look(NEW, at))
        m = lambda xs: f'{statistics.median(x[3] for x in xs) * 1000:.0f} ms ({min(x[3] for x in xs) * 1000:.0f} to {max(x[3] for x in xs) * 1000:.0f}), {max(x[4] for x in xs):.0f} MB'; print(f'{p}, {mb:.0f} MB, {label:20} before {a[0][0]} {m(a)} | now {b[0][0]} {m(b)}, compared {b[0][2]}', flush=True)
    times('npm ci'); sh('npm install left-pad@1.3.0', at); times('one more install'); sh(f'chmod -R u+rwX {at}/node_modules; find {at}/node_modules -exec touch -h -m {{}} +'); times('everything touched')
