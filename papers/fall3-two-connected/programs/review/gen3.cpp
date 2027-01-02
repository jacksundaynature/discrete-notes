// own generator: BFS over 2-switches of bipartite cubic simple graphs, canonical form by individualisation-refinement
#include <bits/stdc++.h>
using namespace std; typedef vector<unsigned char> C; int n,V;
typedef vector<array<int,3>> G; // adjacency on 2n vertices
static C best; static bool has;
void refine(const G&g, vector<int>&c){ static unsigned key[64],srt[64]; int k=0;{unsigned long m=0;for(int x:c)m|=1ul<<x;k=__builtin_popcountl(m);}
 while(1){ for(int v=0;v<V;v++){int a=c[g[v][0]],b=c[g[v][1]],d=c[g[v][2]];if(a>b)swap(a,b);if(b>d)swap(b,d);if(a>b)swap(a,b);key[v]=(c[v]<<18)|(a<<12)|(b<<6)|d;srt[v]=key[v];}
  sort(srt,srt+V);int m=unique(srt,srt+V)-srt; for(int v=0;v<V;v++)c[v]=lower_bound(srt,srt+m,key[v])-srt; if(m==k)return; k=m;}}
void rec(const G&g, vector<int>c){ refine(g,c); vector<int>cnt(V,0); for(int x:c)cnt[x]++; int t=-1; for(int i=0;i<V;i++)if(cnt[i]>1){t=i;break;}
 if(t<0){ C code(3*V); vector<int>inv(V); for(int v=0;v<V;v++)inv[c[v]]=v; for(int i=0;i<V;i++){array<int,3>a={c[g[inv[i]][0]],c[g[inv[i]][1]],c[g[inv[i]][2]]};sort(a.begin(),a.end());for(int j=0;j<3;j++)code[3*i+j]=a[j];}
  if(!has||code<best){best=code;has=true;} return;}
 for(int v=0;v<V;v++)if(c[v]==t){ auto d=c; for(int u=0;u<V;u++)d[u]=2*c[u]+1; d[v]=2*t; 
   vector<int>s(d);sort(s.begin(),s.end());s.erase(unique(s.begin(),s.end()),s.end());for(int&x:d)x=lower_bound(s.begin(),s.end(),x)-s.begin(); rec(g,d);} }
C canon(const G&g){ C r; for(int f=0;f<2;f++){ vector<int>c(V); for(int v=0;v<V;v++)c[v]=(v<n)^f; has=false; rec(g,c); if(!f||best<r)r=best;} return r;}
bool conn(const C&x){ vector<int>s(1,0);vector<char>q(V,0);q[0]=1;int k=1;while(s.size()){int v=s.back();s.pop_back();for(int j=0;j<3;j++){int u=x[3*v+j];if(!q[u]){q[u]=1;k++;s.push_back(u);}}}return k==V;}
int main(int a,char**b){ n=atoi(b[1]);V=2*n; G g(V); vector<int>d(V,0); for(int i=0;i<n;i++)for(int j=0;j<3;j++){int w=n+(i+j)%n;g[i][j]=w;g[w][d[w]++]=i;}
 // canonical labelling puts side-0-first: colours 0..n-1 are one side
 unordered_set<string> seen; vector<C> q; size_t pos=0; time_t t0=time(0); bool fin=true; auto push=[&](const G&h){C c=canon(h);string s(c.begin(),c.end());if(seen.insert(s).second)q.push_back(c);}; long con=0; string fn=string("ck")+b[1]; if(FILE*f=fopen(fn.c_str(),"rb")){size_t m;if(fread(&pos,8,1,f)&&fread(&m,8,1,f))for(size_t i=0;i<m;i++){C c(3*V);if(fread(&c[0],1,3*V,f)){};seen.insert(string(c.begin(),c.end()));q.push_back(c);}fclose(f);} else push(g);
 while(pos<q.size()){ if(time(0)-t0>95){fin=false;break;} C x=q[pos++];
  for(int i=0;i<n;i++)for(int k=i+1;k<n;k++)for(int j=0;j<3;j++)for(int l=0;l<3;l++){ int u=x[3*i+j],w=x[3*k+l]; if(u==w)continue; bool bad=false; for(int t=0;t<3;t++){if(x[3*i+t]==w)bad=true;if(x[3*k+t]==u)bad=true;} if(bad)continue;
   G h(V); for(int v=0;v<V;v++)for(int t=0;t<3;t++)h[v][t]=x[3*v+t]; h[i][j]=w;h[k][l]=u; for(int t=0;t<3;t++){if(h[u][t]==i){h[u][t]=k;break;}} for(int t=0;t<3;t++)if(h[w][t]==k){h[w][t]=i;break;} push(h);} }
{FILE*f=fopen(fn.c_str(),"wb");size_t m=q.size();fwrite(&pos,8,1,f);fwrite(&m,8,1,f);for(auto&c:q)fwrite(&c[0],1,3*V,f);fclose(f);} fprintf(stderr,"fin=%d pos=%zu of %zu\n",fin,pos,q.size()); if(!fin)return 0;
 for(auto&x:q)if(conn(x)){con++; printf("%d",n);for(int i=0;i<n;i++)for(int j=0;j<3;j++)printf(" %d",x[3*i+j]-n);puts("");}
 fprintf(stderr,"n=%d classes(with sides)=%zu connected=%ld\n",n,seen.size(),con);}
