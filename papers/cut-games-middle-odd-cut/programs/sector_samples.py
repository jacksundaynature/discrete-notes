"""Numerical observation only (no proof): periods at sample points inside the sectors k/(k+1) < d/x < (k+1)/(k+2), k=1..14.
Samples: x = 6(k+1)(k+2) and x+2k+2; d = the integer part of x(k/(k+1)+(k+1)/(k+2))/2 (computed as below), plus 1 if that is even; y=3x-d.
`fast` computes g(0),...,g(N-1) with the least-sum rule; N = f*x for f = 45, 90, 150, 290, 560 in this order while f*x <= 230000. The first N is used for
which some p <= N/2 satisfies g(i+p)-g(i) = g(p)-g(0) > 0 for all i < N-p; the least such p is printed."""
import os,subprocess
D=os.path.dirname(os.path.abspath(__file__))
for k in range(1,15):
    for x in (6*(k+1)*(k+2),6*(k+1)*(k+2)+2*k+2):
        d=(x*k//(k+1)+x*(k+1)//(k+2))//2
        if d%2==0: d+=1
        line='no period found';N=0
        for f in (45,90,150,290,560):
            if x*f>230000: break
            N=x*f;r=subprocess.run([D+'/fast',str(N),str(x),str(3*x-d)],capture_output=True,text=True).stdout.split()
            if len(r)==4: line=f'p={r[2]} s={r[3]} p/x={int(r[2])/x:.4f}';break
        print(f'k={k} x={x} d={d} y={3*x-d} N={N}: {line}',flush=True)
