"""The last numbers, on machines that GitHub throws away: how long `hound clean <project>` takes with two builds, how much memory, and what
stays or goes with each. Everything is in a new folder, home included. python3 end.py <old> <new> <old with verdicts> <new with verdicts>"""
import os, re, shutil, statistics, subprocess, sys, time
assert os.environ.get('GITHUB_ACTIONS') == 'true', 'only on machines that GitHub throws away'
MAC = sys.platform == 'darwin'; T = os.path.realpath(os.environ['RUNNER_TEMP']) + '/end'; os.makedirs(T + '/home')
OLD, NEW, OLD_SAYS, NEW_SAYS, OLD_CLOCK, NEW_CLOCK = map(os.path.abspath, sys.argv[1:7]); START = time.time(); LIMIT = 60 * float(os.environ.get('MINUTES', '14' if sys.platform == 'darwin' else '25'))
ENV = dict(os.environ, HOME=T + '/home', npm_config_audit='false', npm_config_fund='false', npm_config_ignore_scripts='true', npm_config_loglevel='error', npm_config_update_notifier='false', HUSKY='0', GIT_AUTHOR_NAME='a', GIT_AUTHOR_EMAIL='a@b', GIT_COMMITTER_NAME='a', GIT_COMMITTER_EMAIL='a@b')
def sh(line, cwd=T, ok=True, **more):
    r = subprocess.run(['bash', '-c', line], cwd=cwd, env=dict(ENV, **more), capture_output=True, text=True, errors='replace')
    if ok and r.returncode: print('FAILS', line, (r.stdout + r.stderr)[-300:], flush=True)
    return r
def start(words):
    t = time.perf_counter(); p = subprocess.Popen(words, cwd='/', env=ENV, stdout=subprocess.PIPE, stderr=subprocess.STDOUT); text = p.stdout.read().decode(errors='replace'); _, status, use = os.wait4(p.pid, 0)
    return time.perf_counter() - t, os.waitstatus_to_exitcode(status), use.ru_maxrss / (1 << 20 if MAC else 1 << 10), text
def fresh(project, at, then=''):
    assert at.startswith(T + '/'); shutil.rmtree(at, ignore_errors=True); sh(f'git clone -q {T}/{project}.git {at}'); sh('npm ci', at)
    if 'install' in then: sh('npm install left-pad@1.3.0', at)
    if 'copy' in then: os.rename(at, T + '/first'); sh(f'cp -R first {at}'); shutil.rmtree(T + '/first')
def fetch(full):
    name = full.split('/')[1]; sh(f'git clone -q --depth 1 https://github.com/{full} first'); sh(f'git clone -q --bare first {name}.git'); shutil.rmtree(T + '/first'); return name
def forget(): sh('sync; sudo purge' if MAC else 'sync; echo 3 | sudo tee /proc/sys/vm/drop_caches')
print(sh('uname -a; node --version; npm --version; df -h . | tail -1; ls -l ' + ' '.join(sys.argv[1:3]), os.getcwd()).stdout, flush=True)
shop = fetch('11ty/eleventy'); small = fetch('nodemailer/nodemailer')

# What stays and what goes. The install is more than ten minutes old at the end, so what comes then can count as somebody's change.
BAD = 'mkdir -p ../bad$$; echo \'{"name":"bad","version":"1.0.0","scripts":{"install":"exit 1"}}\' > ../bad$$/package.json; npm pack ../bad$$ --silent > /dev/null; npm install --ignore-scripts=false ./bad-1.0.0.tgz '
STATES = [(small, 'nothing', ''), (small, 'rsync -a', 'mv node_modules ../was$$; rsync -a ../was$$/ node_modules'), (small, 'an install that fails halfway', BAD + 'eslint@8'), (small, 'the same, another install', BAD + 'eslint@8; npm install left-pad@1.3.0'),
    (shop, 'nothing', ''), (shop, 'npm update', 'npm update'), (shop, 'npm update, another install', 'npm update; npm install left-pad@1.3.0'), (shop, 'an install that fails halfway', BAD + 'ava@5 eslint@8'), (shop, 'the same, another install', BAD + 'ava@5 eslint@8; npm install left-pad@1.3.0'),
    (shop, 'cp -R', 'mv node_modules ../was$$; cp -R ../was$$ node_modules')]
