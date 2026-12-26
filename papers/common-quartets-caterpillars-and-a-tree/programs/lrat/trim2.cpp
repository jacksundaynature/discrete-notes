// Preprocessing of an LRAT proof (text form, steps by unit propagation only) for a checker that numbers the added clauses by their position:
// keeps only the steps that the empty clause needs, numbers them m+1, m+2, ..., and adds deletions after the last use.  Binary LRAT output.
// The proof stays in the file; only the offsets of the steps are in memory (trim.cpp keeps all of it in memory; the output is the same).
// Nothing here has to be trusted: the result is checked by the checker that reads it.     usage: trim2 M PROOF.lrat OUT.lrat
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <cstdint>
#include <unistd.h>
#include <fcntl.h>
using namespace std; typedef uint32_t u; typedef uint64_t U;
static int fd; static FILE*out; static const size_t WS=64u<<20; static vector<char> buf(WS); static U ws=0,we=0;
static void load(U a){ size_t n=0; while(n<WS){ ssize_t r=pread(fd,&buf[n],WS-n,a+n); if(r<0) exit(2); if(!r) break; n+=r; } ws=a; we=a+n; }
static inline int at(U p){ if(p<ws||p>=we){ load(p); if(p>=we) return -1; } return buf[p-ws]; }
static void put(U x){ while(x>127){ putc((x&127)|128,out); x>>=7; } putc((int)x,out); }
static void lit(long l){ put(l>0?2ull*l:2ull*(-l)+1); }
static vector<long> C,H;                                      // literals and hints of the step read last
static long step(U p){ C.clear(); H.clear(); long id=0; int ch=at(p); while(ch>='0'&&ch<='9'){ id=id*10+ch-'0'; ch=at(++p); } if(ch!=' '){ fprintf(stderr,"format\n"); exit(2); }
 for(int part=0;part<2;){ ch=at(++p); bool neg=ch=='-'; if(neg) ch=at(++p); if(ch<'0'||ch>'9'){ fprintf(stderr,"format\n"); exit(2); } long x=0; while(ch>='0'&&ch<='9'){ x=x*10+ch-'0'; ch=at(++p); }
  if(!x) part++; else if(part&&neg){ fprintf(stderr,"RAT step\n"); exit(2); } else (part?H:C).push_back(neg?-x:x); } return id; }
int main(int c,char**v){ long m=atol(v[1]); fd=open(v[2],O_RDONLY); out=fopen(v[3],"wb"); if(fd<0||!out) return 2;
 vector<U> O; vector<u> pos; long line=0,empty=-1; U p=0; int ch;
 while((ch=at(p))!=-1){ U s=p; long id=0; while(ch>='0'&&ch<='9'){ id=id*10+ch-'0'; ch=at(++p); } if(ch!=' '){ fprintf(stderr,"format at step %ld\n",line); return 2; } ch=at(++p); bool del=ch=='d',em=ch=='0';
  while(ch!='\n'&&ch!=-1) ch=at(++p); p++; line++; if(del) continue;
  O.push_back(s); if((long)pos.size()<=id) pos.resize(id+id/4+1000,0); pos[id]=O.size(); if(em){ empty=O.size()-1; break; } }
 if(empty<0){ fprintf(stderr,"no empty clause\n"); return 1; } long n=O.size(); U end=lseek(fd,0,SEEK_END);
 vector<char> need(n,0); need[empty]=1; vector<u> last(n+m+1,0); long kept=0,hk=0;
 for(long i=n-1;i>=0;i--) if(need[i]){ if(O[i]<ws||(O[i]+(4u<<20)>we&&we<end)) load(O[i]+(4u<<20)>WS?O[i]+(4u<<20)-WS:0);   // window that ends 4 MB after the step
  step(O[i]); kept++; for(long h:H){ long k; hk++; if(h<=m) k=h; else { if(h>=(long)pos.size()||!pos[h]){ fprintf(stderr,"unknown hint\n"); return 2; } k=m+pos[h]; if(pos[h]-1>=i){ fprintf(stderr,"later hint\n"); return 2; } need[pos[h]-1]=1; } if(!last[k]) last[k]=i+1; } }
 vector<u> nu(n,0); long cur=m,used=0,dels=0,big=0; vector<u> D;
 for(long i=0;i<n;i++) if(need[i]){ step(O[i]); nu[i]=++cur; putc('a',out); put(2ull*cur); for(long l:C) lit(l); putc(0,out); D.clear();
   for(long h:H){ long k=h<=m?h:m+pos[h],x=h<=m?h:nu[pos[h]-1]; put(2ull*x); if(last[k]==i+1){ last[k]=0; D.push_back(x); if(h<=m) used++; } } putc(0,out); if((long)C.size()>big) big=C.size();
   if(!D.empty()&&i<empty){ putc('d',out); for(u x:D) put(2ull*x); putc(0,out); dels+=D.size(); } }
 fclose(out); printf("steps read %ld added %ld | kept %ld hints %ld deletions %ld original clauses used %ld longest clause %ld\n",line,n,kept,hk,dels,used,big); return 0; }
