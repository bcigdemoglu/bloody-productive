#!/usr/bin/env python3
# Throwaway. Takes the small tests as they were and as they are with the cure, and times the one that hung once:
# 1. beside what another test has running while it starts its program, 2. in whole rounds of all small tests, as root.
import os, re, shutil, subprocess, sys, threading, time
here = os.path.dirname(os.path.abspath(__file__)); top = os.path.dirname(os.path.dirname(here))
SLOW = 15
env = dict(os.environ, BLOOD_NO_VERDICT_CACHE='1')
def say(*a): print(*a, flush=True)
say(subprocess.run('uname -a; nproc; free -m; id -u', shell=True, capture_output=True, text=True).stdout)
def exes():
    for p in os.listdir('/proc'):
        if p.isdigit():
            try: yield int(p), os.readlink('/proc/%s/exe' % p)
            except OSError: pass
def age(p):
    try:
        s = open('/proc/%d/stat' % p).read(); f = s[s.rindex(')') + 2:].split()
        return float(open('/proc/uptime').read().split()[0]) - int(f[19]) / os.sysconf('SC_CLK_TCK')
    except (OSError, ValueError): return 0
def rounds(tag, folder, words, keep=None):
    tmp = '/tmp/hang-' + tag; os.makedirs(tmp, exist_ok=True); slow = {}; over = threading.Event()
    def watch():
        while not over.is_set():
            for p, e in exes():
                if not (e.startswith(tmp) and e.split(' ')[0].endswith('.bin')): continue
                if keep and not os.path.exists(keep): shutil.copy('/proc/%d/exe' % p, keep)
                a = age(p)
                if a > SLOW:
                    if p not in slow:
                        line = open('/proc/%d/cmdline' % p).read().replace('\0', ' ')[-20:]
                        st = subprocess.run('grep -E "State|VmRSS|Threads" /proc/%d/status; ls -l /proc/%d/fd | tail -n +2 | sed "s/.*[0-9] \\([0-9]* ->\\)/\\1/"' % (p, p), shell=True, capture_output=True, text=True).stdout
                        stack = subprocess.run('timeout 20 gdb -p %d -batch -ex bt 2>/dev/null | grep "^#" | sed "s/\\$[0-9a-f]* .*//;s/^\\(.\\{110\\}\\).*/\\1/"' % p, shell=True, capture_output=True, text=True).stdout
                        slow[p] = [line, a, ' | '.join(st.split('\n')) + '\n' + stack]
                    slow[p][1] = a
            time.sleep(0.05 if keep else 0.3)
    w = threading.Thread(target=watch); w.start(); t = time.time()
    r = subprocess.run(['blood', 'test', '--timeout', '200', '--show-output'] + words, cwd=folder, env=dict(env, TMPDIR=tmp), capture_output=True, text=True)
    took = time.time() - t; over.set(); w.join(); last = [l for l in (r.stdout + r.stderr).split('\n') if 'picked=' in l]
    say('%s: %.1f s, %s' % (tag, took, last))
    for l in (r.stdout + r.stderr).split('\n'):
        if 'fail' in l and 'cases' in l or 'timeout' in l: say('   ' + l[:300])
    for s in slow.values(): say('   test %s ran for about %.0f s: %s' % (s[0], s[1], s[2]))
    shutil.rmtree(tmp, ignore_errors=True)
for v in ('before', 'cured'):
    shutil.copytree(top + '/hound', '/var/tmp/v/%s/hound' % v)
    if v == 'before':
        f = '/var/tmp/v/before/hound/linux_use.blood'; s = open(f).read(); n = s.replace('names_of(name, DEEP)', 'names_of(name)'); assert s != n; open(f, 'w').write(n)
    rounds('one-' + v, '/var/tmp/v/%s/hound' % v, ['-k', 'by its name there'], '/var/tmp/v/%s.bin' % v)
os.makedirs('/tmp/m', exist_ok=True)
for v in ('cured', 'before'):
    for which in ('p', 'b'):
        for n in range(2):
            say(v, subprocess.run([sys.executable, here + '/moment.py', which, '1.5', '280', '/var/tmp/v/%s.bin' % v, '0'], env=dict(env, TMPDIR='/tmp/m'), capture_output=True, text=True).stdout.strip())
for v, most in (('before', 420), ('cured', 200)):
    end = time.time() + most; n = 0
    while time.time() < end: n += 1; rounds('all-%s-%d' % (v, n), '/var/tmp/v/%s/hound' % v, [])