waiting = []
for i, (project, label, line) in enumerate(STATES): at = f'{T}/w{i}'; fresh(project, at); waiting.append((time.time(), f'{project}, {label}', line, at))

gaps = []
def note_gap(at):
    """How long after the last file npm made its first link, and how many packages it touched more than a second later."""
    m = re.search(r'ASKED (\d+) of (\d+), in order: (\w+), gap (-?\d+) ms, late (\d+)', start([NEW_SAYS, at])[3]); gaps.append(' '.join(m.groups()) if m else '?')
print('== times on a project made anew each time: a look (`hound <project>`), and then `hound clean <project>`; the middle of the runs, and their range', flush=True)
for cold in (False, True):
    for state in ('npm ci', 'npm ci, npm install', 'npm ci, copy'):
        got = {(b, w): [] for b in (OLD_CLOCK, NEW_CLOCK) for w in ('look', 'clean')}
        for i in range(3 if MAC else 5):
            for build in (OLD_CLOCK, NEW_CLOCK):
                if time.time() - START > LIMIT: continue
                fresh(shop, f'{T}/shop', state)
                for what, words in (('look', []), ('clean', ['clean'])):
                    if cold: forget()
                    took, code, mem, text = start([build, *words, f'{T}/shop']); gone = not os.path.exists(f'{T}/shop/node_modules'); got[build, what].append((took, mem, gone))
                    if gone != (what == 'clean'): print('WRONG', what, code, text[-600:], flush=True)
                    if what == 'look' and state == 'npm ci' and build == NEW_CLOCK and not cold: note_gap(f'{T}/shop')
        say = lambda xs: f'{statistics.median(x[0] for x in xs) * 1000:5.0f} ms ({min(x[0] for x in xs) * 1000:.0f} to {max(x[0] for x in xs) * 1000:.0f}), {max(x[1] for x in xs):.0f} MB' if xs else 'no time left'
        for what in ('look', 'clean'): print(f'{"nothing in memory" if cold else "all in memory":18} {state:22} {what:6} before {say(got[OLD_CLOCK, what])} | now {say(got[NEW_CLOCK, what])}', flush=True)
print('after npm ci: packages in question, of all, in order, milliseconds until the first link, packages touched over a second later:', gaps, flush=True)

if not MAC:
    print('== little machines: one processor, no swap, and so much memory, for a copy that nothing has in memory', flush=True)
    for mem in ('512M', '128M', '64M', '32M', '16M'):
        for build in (OLD_CLOCK, NEW_CLOCK):
            fresh(shop, f'{T}/shop', 'copy'); forget(); t = time.perf_counter()
            r = sh(f'sudo systemd-run --scope --quiet -p MemoryMax={mem} -p MemorySwapMax=0 -p AllowedCPUs=0 --uid=$(id -u) --gid=$(id -g) env HOME=$HOME {build} clean {T}/shop', '/', ok=False)
            print(f'{mem:5} {"before" if build == OLD_CLOCK else "now   "} exit {r.returncode}, {(time.perf_counter() - t) * 1000:.0f} ms, went: {not os.path.exists(T + "/shop/node_modules")}', (r.stdout + r.stderr)[-200:].replace('\n', ' ') if r.returncode else '', flush=True)
print('== eight copies in one folder', flush=True)
def eight():
    shutil.rmtree(f'{T}/many', ignore_errors=True); os.makedirs(f'{T}/many'); fresh(shop, f'{T}/shop')
    for i in range(8): sh(f'cp -R shop many/p{i}')
    print('  ', sh(f'du -sm {T}/many').stdout.split()[0], 'MB', flush=True)
