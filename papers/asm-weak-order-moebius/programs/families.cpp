// Theorem 3 (a), first program. All orbits of families of subsets of [k], up to isomorphism of the action with a marked start:
// add the subsets one at a time, identify orbits by their transition table. Then mu(x,z) for the start x and all z.
#include "orbits.h"
int main(int c,char**v){ int k=atoi(v[1]); map<vector<int>,Fam> L; auto table=[&](const Orbit&o){vector<int>t;for(auto&u:o.nx)t.insert(t.end(),u.begin()+1,u.end());return t;}; Fam e; L[table(Orbit(e,k))]=e;
 for(int m=1;m<(1<<k)-1;m++){ vector<Fam> cur; for(auto&p:L)cur.push_back(p.second); for(auto f:cur){ f.push_back(m); Orbit o(f,k); L.emplace(table(o),f);} }
 map<int,long> H,X; long n=0,nc=0; for(auto&p:L){ Orbit o(p.second,k); o.moebius(); for(size_t z=0;z<o.el.size();z++){H[o.mu[z]]++;n++; if(z){ if(!o.cone(o.K(z)))nc++; if(o.mu[z]!=o.predicted(z))X[o.mu[z]]++; } } }
 printf("k=%d: different orbits %zu, intervals [x,z] %ld, values of mu:",k,L.size(),n); for(auto&p:H)printf(" %d:%ld",p.first,p.second); long t=0;for(auto&p:X)t+=p.second; printf("\n  complexes K_x(z), z>x, that are not cones: %ld; mu(x,z) differs from the predicted value: %ld\n",nc,t); return H.begin()->first<-1||H.rbegin()->first>1; }
