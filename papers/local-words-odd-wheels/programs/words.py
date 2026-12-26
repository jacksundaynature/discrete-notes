"""The two explicit 2-local words, checked against the definitions for s, r up to 300."""
from member import check, cycle, cone, path

def cycle_word(s):            # letters 0..s-1
    return tuple(c for i in range(s-1) for c in (i+1, i)), tuple(range(s))

def fan_word(r):              # path letters 1..r, hub 0
    Bpairs=[tuple(x for x in (m+1,m) if x<=r) for m in range(1,r+1,2)]        # (2,1)(4,3)...
    Apairs=[tuple(x for x in (m,m+1) if x<=r) for m in range(2,r+1,2)][::-1]  # ...(4,5)(2,3)
    A=[x for p in Apairs for x in p]+[1]
    B=[x for p in Bpairs for x in p]
    return tuple(A+[0]+B), tuple(range(r+1))

def fan(r):                   # hub 0, path 1..r
    edges={(0,i) for i in range(1,r+1)}|{(i,i+1) for i in range(1,r)}
    return r+1, frozenset(edges|{(b,a) for a,b in edges})

def rejected(n,adj,w,o):
    try: check(n,adj,2,w,o); return False
    except AssertionError: return True

for s in range(3,301): check(*cycle(s),2,*cycle_word(s))
print("cycles C_s, 3<=s<=300: words represent and are 2-local")
for r in range(1,301): check(*fan(r),2,*fan_word(r))
print("fans K1+P_r, 1<=r<=300: words represent and are 2-local")
# controls: damaged input must be rejected
w,o=cycle_word(9); print("control swapped letters rejected:",rejected(*cycle(9),(w[1],w[0])+w[2:],o))
w,o=fan_word(9); print("control without hub rejected:",rejected(*fan(9),tuple(c for c in w if c),o))
n,a=fan(9); print("control extra edge rejected:",rejected(n,a|{(1,3),(3,1)},w,o))
print("control bad marking order rejected:",rejected(n,a,w,(1,5,9,3,7,0,2,4,6,8)))