left = lambda: sum(os.path.exists(f'{T}/many/p{i}/node_modules') for i in range(8))
def watched(words, limit=None):
    """When each line came, and how it ended."""
    t = time.perf_counter(); p = subprocess.Popen(words, cwd='/', env=ENV, stdout=subprocess.PIPE, stderr=subprocess.STDOUT); os.set_blocking(p.stdout.fileno(), False); came = []; rest = b''
    while True:
        if limit and time.perf_counter() - t > limit: p.kill()
        x = p.stdout.read()
        if x: rest += x; came += [round(time.perf_counter() - t, 1)] * x.count(b'/node_modules ')
        if x is None or x: time.sleep(0.02); continue
        break
    return time.perf_counter() - t, p.wait(), came, rest.decode(errors='replace')
for look, clean in ((OLD, OLD_CLOCK), (NEW, NEW_CLOCK)):
    who = 'before' if look == OLD else 'now   '; eight()
    for label, words in (('a look while somebody works there', [look, f'{T}/many']), ('a look later', [clean, f'{T}/many'])):
        took, code, mem, text = start(words); print(f'{who} {label:34} exit {code}, {took * 1000:.0f} ms, {mem:.0f} MB, {text.count("still has to be compared")} rows to compare later, left {left()} of 8', flush=True)
    if clean == NEW_CLOCK:
        took, code, came, text = watched([clean, 'clean', f'{T}/many'], 4); print(f'{who} clean, killed after 4 s              exit {code}, left {left()} of 8', flush=True)
    forget(); took, code, came, text = watched([clean, 'clean', f'{T}/many']); print(f'{who} clean, nothing in memory           exit {code}, {took * 1000:.0f} ms, left {left()} of 8, one went after {came} s', flush=True)

print('== npm between its last file and its first link, and somebody who edits a file and lets npm link everything again right after it, in ms', flush=True)
for name, what in (('next', 'next@14 react@18 react-dom@18 typescript@5'), ('vite', 'vite@5 react@18 react-dom@18 typescript@5 eslint@8'), ('small', 'semver@7.6.0 react@18 chalk@4.1.2 rimraf@3.0.2')):
    at = f'{T}/gap-{name}/shop'; os.makedirs(at); open(at + '/package.json', 'w').write('{"name":"shop","version":"1.0.0"}'); open(at + '/.gitignore', 'w').write('node_modules\n'); sh(f'npm install --legacy-peer-deps {what}; git init -q; git add .; git commit -qm x', at)
    def pause():
        m = re.search(r'ASKED (\d+) of (\d+), in order: (\w+), gap (-?\d+) ms, late (\d+)', start([NEW_SAYS, at])[3]); return ' '.join(m.groups()) if m else '?'
    own, edits = [], []
    for k in range(6): sh('npm ci --legacy-peer-deps', at); own.append(pause())
    for k in range(4): sh("echo '//MINE' >> node_modules/react/index.js && rm -r node_modules/.bin && npm rebuild", at); edits.append(pause())
    print(f'{name:6} npm ci (in question, of all, in order, ms, late): {own} | edit, then npm rebuild: {edits}', flush=True)

print('== what stays and what goes', flush=True)
for made, label, line, at in waiting:
    time.sleep(max(0, made + 660 - time.time())); r = sh(line, at, ok='fails' not in label and 'the same' not in label); time.sleep(0.05); said = []
    for build in (OLD_SAYS, NEW_SAYS):
        _, _, _, text = start([build, at]); v = [l.split('\t') for l in text.split('\n') if l.startswith('VERDICT')]; mine = [y for y in v if y[2].strip("'") == f'{at}/node_modules'] or [['', 'none', '', text[-200:]]]
        said.append(f'{mine[0][1]} {mine[0][3][:210]}')
    print(f'{label:44} exit {r.returncode} before {said[0]} | now {said[1]}', flush=True)
