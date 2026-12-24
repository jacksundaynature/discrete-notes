"""Compares two files of certificates, one JSON record per line, in all fields except the running time "sec".
Usage: python3 compare_records.py new.jsonl old.jsonl"""
import sys,json
def load(f): return [{k:v for k,v in json.loads(l).items() if k!='sec'} for l in open(f)]
x,y=load(sys.argv[1]),load(sys.argv[2])
print('records',len(x),len(y),'different',sum(p!=q for p,q in zip(x,y))+abs(len(x)-len(y)))
