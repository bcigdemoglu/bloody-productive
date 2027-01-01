#!/usr/bin/env python3
# usage: moment.py WHICH LIFE LIMIT COMMAND... ; runs COMMAND beside what "however long a path is..." has running for LIFE seconds while it starts its
# program. WHICH is any of: p (the program itself), b (the bash that starts it, with the script on its command line), f (that bash's fork, before exec)
import os, resource, subprocess, sys, time
which, life, limit = sys.argv[1], sys.argv[2], int(sys.argv[3])
a = os.environ['TMPDIR'] + '/gone'; names = ['%s/%d%s' % (a, i, '/1' * 1500) for i in range(40)]
r, w = os.pipe(); them = []
def go(words): them.append(subprocess.Popen(words, stdin=r, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL))
quoted = ' '.join("'%s'" % n for n in names)
if 'p' in which: go(['bash', '-c', 'read -t %s' % life, 'x'] + names)
for c in which:
    if c in 'bf': go(['bash', '-c', 'read -t %s; true || (exec bash -c "read -t 20 <> pipe" x %s)' % (life, quoted)])
time.sleep(0.2); t = time.time()
p = subprocess.Popen(sys.argv[4:], stdout=subprocess.PIPE, stderr=subprocess.STDOUT, stdin=subprocess.DEVNULL)
try: p.communicate(timeout=limit); how = 'exit %d' % p.returncode
except subprocess.TimeoutExpired: p.kill(); p.communicate(); how = 'KILLED after %d s' % limit
u = resource.getrusage(resource.RUSAGE_CHILDREN)
print('%-4s %6.2f s, %7.1f MB at most, %s' % (which, time.time() - t, u.ru_maxrss / 1024, how), flush=True)
for q in them: q.kill()
