# Compares the output of exhaustive.c with 24^(n/7) for t <= 3n, in integers.
mx = {}
for line in open('exhaustive.out'):
    x = line.split()
    if x[0] != 'n':
        mx[int(x[0]), int(x[1])] = int(x[2])
for n in range(3, 8):
    v = max(d for (a, t), d in mx.items() if a == n and t <= 3 * n)
    print(n, 'max', v, 'max^7 <= 24^n:', v**7 <= 24**n, '| equality:', v**7 == 24**n)
print('control, violations with 23 in place of 24:', sum(t <= 3 * n and v**7 > 23**n for (n, t), v in mx.items()))
