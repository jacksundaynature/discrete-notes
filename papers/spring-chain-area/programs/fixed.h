#include <gmpxx.h>
#include <cstdio>
#include <cassert>
#include <cstdlib>
#include <iostream>
using namespace std;
using Z=mpz_class;
const int P=288, L=68, S=32;
Z U=Z(1)<<P, pi;
Z mul(const Z& a,const Z& b){return (a*b)>>P;}
Z ataninv(int q){
 Z x=U/q,r=0; for(int k=0;x!=0;k++){r+=(k%2?-x:x)/(2*k+1);x/=q*q;}return r;
}
Z cs(int a,int b){
 a=(a%(2*b)+2*b)%(2*b);if(a>b)a=2*b-a;if(2*a>b)return -cs(b-a,b);
 Z x=pi*a/b,y=-mul(x,x),t=U,r=U;
 for(int k=1;k<=48;k++){t=mul(y,t)/((2*k)*(2*k-1));r+=t;}
 return r;
}

