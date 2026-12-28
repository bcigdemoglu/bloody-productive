"""How long npm takes from its first link to its own list, when packages have install scripts. On machines that GitHub throws away.
Everything is in a new folder, home included. python3 end.py"""
import json, os, subprocess, sys, time
assert os.environ.get('GITHUB_ACTIONS') == 'true', 'only on machines that GitHub throws away'
MAC = sys.platform == 'darwin'; T = os.path.realpath(os.environ['RUNNER_TEMP']) + '/scripts'; os.makedirs(T + '/home'); START = time.time()
ENV = dict(os.environ, HOME=T + '/home', npm_config_audit='false', npm_config_fund='false', npm_config_loglevel='error', npm_config_update_notifier='false')
def sh(line, cwd=T, limit=400):
    try: r = subprocess.run(['bash', '-c', line], cwd=cwd, env=ENV, capture_output=True, text=True, errors='replace', timeout=limit)
    except subprocess.TimeoutExpired: return 1, 'too slow'
    return r.returncode, r.stdout + r.stderr
SETS = ['vite@5 esbuild@0.21.5 firebase@11', '@angular/cli@17 @angular-devkit/build-angular@17 @angular/core@17 firebase@10', 'nx@19 @nx/js@19', '@nestjs/cli@10 @nestjs/core@10 @swc/core@1.7', 'sharp@0.32.6 lodash which', 'better-sqlite3@11 rimraf',
    'bcrypt@5 rimraf', 'sqlite3@5 rimraf', 'canvas@2 rimraf', 'puppeteer@22 rimraf', 'electron@31 rimraf', 'cypress@13 vite@5', 'firebase-tools@13', 'vue-demi@0.14 vue@2.7 @vueuse/core@9 vite@4', 'protobufjs@7 core-js@3 es5-ext@0.10.64 rimraf', 'next@14 react@18 react-dom@18 sharp@0.33',
    'tree-sitter@0.21 rimraf', '@parcel/watcher@2 lmdb@3 msgpackr-extract@3 rimraf', 'argon2@0.40 rimraf', 'prisma@5 @prisma/client@5', 'electron@31 electron-builder@24 vite@5 firebase@11', 'puppeteer@22 cypress@13 vite@5 firebase@11']
def birth(p): s = os.lstat(p); return s.st_birthtime if MAC else float(subprocess.run(['stat', '-c', '%.9W', p], capture_output=True, text=True).stdout)
def last_change(at):
    """When a script last changed something in a package, in seconds after the first link, and in which one."""
    last = (0, '')
    for d, dirs, files in os.walk(at):
        if d == at: dirs[:] = [x for x in dirs if not x.startswith('.')]
        for f in files:
            c = os.lstat(d + '/' + f).st_ctime
            if c > last[0]: last = (c, os.path.relpath(d, at))
    return last
print(sh('uname -a; node --version; npm --version; nproc')[1], flush=True)
for npm in ('10', '11'):
    sh(f'npm install --prefix {T}/npm{npm} npm@{npm}'); run = f'{T}/npm{npm}/node_modules/.bin/npm'
    for i, s in enumerate(SETS):
        if time.time() - START > 60 * 25: print('no time for', npm, s); continue
        at = f'{T}/{npm}-{i}'; os.makedirs(at); got = []; open(at + '/package.json', 'w').write('{"name":"p","version":"1.0.0"}')
        for how in (f'{run} install {s}', f'{run} ci', f'{run} ci --foreground-scripts'):
            t = time.time(); code, text = sh(how, at); took = time.time() - t
            if code: got.append('fails ' + ' '.join(text.split())[-160:]); continue
            m = at + '/node_modules'; links = [birth(f'{m}/.bin/{x}') for x in os.listdir(m + '/.bin')]; first = min(links); c, where = last_change(m)
            got.append(f'{birth(m + "/.package-lock.json") - first:.2f} s of {took:.1f}, last change in {where[:40]} after {c - first:.2f}')
        have = json.load(open(at + '/node_modules/.package-lock.json'))['packages'] if os.path.exists(at + '/node_modules/.package-lock.json') else {}
        print(f'npm {npm} | {s} | {len(have)} packages, {sum(1 for p in have.values() if p.get("hasInstallScript"))} with a script | install: ' + ' | ci: '.join(got), flush=True)
        sh(f'rm -rf {at}') if at.startswith(T + '/') else None
