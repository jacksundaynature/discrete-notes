// Row certificates over the prime field of order 65537.
#include <array>
#include <cstdint>
#include <iostream>
#include <random>
#include <stdexcept>
#include <vector>
using namespace std;
const int p=65537;
using Vec=array<int,4>;
using Row=vector<int>;
int mul(int a,int b) { return int(int64_t(a)*b%p); }
int sub(int a,int b) { return a<b ? a-b+p : a-b; }
int inverse(int a) {
    const int original=a;
    int r=1;
    for (int e=p-2;e;e>>=1) {
        if (e&1) r=mul(r,a);
        a=mul(a,a);
    }
    if (mul(r,original)!=1) throw runtime_error("inverse");
    return r;
}
Vec step(Vec a, const Vec& y) {
    int sum=(a[0]+a[1]+a[2]+a[3])%p;
    for (int c=0;c<4;c++) a[c]=mul(y[c],sub(sum,a[c]));
    return a;
}
Vec mark(Vec a, const Vec& f) {
    for (int c=0;c<4;c++) a[c]=mul(a[c],f[c]);
    return a;
}
int inner(Vec a, Vec b) {
    int s=0;
    for (int c=0;c<4;c++) s+=mul(a[c],b[c]);
    return s%p;
}
Row sample(int k, Vec y, Vec f) {
    vector<Vec> prefix(k);
    prefix[0]=y;
    for (int i=1;i<k;i++) prefix[i]=step(prefix[i-1],y);
    vector<Vec> tail(k);
    for (int j=0;j<k;j++) {
        Vec back={1,1,1,1};
        if (j+1<k) back=step(prefix[k-2-j],Vec{1,1,1,1});
        tail[j]=mark(back,f);
    }
    Row row;
    int m=k/2;
    for (int i=0;i<m-1;i++) {
        Vec v=mark(prefix[i],f);
        vector<int> corr(k);
        for (int j=i+1;j<k;j++) {
            v=step(v,y);
            corr[j]=inner(v,tail[j]);
        }
        for (int j=i+1;j<m;j++) row.push_back(sub(corr[j],corr[k-1-j]));
    }
    return row;
}
int rank_test(int k,Vec f) {
    int m=k/2, d=m*(m-1)/2;
    mt19937 rng(20261227+k);
    vector<Row> rows;
    for (int i=0;i<d+8;i++) {
        Vec weights{};
        for (int& a:weights) a=1+rng()%(p-1);
        rows.push_back(sample(k,weights,f));
    }
    int rank=0;
    for (int j=0;j<d;j++) {
        int pivot=rank;
        while (pivot<d+8 && rows[pivot][j]==0) ++pivot;
        if (pivot==d+8) continue;
        swap(rows[rank],rows[pivot]);
        int u=inverse(rows[rank][j]);
        for (int i=rank+1;i<d+8;i++) {
            int v=mul(u,rows[i][j]);
            for (int l=j;l<d;l++)
                rows[i][l]=sub(rows[i][l],mul(v,rows[rank][l]));
        }
        ++rank;
    }
    return rank;
}
int main() {
    int control=rank_test(10,{1,1,1,1});
    cout<<"constant score k=10 rank "<<control<<" of 10\n";
    if (control!=0) throw runtime_error("control");
    int sum=0;
    for (int k=4;k<=64;k++) {
        int d=(k/2)*(k/2-1)/2;
        int r=rank_test(k,{0,1,2,3});
        cout<<k<<" "<<d<<" "<<r<<endl;
        if (r!=d) throw runtime_error("rank defect");
        sum+=r;
    }
    cout<<"sum "<<sum<<"\n";
}
