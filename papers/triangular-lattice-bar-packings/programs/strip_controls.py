"""Controls for strip_check.cpp with a certificate for k = 4 and height 6 (bound 2/5). usage: strip_controls.py STRIP STRIP_CHECK FOLDER"""
import array, struct, subprocess, sys
strip, check, folder = sys.argv[1:]; g = folder+'/control'; n = bad = 0
W = '50000 175000 275000 275000 175000 50000 25000 75000 125000 175000 200000 175000 125000 75000 25000'.split()
subprocess.run([strip, '4', '6', '5', 'build', g], check=True, stdout=subprocess.DEVNULL)
subprocess.run([strip, '4', '6', '5', 'dump', g], input='240 60 100000 '+' '.join(W), text=True, check=True, stdout=subprocess.DEVNULL)
d = open(g+'.pot', 'rb').read(); N = struct.unpack('<Q', d[:8])[0]; K = array.array('Q', d[8:8+8*N]); P = array.array('i', d[16+8*N:])
pack = lambda K, P: struct.pack('<Q', len(K))+K.tobytes()+struct.pack('<Q', len(P))+P.tobytes()
def run(name, want, data=d, w=W, k='4', H='6', mu='100000', S='1000000'):
    global n, bad
    open(g+'.c', 'wb').write(data); r = subprocess.run([check, k, H, mu, S, g+'.c'], input=' '.join(w), text=True, capture_output=True).returncode; n += 1; bad += r != want
    if r != want: print('control %s: exit status %d, not %d' % (name, r, want))
run('unchanged', 0); run('mu+1', 1, mu='100001'); run('largest mu', 1, mu='6000000')
for m in ('6000001', '9223372036854775807', '9223372036854775808', '0', '-1', '', '1e5', '100000x'): run('mu '+m, 3, mu=m)
for z in ('0', '-1', '100000001', '9223372036854775807'): run('S '+z, 3, S=z)
for z in ('3', '13', '6x'): run('H '+z, 3, H=z)
for z in ('2', '6', '4,', '4,7'): run('k '+z, 3, k=z)
v = list(map(int, W)); z = lambda *a: [str(x+dict(a).get(i, 0)) for i, x in enumerate(v)]
run('weights moved', 1, w=z((8, -3000), (9, 3000))); run('wrong sum', 3, w=z((0, 1))); run('negative weight', 3, w=z((0, -50001), (1, 50001)))
run('weight missing', 3, w=W[:-1]); run('weight too many', 3, w=W+['0']); run('large weight', 3, w=['9223372036854775807']+W[1:])
i = N//2; j = next(j for j in range(i, N) if P[j] < 10**7); Q = P[:]; Q[j] += 10**6; L = K[:]; L[5], L[6] = L[6], L[5]
run('state removed', 3, pack(K[:i]+K[i+1:], P[:i]+P[i+1:])); run('state 0 removed', 3, pack(K[1:], P[1:])); run('potential raised', 1, pack(K, Q)); run('keys exchanged', 3, pack(L, P))
run('file cut', 3, d[:-1]); run('byte added', 3, d+b'0'); run('file empty', 3, b'')
print('strip controls: %d of %d as expected' % (n-bad, n))
