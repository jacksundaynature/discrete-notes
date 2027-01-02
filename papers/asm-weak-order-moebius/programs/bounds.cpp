// Single intervals [x,z] given by families of subsets: sizes and values of mu (Theorem 2 (b), Propositions 9 and 10).
#include "orbits.h"
int main(){ struct E{const char*name;int k;const char*x;const char*z;int want;}; vector<E> L={
 {"ASM_6, A",6,"5|46|246|2456|13456","",-2},
 {"ASM_8, B",8,"5|47|368|2468|24568|134578|1234578","",-3},
 {"family, m=7",7,"5|2457|134567|146|37","1|1234|123457|123|13",-3},
 {"family, m=8",8,"1567|12457|7|1268|2345|1345678","1234|12345|2|1234|1234|1234568",6},
 {"family, m=4",4,"2|124|34","1|123|13",-1} }; bool ok=true;
 for(auto&e:L){ Fam x=parse(e.x); Orbit o(x,e.k); o.moebius(); int z=*e.z?o.id.at(parse(e.z)):o.top; int s=0; for(size_t a=0;a<o.el.size();a++)s+=o.le(a,z); auto K=o.K(z); printf("%-12s x=%s z=%s: elements >= x %zu, elements of [x,z] %d, mu(x,z)=%d, predicted %d, K_x(z) facets:",e.name,show(x,e.k).c_str(),show(o.el[z],e.k).c_str(),o.el.size(),s,o.mu[z],o.predicted(z)); for(int J:K){bool m=true;for(int Q:K)if(Q!=J&&(Q&J)==J)m=false; if(m){printf(" ");for(int i=1;i<e.k;i++)if(J>>i&1)printf("%d",i);}} puts(""); ok&=o.mu[z]==e.want; }
 return !ok; }
