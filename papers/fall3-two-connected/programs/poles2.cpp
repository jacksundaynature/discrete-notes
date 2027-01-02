// Second check of Claim B (poles), sharing no code with poles.cpp. For each of the 8192 subsets S and each of
// the 30 boundary states the vertices are joined one after another (tables over the open half-edges, no backtracking).
#include <algorithm>
#include <cstdio>
#include <cstdlib>
#include <map>
#include <set>
#include <vector>
using std::vector; typedef std::pair<int,int> H; typedef vector<int> T; // a half-edge state is 3*own+seen in 0..8, own!=seen
int main(int c,char**a){ int part=atoi(a[1]),parts=atoi(a[2]); int line[7][3]; for(int k=0;k<7;k++){line[k][0]=k;line[k][1]=(k+1)%7;line[k][2]=(k+3)%7;}
  vector<vector<int>> nb(14); for(int k=0;k<7;k++) for(int p:line[k]){nb[p].push_back(7+k);nb[7+k].push_back(p);}
  vector<T> vert,pole; vector<int> half; for(int h=0;h<9;h++) if(h/3!=h%3) half.push_back(h);
  for(int x:half)for(int y:half)for(int z:half){ std::set<int> o={x/3,y/3,z/3},s={x%3,y%3,z%3}; if(o.size()==1&&s.size()==2) vert.push_back({x,y,z}); if(o.size()>1&&!(o.size()==3&&s.size()==3)) pole.push_back({x,y,z}); }
  vector<int> order(nb[0].begin(),nb[0].end()); { std::set<int> in(order.begin(),order.end()); while(order.size()<13){ int b=-1,bs=-1; for(int v=1;v<14;v++) if(!in.count(v)){int s=0;for(int w:nb[v]) s+=in.count(w); if(s>bs){bs=s;b=v;}} in.insert(b); order.push_back(b);} }
  vector<T> want; for(const T&t:pole) if(t[0]==1) want.push_back(t); if(want.size()!=30) return 1;
  long done=0,bad=0;
  for(int bits=part;bits<8192;bits+=parts) for(const T&bd:want){ vector<H> open; vector<T> cur(1);
    for(size_t step=0;step<order.size();step++){ int v=order[step]; const vector<T>&rel=(bits>>(v-1)&1)?pole:vert; vector<int> gj,gi,fj; int port=-1;
      for(int j=0;j<3;j++){ if(nb[v][j]==0){port=j;continue;} auto it=std::find(open.begin(),open.end(),H(nb[v][j],v)); if(it!=open.end()){gj.push_back(j);gi.push_back(it-open.begin());} else fj.push_back(j); }
      std::map<T,std::set<T>> tab; for(const T&t:rel){ if(port>=0&&t[port]!=bd[step]) continue; T k,f; for(int j:gj) k.push_back(t[j]); for(int j:fj) f.push_back(t[j]); tab[k].insert(f); }
      vector<int> keep; for(int i=0;i<(int)open.size();i++) if(std::find(gi.begin(),gi.end(),i)==gi.end()) keep.push_back(i);
      size_t size=1; for(size_t i=0;i<keep.size()+fj.size();i++) size*=9; static vector<char> mark; static vector<size_t> used; if(mark.size()<size) mark.resize(size,0); for(size_t q:used) mark[q]=0; used.clear(); vector<T> nx;
      for(const T&s:cur){ T k; for(int i:gi) k.push_back(s[i]%3*3+s[i]/3); auto it=tab.find(k); if(it==tab.end()) continue; size_t code0=0; for(int i:keep) code0=code0*9+s[i];
        for(const T&f:it->second){ size_t code=code0; for(int x:f) code=code*9+x; if(!mark[code]){ mark[code]=1; used.push_back(code); T n; for(int i:keep) n.push_back(s[i]); n.insert(n.end(),f.begin(),f.end()); nx.push_back(n);} } }
      vector<H> no; for(int i:keep) no.push_back(open[i]); for(int j:fj) no.push_back(H(v,nb[v][j])); open.swap(no); cur.swap(nx); }
    done++; if(cur.empty()) bad++; }
  printf("cases %ld, failures %ld\n",done,bad); }
