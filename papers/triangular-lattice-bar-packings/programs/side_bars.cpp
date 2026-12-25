// d_k exactly (integers). Only the horizontal windows of R_k need a check: every other window in R_k contains a cell of the fixed bar.
// Branch: lowest row 1<=t<=k-1 with k consecutive empty cells among (0,t)..(k-1+t,t); leftmost such window; try every bar that meets it.
// The deficiency only grows when bars are added; states are remembered by their covered set. Usage: side_bars k [incumbent] [max states]
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <bitset>
#include <unordered_set>
#include <algorithm>
using namespace std;typedef bitset<704> B;
struct Bar{int d,x,y;B c;};int k,best;size_t cap;bool over=false;vector<vector<int>>id;vector<vector<Bar>>at;vector<int>row;vector<vector<int>>ray;unordered_set<B>seen;vector<Bar>cur,wit;
int def(const B&o){int s=0;for(auto&r:ray)for(int t=1;t<k;t++)if(o[r[t]]){s+=k-t;break;}return s;}
void go(const B&o){if(over)return;int d=def(o);if(d>=best)return;if(!seen.insert(o).second)return;if(seen.size()>cap){over=true;return;}
 int T=-1,X=0;for(int t=1;t<k&&T<0;t++){int run=0;for(int x=0;x<k+t;x++){run=o[id[t][x]]?0:run+1;if(run==k){T=t;X=x-k+1;break;}}}
 if(T<0){best=d;wit=cur;return;}
 vector<pair<int,const Bar*>>c;for(int x=X;x<X+k;x++)for(auto&b:at[id[T][x]])if((b.c&o).none()){int e=def(o|b.c);if(e<best)c.push_back({e,&b});}
 sort(c.begin(),c.end(),[](auto&a,auto&b){return a.first<b.first;});const Bar*last=0;for(auto&p:c){if(p.second==last)continue;last=p.second;if(p.first>=best)break;cur.push_back(*p.second);go(o|p.second->c);cur.pop_back();}}
int main(int a,char**v){k=atoi(v[1]);best=a>2?atoi(v[2]):1<<30;cap=a>3?atoll(v[3]):3000000;int n=0;id.resize(k);for(int t=0;t<k;t++)for(int x=0;x<k+t;x++)id[t].push_back(n++);if(n>704)return 3;at.resize(n);
 int vx[4]={0,1,0,1},vy[4]={0,0,1,1};for(int d=1;d<4;d++)for(int y=-k;y<k;y++)for(int x=-2*k;x<3*k;x++){Bar b{d,x,y,B()};bool bad=false;vector<int>c;for(int u=0;u<k;u++){int X=x+u*vx[d],Y=y+u*vy[d];if(Y==0&&X>=0&&X<k)bad=true;if(Y>=0&&Y<k&&X>=0&&X<k+Y){b.c.set(id[Y][X]);c.push_back(id[Y][X]);}}if(!bad)for(int i:c)at[i].push_back(b);}
 for(int x=0;x<k;x++)for(int d=0;d<2;d++){vector<int>r(k);for(int t=0;t<k;t++)r[t]=id[t][x+d*t];ray.push_back(r);}
 B o;for(int x=0;x<k;x++)o.set(id[0][x]);go(o);
 printf("k %d d %d%s states %zu bars",k,best,over?" (state limit, not exact)":"",seen.size());for(auto&b:wit)printf(" %d:(%d,%d)",b.d,b.x,b.y);puts("");return over;}
