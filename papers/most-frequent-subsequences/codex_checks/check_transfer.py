"""Compare the transfer generating function with subsequence counting from definition."""
from itertools import product
from math import comb

def direct(text, pattern):
    counts = [1] + [0]*len(pattern)
    for letter in text:
        for j in range(len(pattern), 0, -1):
            if pattern[j-1] == letter:
                counts[j] += counts[j-1]
    return counts[-1]

def numerator(period, pattern):
    p, length = len(period), len(pattern)
    vector = [[0]*(length+1) for _ in period]
    vector[-1][0] = 1
    for letter in pattern:
        after = [[0]*(length+1) for _ in period]
        for dest in range(p):
            if period[dest] == letter:
                for source in range(p):
                    wrap = int(dest <= source)
                    for degree in range(length+1-wrap):
                        after[dest][degree+wrap] += vector[source][degree]
        vector = after
    return [sum(row[j] for row in vector) for j in range(length+1)]

if __name__ == '__main__':
    cases = 0
    for period in ('0','01','0011','0010110110110100','11000110110001001110010001101110'):
        for length in range(7):
            for letters in product('01',repeat=length):
                pattern = ''.join(letters)
                poly = numerator(period, pattern)
                for m in range(5):
                    predicted = sum(c*comb(m-j+length,length) for j,c in enumerate(poly) if j<=m)
                    actual = direct(period*m,pattern)
                    assert actual == predicted, (period,pattern,m,actual,predicted)
                    cases += 1
    print('TRANSFER/DEFINITION PASS:', cases, 'cases; five periods; binary pattern length 0..6; m=0..4')
    period='0010110110110100'
    assert direct(period,'0') == 8
    print('BROKEN t^-1 CONTROL:', 'wrong coefficient 16 != direct count', direct(period,'0'))
