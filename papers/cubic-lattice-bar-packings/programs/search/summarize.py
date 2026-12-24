"""reads logs/ and confirms the coverage used in Section 7 of paper.md: every index n<=51, cyclic and non-cyclic quotients, no time-outs."""
import re,sys
c=re.findall(r' n (\d+) k (\d+) .*timeouts (\d+)',open('logs/cyc_m3.log').read())
b=re.findall(r'^n (\d+) kmax \d+ vectors \d+ timeouts 0 found None',open('logs/better_m3.log').read(),re.M)
s=re.findall(r'n (\d+) kmax \d+ lattices \d+ short \d+ timeouts 0 best None',open('logs/sublat_m3.log').read())
nc=[n for n in range(6,52) if any(n%(p*p)==0 for p in range(2,8))]
ok=[int(x[0]) for x in c]==list(range(5,41)) and all(x[2]=='0' for x in c) and min(3*int(k)*40-21*int(n) for n,k,_ in c)==0 and [n for n,k,_ in c if 3*int(k)*40==21*int(n)]==['40']
ok&=[int(x) for x in b]==list(range(41,52)) and [int(x) for x in s]==nc and 'unexpected' not in open('logs/better_m3.log').read()+open('logs/sublat_m3.log').read()
ctl=[(int(a),int(k)) for a,k in re.findall(r'mode all m 3 n (\d+) .*?best \((\d+),',open('logs/sublat_control.log').read())]
cy={int(n):int(k) for n,k,_ in c};ok&=len(ctl)==9 and all(cy[n]==k for n,k in ctl)
print('cyclic 5..40:',len(c),' cyclic 41..51, none below 21/40:',len(b),' non-cyclic, none below 21/40:',s);print('control, all lattices of index 14..22 against cyclic minima:',ctl);print('OK' if ok else 'FAILED');sys.exit(0 if ok else 1)
