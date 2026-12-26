// direct test from the definition: for each word on stdin, every period m <= n/2, every start on the full circle.
// prints "n ok" or "n SQUARE start m".  no use of any structure of the word.
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
int main(void){char*l=0;size_t cap=0;long len;while((len=getline(&l,&cap,stdin))>0){while(len&&(l[len-1]=='\n'))len--;long n=len;int bad=0;long bs=0,bm=0;
  char*w=malloc(2*n);for(long i=0;i<2*n;i++)w[i]=l[i%n]-'0';
  for(long m=1;2*m<=n&&!bad;m++){long d[4]={0,0,0,0};for(long i=0;i<m;i++){d[(int)w[i]]++;d[(int)w[i+m]]--;}
    for(long s=0;s<n;s++){if(!d[0]&&!d[1]&&!d[2]&&!d[3]){bad=1;bs=s;bm=m;break;}
      d[(int)w[s]]--;d[(int)w[s+m]]+=2;d[(int)w[(s+2*m)%(2*n)]]--;}}
  if(bad)printf("%ld SQUARE %ld %ld\n",n,bs,bm);else printf("%ld ok\n",n);free(w);}return 0;}
