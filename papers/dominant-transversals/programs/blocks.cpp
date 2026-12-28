#include <algorithm>
#include <array>
#include <cassert>
#include <cstdio>
#include <vector>
#include <map>
using namespace std;
using Row=array<int,6>;
using Grid=array<Row,6>;
using Pat=array<unsigned,10>;
// Triples are ranked by increasing 6-bit mask. Ranks 0..9 also
// index triples of the five colours. Complements have rank 19-i.
vector<Row> perms;
vector<Grid> small, boards;
int sub[20],idx[64],count3;
int bit(int x){return 1<<x;}
int low(unsigned x){return __builtin_ctz(x);}
void gen(Grid &g,int n,int r){
 if(r==n){
   small.push_back(g);return;
 }
 for(auto &v:perms){
   if(v[r]!=r || (n==5&&v[5]!=5))continue;
   bool good=true;
   for(int i=0;i<r;i++)for(int j=0;j<n;j++)if(g[i][j]==v[j])good=false;
   if(!good)continue;
   g[r]=v;gen(g,n,r+1);
 }
}
// 5 marks the hole. Choose positions of colours in the three rows.
Pat strip(const Grid &g,int rows){
 Pat p{};
 int a=low(rows);rows^=bit(a);int b=low(rows),c=low(rows^bit(b));
 for(int i=0;i<6;i++)if(i!=a)for(int j=0;j<6;j++)if(j!=b&&j!=i&&g[a][i]!=g[b][j])
 for(int k=0;k<6;k++)if(k!=c&&k!=i&&k!=j&&g[c][k]!=g[a][i]&&g[c][k]!=g[b][j])
 p[idx[bit(g[a][i])+bit(g[b][j])+bit(g[c][k])]]|=bit(idx[bit(i)+bit(j)+bit(k)]);
 return p;
}
int sizeP(const Pat&p){int w=0;for(auto m:p)w+=__builtin_popcount(m);return w;}
int main(){
 Row perm{0,1,2,3,4,5};
 do{perms.push_back(perm);}while(next_permutation(perm.begin(),perm.end()));
 for(int i=0;i<64;i++)if(__builtin_popcount(i)==3){sub[count3]=i;idx[i]=count3++;}
 Grid g{};
 gen(g,5,0);
 vector<Row> rows[6];
 for(auto p:perms)for(int i=0;i<6;i++)if(p[i]==5)rows[i].push_back(p);
 auto build=[&](auto &self,int r)->void{
   if(r==6){
     for(auto p:perms){
       Grid a{};int map[6]={},next=0;map[5]=5;
       for(int i=0;i<6;i++)for(int j=0;j<6;j++)a[i][j]=g[p[i]][p[j]];
       for(int j=1;j<6;j++)map[a[0][j]]=next++;
       for(auto &line:a)for(int &x:line)x=map[x];
       if(a<g)return;
     }
     boards.push_back(g);return;
   }
   for(auto &v:rows[r]){
     if(!r&&!is_sorted(v.begin()+1,v.end()))continue;
     bool good=true;
     for(int i=0;i<r;i++)for(int j=0;j<6;j++)if(v[j]==g[i][j])good=false;
     if(!good)continue;
     g[r]=v;self(self,r+1);
   }
 };
 build(build,0);
 printf("squares %zu boards %zu\n",small.size(),boards.size());
 vector<Pat> patterns;
 for(auto &x:boards)for(int r=0;r<20;r++)patterns.push_back(strip(x,sub[r]));
 // Y and Z are indexed on the actual shared row labels.
 map<Pat,vector<Grid>> Y,Z;
 long long total=0;
 auto complete=[&](auto &self,int r)->void{
   if(r==6){
     Y[strip(g,7)].push_back(g);
     Z[strip(g,56)].push_back(g);
     total++;
     return;
   }
   for(auto &v:rows[r]){
     bool good=true;
     for(int i=0;i<r;i++)for(int j=0;j<6;j++)if(v[j]==g[i][j])good=false;
     if(!good)continue;
     g[r]=v;
     self(self,r+1);
   }
 };
 complete(complete,0);
 printf("labelled %lld supports %zu %zu\n",total,Y.size(),Z.size());
 // Index strips under two of their points. The choice only affects speed.
 using Item=pair<const Pat,vector<Grid>>;
 vector<vector<const Item*>> buckets(40000);
 int shortest=200;
 unsigned state=17;
 for(auto &entry:Z){
   int points[200],n=0;
   for(int j=0;j<10;j++)for(int w=entry.first[j];w;w&=w-1)points[n++]=20*j+low(w);
   assert(n>=2);
   shortest=min(shortest,n);
   state=1664525U*state+1013904223U;
   int a=state%n;
   int b=(a+1+(state>>16)%(n-1))%n;
   buckets[200*points[a]+points[b]].push_back(&entry);
 }
 printf("minimum support %d\n",shortest);fflush(stdout);
 long long exceptions=0,full=0,residue=0;
 int pairs=0;
 for(auto s:small){
   vector<Row> aut;bool keep=true;
   for(auto &p:perms)if(p[5]==5){
     Grid u=s;
     for(int i=0;i<5;i++)for(int j=0;j<5;j++)u[p[i]][p[j]]=p[s[i][j]];
     if(u<s)keep=false;
     if(u==s)aut.push_back(p);
   }
   if(!keep)continue;
   int F[10][10]={};
   for(int i=0;i<5;i++)for(int j=0;j<5;j++)if(i!=j)for(int k=0;k<5;k++)if(i!=k)
   for(int l=0;l<5;l++)if(k!=l&&j!=l&&s[i][j]!=s[k][l])
     F[idx[31-bit(i)-bit(k)]][idx[31-bit(j)-bit(l)]]|=bit(idx[31-bit(s[i][j])-bit(s[k][l])]);
   for(auto &x:boards)for(auto &f:perms)if(f[5]==5){
     Row h=f;
     for(auto &p:aut){
       Row v{};for(int i=0;i<6;i++)v[i]=p[f[i]];
       h=min(h,v);
     }
     if(h<f)continue;
     pairs++;
     // join[J][W][K] lists the available column triples for Z.
     Pat join[10][20]={};
     for(int c=0;c<20;c++)for(int i=0;i<10;i++){
       int a=0;for(int r=0;r<5;r++)if(sub[i]&bit(r))a+=bit(f[r]);
       for(int v=patterns[20*(&x-boards.data())+c][i];v;v&=v-1)
       for(int j=0;j<10;j++)for(int k=F[idx[a]][j];k;k&=k-1)
         join[j][19-low(v)][low(k)]|=bit(19-c);
     }
     auto targets=[&](const Pat &y){
       Pat t{};
       for(int j=0;j<10;j++)for(int w=y[j];w;w&=w-1){
         auto &r=join[j][low(w)];
         for(int k=0;k<10;k++)t[k]|=r[k];
       }
       return t;
     };
     // Test the first split. For every miss, inspect all completions.
     for(auto &[y,extensions]:Y){
       Pat t=targets(y);
       if(sizeP(t)>200-shortest)continue;
       int allow[200],n=0;
       for(int j=0;j<10;j++)for(int w=1048575^t[j];w;w&=w-1)allow[n++]=20*j+low(w);
       for(int i=0;i<n;i++)for(int j=0;j<n;j++)
       for(auto entry:buckets[200*allow[i]+allow[j]]){
         auto &z=entry->first;
         int l=0;while(l<10&&!(z[l]&t[l]))l++;
         if(l<10)continue;
         exceptions++;
         for(auto &u:extensions)for(auto &v:entry->second){
           full++;
           int r=19;
           for(;r>=1;r--){
             auto T=targets(strip(u,sub[r]));
             auto P=strip(v,63^sub[r]);
             int k=0;while(k<10&&!(T[k]&P[k]))k++;
             if(k<10)break;
           }
           if(!r)residue++;
         }
       }
     }
   }
 }
 printf("pairs %d exceptional strip pairs %lld full pairs %lld residual %lld\n",pairs,exceptions,full,residue);
 assert(exceptions>0&&full>0&&residue==0);
}
