// Rooted binary trees with leaves labelled 1..n (the labels are a linear order).  A chain: x1,x2,..,x_r,z where x1 hangs
// off the path first, then x2, ...; increasing: x1<x2<..<x_r<z.  a = most x's in an increasing chain, d in a decreasing one.
// All pairs (tree, order) with a<=A, d<=D, up to isomorphism, by adding one leaf at a time (the property is hereditary).
// optional R: also every m-configuration of the unrooted tree has at most R+1 leaves.
// usage: rooted A D [cap [R [N]]]; with N all trees with N leaves are printed
#include <cstdio>
#include <cstdlib>
#include <string>
#include <vector>
#include <unordered_set>
#include <algorithm>
using namespace std; typedef unsigned char u8;
struct N{int l,r,lab,mn;}; static vector<N> t; static int A,D,R=99;
// code: postfix, leaf = label, inner = 0; child with the smaller minimum first
static int parse(const string&s){t.clear();vector<int>st;for(u8 c:s){if(c)t.push_back({-1,-1,c,c});else{int b=st.back();st.pop_back();int a=st.back();st.pop_back();t.push_back({a,b,0,min(t[a].mn,t[b].mn)});}st.push_back(t.size()-1);}return st[0];}
static u8 inc[64][34],de[64][34]; // inc[v][x]: 1+most x's using labels > x (0 if no label); de: labels < x
static u8 own[64][34];
static bool good(int n){ for(size_t v=0;v<t.size();v++){ N&w=t[v];
  if(w.l<0){for(int x=0;x<=n+1;x++){inc[v][x]=w.lab>x;de[v][x]=w.lab<x;own[v][x]=w.lab==x;}continue;}
  int a=w.l,b=w.r; for(int x=0;x<=n+1;x++)own[v][x]=own[a][x]|own[b][x];
  inc[v][n+1]=0; inc[v][n]=0; for(int x=n;x>=1;x--){ int o=own[a][x]?inc[b][x]:own[b][x]?inc[a][x]:0; int e=own[v][x]?o+1:0; inc[v][x-1]=max((int)inc[v][x],max(e,(int)max(inc[a][x-1],inc[b][x-1]))); }
  de[v][0]=0; de[v][1]=0; for(int x=1;x<=n;x++){ int o=own[a][x]?de[b][x]:own[b][x]?de[a][x]:0; int e=own[v][x]?o+1:0; de[v][x+1]=max((int)de[v][x],max(e,(int)max(de[a][x+1],de[b][x+1]))); }
  if(inc[v][0]>A+1||de[v][n+1]>D+1)return false;
  // configurations whose path turns at v: from a decreasing chain on one side to an increasing chain on the other
  if(R<99)for(int x=0;x<=n;x++){ if(de[a][x+1]&&inc[b][x]&&de[a][x+1]+inc[b][x]>R+1)return false; if(de[b][x+1]&&inc[a][x]&&de[b][x+1]+inc[a][x]>R+1)return false;
    if(x&&!own[v][x]){ if(de[a][x]&&inc[b][x]&&de[a][x]+inc[b][x]+1>R+1)return false; if(de[b][x]&&inc[a][x]&&de[b][x]+inc[a][x]+1>R+1)return false; } } } return true;}
static string code(int v){ if(t[v].l<0)return string(1,(char)t[v].lab); int a=t[v].l,b=t[v].r; if(t[a].mn>t[b].mn)swap(a,b); return code(a)+code(b)+string(1,'\0'); }
static void show(const string&s){vector<string>st;for(u8 c:s){if(c)st.push_back(to_string((int)c));else{string b=st.back();st.pop_back();string a=st.back();st.pop_back();st.push_back("("+a+","+b+")");}}puts(st[0].c_str());}
int main(int c,char**v){A=atoi(v[1]);D=atoi(v[2]);size_t cap=c>3?atol(v[3]):20000000; if(c>4)R=atoi(v[4]); vector<string>cur{string(1,'\1')},last;
 for(int n=1;;n++){ printf("n %d structures %zu\n",n,cur.size());fflush(stdout); if(c>5&&n==atoi(v[5]))for(auto&q:cur)show(q); if(cur.empty()){show(last[0]);break;} if(cur.size()>cap){puts("cap");break;}
  unordered_set<string> nx; for(auto&s:cur)for(int lab=1;lab<=n+1;lab++){ string q=s; for(auto&ch:q)if((u8)ch>=lab)ch++; 
    // insert at every node: after the postfix block of the node put (lab, 0)
    for(size_t i=0;i<q.size();i++){ string z=q.substr(0,i+1)+string(1,(char)lab)+string(1,'\0')+q.substr(i+1); int r=parse(z);
      // fix minima (children order is irrelevant for the test)
      if(good(n+1))nx.insert(code(r)); } }
  last.swap(cur); cur.assign(nx.begin(),nx.end()); } }
