# Controls: does verify55 reject damaged certificates?
import json,copy,verify55
C=json.load(open('cert55.json'))
def t(n,f):
    D=copy.deepcopy(C); f(D)
    try: verify55.main(D,True); print(n,'-> accepted')
    except (AssertionError,ZeroDivisionError) as e: print(n,'-> rejected',str(e)[:60])
t('unchanged (should be accepted)',lambda D:None)
t('x* shifted by 1e-30',lambda D:D.__setitem__('xnum',D['xnum']+D['S']//10**30))
t('G smaller than g01',lambda D:D.__setitem__('G',[92900,10**6]))
t('G larger than 1/g10',lambda D:D.__setitem__('G',[93500,10**6]))
t('one functional shrunk by 1%',lambda D:D['extra'].__setitem__(0,[int(.99*z) for z in D['extra'][0]]))
t('coefficients of one combination reduced by 1%',lambda D:D['comb'].__setitem__(0,[D['comb'][0][0],D['comb'][0][1],[[j,int(.99*c)] for j,c in D['comb'][0][2]]]))
t('one edge deleted',lambda D:D['comb'].pop())
t('eigenvector y0 perturbed by 1e-20',lambda D:D['y0'].__setitem__(0,D['y0'][0]+D['y0'][0]//10**20))
