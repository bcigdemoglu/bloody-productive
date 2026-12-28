"""What the dates say after the pretended install of our test, `fresh`, as it is and without its pause before the link. On machines that GitHub throws away."""
import os, subprocess, sys, time
assert os.environ.get('GITHUB_ACTIONS') == 'true', 'only on machines that GitHub throws away'
MAC = sys.platform == 'darwin'; T = os.path.realpath(os.environ['RUNNER_TEMP']) + '/fresh'; os.makedirs(T)
FRESH = r'''set -e; mkdir -p shop && cd shop && mkdir -p node_modules/{ms/node_modules/deep,@types/node}; for p in ms ms/node_modules/deep @types/node; do echo '{}' > node_modules/$p/package.json; echo 1 > node_modules/$p/index.js; echo 1 > node_modules/$p/old.js; done; echo '{}' > node_modules/.package-lock.json
mv node_modules ../old; mkdir -p node_modules/{ms/node_modules/deep,@types/node,.bin}; sleep 0.02; for p in ms ms/node_modules/deep @types/node; do cp ../old/$p/*.js* node_modules/$p; done; echo 3 > node_modules/ms/index.js; PAUSE ln -s ../ms/index.js node_modules/.bin/ms; ln -s ../parts/part node_modules/part; sleep 0.02; cp ../old/.package-lock.json node_modules; sleep 0.02
echo 4 > node_modules/ms/index.js; sleep 0.02; cp node_modules/.package-lock.json new; mv new node_modules/.package-lock.json'''
def st(p):
    if MAC: s = os.lstat(p); return s.st_birthtime, s.st_mtime, s.st_ctime
    return tuple(float(x) for x in subprocess.run(['stat', '-c', '%.9W %.9Y %.9Z', p], capture_output=True, text=True).stdout.split())
def one(i, pause):
    at = f'{T}/{i}'; os.makedirs(at); r = subprocess.run(['bash', '-c', FRESH.replace('PAUSE', pause)], cwd=at, capture_output=True, text=True)
    if r.returncode: print('FAILS', r.stderr[-300:]); return None
    m = at + '/shop/node_modules'; link = st(m + '/.bin/ms')[0]; files = [st(d + '/' + f) for d, dirs, fs in os.walk(m) if d != m and '/.bin' not in d for f in fs]
    folders = [st(m + '/' + p)[0] for p in ('ms', '@types/node')]; first = min(b for b, _, _ in files); last = max([w for _, w, _ in files if w <= link] or [0]); lst = st(m + '/.package-lock.json')
    return dict(gap=round((link - last) * 1000, 1), folders_first=max(folders) < first, list_ms=round((lst[0] - link) * 1000, 1), list_ok=lst[1] >= lst[0], change_before_list=max(c for _, _, c in files) < lst[0])
print(subprocess.run('uname -a; sysctl -n hw.ncpu 2>/dev/null || nproc', shell=True, capture_output=True, text=True).stdout, flush=True)
i = 0
for busy in (0, 6):
    others = [subprocess.Popen(['bash', '-c', 'while :; do for i in 1 2 3 4 5; do ls /usr > /dev/null; done; done']) for _ in range(busy)]
    for pause in ('sleep 0.02;', ''):
        got = []
        for _ in range(60): i += 1; got.append(one(i, pause))
        gaps = sorted(g['gap'] for g in got if g); odd = [g for g in got if g and not (g['folders_first'] and g['list_ok'] and g['change_before_list'])]
        print(f"{busy} others, {'with the pause' if pause else 'without it'}: from the last file to the link in ms: least {gaps[0]}, middle {gaps[len(gaps)//2]}, most {gaps[-3:]}, over 100: {sum(g >= 100 for g in gaps)} of {len(gaps)}, wrong order: {odd[:2]}", flush=True)
    for p in others: p.kill()
