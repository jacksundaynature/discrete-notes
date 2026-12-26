import sys, subprocess, time
import importlib.util
spec = importlib.util.spec_from_file_location("st", "struct.py"); st = importlib.util.module_from_spec(spec); spec.loader.exec_module(st)
from sat import *
c = int(sys.argv[1])
for k in map(int, sys.argv[2:]):
    for m in (5, 4, 6, 3, 7, 10, 11, 9, 8, 12, 13, 15, 16, 21):
        nv, cl, v = st.structured(k, S(k), m, c)
        t = time.time()
        s = solve(nv, cl)
        if s:
            print(k, "m=%d" % m, st.rows(word(s, S(k)), m), "(%.0fs)" % (time.time() - t), flush=True)
            break
    else:
        print(k, "none")
