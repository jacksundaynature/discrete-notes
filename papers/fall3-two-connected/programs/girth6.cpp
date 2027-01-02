// fall 3-colourings of connected cubic bipartite graphs without 4-cycles. reads "key y,y,y ..."
#include <cstdio>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>
using namespace std;int n,nb[24][3],col[24];vector<int>seq;
bool sat(int v){int m=0;for(int w:nb[v]){if(col[w]<0)return true;m|=1<<col[w];}return m!=1&&m!=2&&m!=4;}
bool go(size_t i){if(i==seq.size())return true;int v=seq[i];for(int c=0;c<3;c++){bool ok=true;for(int w:nb[v])if(col[w]==c)ok=false;if(!ok)continue;col[v]=c;ok=sat(v);for(int w:nb[v])ok=ok&&sat(w);if(ok&&go(i+1))return true;col[v]=-1;}return false;}
int main(){string line;int tot=0,g6=0,bad=0;while(getline(cin,line)){stringstream ss(line);string t;ss>>t;n=0;vector<vector<int>>A;while(ss>>t){vector<int>r(3);sscanf(t.c_str(),"%d,%d,%d",&r[0],&r[1],&r[2]);A.push_back(r);}n=A.size();tot++;bool g=true;for(int i=0;i<n;i++)for(int k=0;k<i;k++){int s=0;for(int a:A[i])for(int b:A[k])s+=a==b;if(s>1)g=false;}if(!g)continue;g6++;
 int c[24]={0};for(int i=0;i<n;i++)for(int y:A[i]){nb[i][c[i]++]=n+y;nb[n+y][c[n+y]++]=i;}seq={0};vector<char>in(2*n,0);in[0]=1;for(size_t h=0;h<seq.size();h++)for(int w:nb[seq[h]])if(!in[w]){in[w]=1;seq.push_back(w);}for(int i=0;i<2*n;i++)col[i]=-1;
 if(!go(0)){bad++;printf("no fall 3-colouring, %d vertices:%s\n",2*n,line.substr(line.find(' ')).c_str());}}
 printf("%d vertices: %d graphs, %d without 4-cycles, %d of them without a fall 3-colouring\n",2*n,tot,g6,bad);}
