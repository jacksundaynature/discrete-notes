"""Construct witnesses directly. Compute each prefix outcome in reading order."""
from itertools import product


def words(alphabet, length):
    return map(''.join, product(alphabet, repeat=length))


def play(u, n, legal):
    b = [0]*n
    for i in range(n, len(u)+1):
        b.append(int(not b[i-n] and legal(u[i-n:i])))
    return b


def sparse(n):
    def legal(s):
        return s.find('1') == s.rfind('1')

    found = set()
    for x in words('01', n):
        u = '0'*n
        for i, symbol in enumerate(x):
            if symbol == '0':
                block = ['0']*(4*n)
                block[n+i] = block[2*n+i-1] = '1'
                u += ''.join(block)
        require(play(u+'0'*(n-1), n, legal)[-n:] == list(map(int, x)))
        for split in range(n):
            w = ['0']*(n-1)
            if split:
                w[split-1] = '1'
            v = u + ''.join(w)
            b = play(v, n, legal)
            signature = [b[-1]]
            for j in range(1, n):
                for z in ('0'*j, '1'+'0'*(j-1)):
                    signature.append(play(v+z, n, legal)[-1])
            signature.append(play(v+'0'*n, n, legal)[-1])
            found.add(bytes(signature))
    require(len(found) == (n+1)*2**(n-1))
    print(n, len(found))


def legal_dense(s):
    a = s[-1]
    if a == '0':
        return (s[0] == '0') == (s[-2] != '0')
    # Count the terminal copies inside the tail, using string stripping.
    index = len(s) - len(s[1:].rstrip(a))
    return (s[0] == '0') == (s[index-1] == a)


def dense(q, n):
    alphabet = '0123456789'[:q]
    seen = set()
    short = set()
    for bits in words('01', n-3):
        b = '00' + bits
        # Find a zero preceding each target, working back at most j-1 steps.
        js = [max((j for j in range(2, t) if j > t-j and b[j-2]=='0'),
                  default=None) for t in range(3, n)]
        if None in js:
            continue
        for letter in '01':
            for tail in words(alphabet, n-3):
                w = '0'+letter+tail
                u = w
                for bit in reversed(b):
                    u = ('0' if legal_dense('0'+u[:n-1]) == int(bit) else '1') + u
                require(play(u, n, legal_dense)[n:] == list(map(int, b)))
                def test(z):
                    return play(u+z, n, legal_dense)[-1]
                pairs = [(test('0'*j), test('0'*(j-2)+'10')) for j in range(2, n)]
                require([int(pair==(0, 0)) for pair in pairs] == list(map(int, b[:-1])))
                require(test('1'+'0'*(n-1)) == 1-int(b[-1]))
                decoded = '0'+str(pairs[0][0])
                for t, j in enumerate(js, 3):
                    r = t-j
                    matches = [a for a in alphabet[1:]
                               if test('0'*(j-r)+a*r) != pairs[j-2][0]]
                    require(len(matches) <= 1)
                    decoded += matches[0] if matches else '0'
                require(decoded == w)
                seen.add((b, decoded))
                direct = tuple(test('0'*(j-1)+a) for j in range(2, n-1)
                               for a in alphabet[1:])
                short.add((b, tuple(pairs), direct))
    require(len(seen) >= (2*q)**(n-3))
    # Removing all r >= 2 probes must cause a collision from n=6 on.
    require(len(short) < len(seen) if n >= 6 else len(short) == len(seen))
    print(q, n, len(seen), len(short))


def require(ok):
    if not ok:
        raise AssertionError("verification failed")


if __name__ == '__main__':
    print('n sparse signatures')
    for n in range(2, 10):
        sparse(n)
    print('q n recovered restricted')
    for q, limit in [(2, 10), (3, 7), (4, 6)]:
        for n in range(4, limit+1):
            dense(q, n)
