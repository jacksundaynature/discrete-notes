// direct check: for each input word W, are W and W0 free of cyclic abelian 5-powers of period < length? all periods 1..n-1 tested
#include <iostream>
#include <string>
#include <vector>
using namespace std;
bool good(const string&w){long n=w.size();vector<int>S(6*n+1,0);for(long i=0;i<6*n;i++)S[i+1]=S[i]+(w[i%n]=='1');for(long m=1;m<n;m++)for(long s=0;s<n;s++){int q=S[s+m]-S[s];if(S[s+2*m]-S[s+m]==q&&S[s+3*m]-S[s+2*m]==q&&S[s+4*m]-S[s+3*m]==q&&S[s+5*m]-S[s+4*m]==q)return false;}return true;}
int main(){string w;while(getline(cin,w))if(!w.empty())cout<<(good(w)?"ok":"BAD")<<(good(w+"0")?" ok":" BAD")<<"\n";}
