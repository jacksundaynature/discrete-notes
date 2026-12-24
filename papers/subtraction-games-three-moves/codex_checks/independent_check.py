"""Independent certificate verifier for REQ-439; Python standard library only.

No import, execution, or source copying from certlib.py, prover.py, or lp.c.
All computation is single-process and single-threaded.
"""
import argparse
import copy
import hashlib
import json
import math
import random
import time
from collections import Counter, defaultdict
from pathlib import Path

FROZEN = Path(__file__).resolve().parents[1] / 'data'
HERE = Path(__file__).resolve().parent


def require(condition, message):
    if not condition:
        raise ValueError(message)


def length_polynomial(parts):
    return (sum(len(w)*x for w, x, y in parts),
            sum(len(w)*y for w, x, y in parts))


def at(affine, q):
    return affine[0]*q + affine[1]


def word(parts, q):
    return ''.join(w*(x*q+y) for w, x, y in parts)


def root_length(w):
    # Prefix-function algorithm, rather than trial over divisors.
    failure = [0]*len(w)
    for i in range(1, len(w)):
        j = failure[i-1]
        while j and w[i] != w[j]:
            j = failure[j-1]
        if w[i] == w[j]:
            j += 1
        failure[i] = j
    d = len(w)-failure[-1]
    return d if len(w) % d == 0 else len(w)


def circular_occurrences(w, marker):
    require(len(marker) <= len(w), 'marker longer than circle')
    extended = w + w[:len(marker)-1]
    return sum(extended.startswith(marker, i) for i in range(len(w)))


def structural(row):
    a, b, r, q0 = (row[k] for k in ('a', 'b', 'r', 'q1'))
    h = a+b
    require(1 <= a < b and h <= 52 and 0 <= r < h, 'domain')
    require(not (b % a == 0 and (b//a) % 2), 'excluded odd ratio')
    require(row['status'] == 'PROVED', 'status')
    require(q0 >= 0 and h*q0+r > b, 'threshold/domain')
    for w, x, y in row['U'] + row['V']:
        require(w and set(w) <= set('0123'), 'alphabet')
        require(isinstance(x, int) and isinstance(y, int), 'noninteger exponent')
        require(x >= 0 and x*q0+y >= 0, 'exponent eventually negative')
        if x:
            require(h % len(w) == 0 and len(w)*x % h == 0,
                    'segment period/slope')
    lu, lv = length_polynomial(row['U']), length_polynomial(row['V'])
    alpha, beta = row['l']
    lam, mu = row['p']
    require(lu == (alpha*h, alpha*r+beta), 'prefix affine formula')
    require(alpha >= 0 and at(lu, q0) >= 0, 'prefix positivity')
    require(lu == (0, 0) or alpha >= 1, 'positive constant prefix')
    require(lv[0] >= h and at(lv, q0) >= h*q0+r, 'tail length bound')
    if lam == 0:
        require(mu > 0 and h % mu == 0 and row['ptype'] == 'const', 'constant period')
        require(len(row['V']) == 1, 'constant period template')
        w, x, y = row['V'][0]
        require(x > 0 and len(w) == h and x*q0+y > 0, 'single h-block')
        require(root_length(w) == mu, 'block primitive root')
        require(row['minp'] == 'block primitive root', 'root description')
    else:
        require(lam == 1 and mu in (a, b), 'nonconstant period type')
        require(row['ptype'] == ('c+a' if mu == a else 'c+b'), 'period description')
        require(lv == (h, r+mu), 'tail affine formula')
        require(row['minp'].startswith('marker '), 'missing marker')
        f = row['minp'][7:]
        require(f, 'empty marker')
        for w, x, y in row['V']:
            if x:
                require(len(w)*(x*q0+y) >= 2*len(f), 'short pumped run')
                extended = w*((len(f)+len(w)-1)//len(w)+1)
                require(all(not extended.startswith(f, i) for i in range(len(w))),
                        'marker occurs inside periodic run')
        require(circular_occurrences(word(row['V'], q0), f) == 1, 'marker count')
    # All positive-slope parts that vanish at q0 become nonempty at q0+1.
    # Thereafter the final nonempty part (and its last letter) is fixed.
    for q in (q0, q0+1):
        u, v = word(row['U'], q), word(row['V'], q)
        p = lam*(h*q+r)+mu
        require(p > 0, 'nonpositive minimal period')
        if u:
            require(u[-1] != v[(p-1) % len(v)], 'prefix mismatch absent')
    return lu, lv


def segments(parts):
    """Generate (left affine coordinate, right coordinate, repeating word)."""
    result = []
    left = (0, 0)
    for w, x, y in parts:
        if x:
            right = (left[0]+len(w)*x, left[1]+len(w)*y)
            result.append((left, right, w))
            left = right
        else:
            for z in w*y:
                right = (left[0], left[1]+1)
                result.append((left, right, z))
                left = right
    return result, left


def recurrence_from_definition(a, b, c, candidate):
    """Compute from heap zero without reading candidate predecessor letters."""
    values = bytearray()
    moves = (a, b, c)
    for n, proposed in enumerate(candidate):
        mask = 0
        for d in moves:
            if n >= d:
                mask |= 1 << values[n-d]
        value = 0
        while mask & (1 << value):
            value += 1
        require(value == ord(proposed)-48, f'direct mex q/c={c}, n={n}')
        values.append(value)
    return len(values)


def certify(row):
    structural(row)
    a, b, r, q0 = (row[k] for k in ('a', 'b', 'r', 'q1'))
    h = a+b
    parts = row['U'] + row['V']*2
    spans, end = segments(parts)
    edges = {e for left, right, w in spans for e in (left, right)}
    shifts = ((0, 0), (0, a), (0, b), (h, r))
    cuts = {(e[0]+s[0], e[1]+s[1]) for e in edges for s in shifts}
    # Find Q by increasing q, independently of the author's ceiling formula.
    groups = defaultdict(list)
    for slope, intercept in cuts:
        groups[slope].append(intercept)
    extremes = [(s, min(ks), max(ks)) for s, ks in sorted(groups.items())]
    Q = q0
    while any((t-s)*Q+low-high < h
              for i, (s, _, high) in enumerate(extremes)
              for t, low, _ in extremes[i+1:]):
        Q += 1
        require(Q <= q0+1000, 'unreasonable stabilization threshold')
    candidate = word(parts, Q)
    require(len(candidate) == at(end, Q), 'layout length')
    coordinates = sorted({at(e, Q) for e in cuts if 0 <= at(e, Q) <= len(candidate)})
    require(coordinates[0] == 0 and coordinates[-1] == len(candidate), 'cut coverage')
    tests = 0
    c = h*Q+r
    for left, right in zip(coordinates, coordinates[1:]):
        for n in range(left, min(right, left+h)):
            values = {candidate[n-d] for d in (a, b, c) if n >= d}
            v = 0
            while str(v) in values:
                v += 1
            require(candidate[n] == str(v), f'symbolic mex at q={Q}, n={n}')
            tests += 1
    require((Q, len(coordinates)-1, tests) ==
            (row['Q'], row['intervals'], row['tests']), 'reported certificate statistics')
    direct_tests = 0
    # Q..Q+3 are extra finite controls; q<Q supplies the finite missing cases.
    for q in range(q0, Q+4):
        direct_tests += recurrence_from_definition(a, b, h*q+r, word(parts, q))
    # A remote parameter is only a numerical cross-check, not the uniform proof.
    far_q = q0+19
    direct_tests += recurrence_from_definition(a, b, h*far_q+r, word(parts, far_q))
    return {'Q': Q, 'representative_mex': tests, 'direct_mex': direct_tests,
            'direct_parameters': Q+4-q0+1}


def key(row):
    return tuple(row[k] for k in ('a', 'b', 'r'))


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--all', action='store_true', help='Explicit opt-in to full mex rerun')
    args = parser.parse_args()
    start = time.monotonic()
    records, hashes = [], {}
    for path in sorted(FROZEN.glob('proof_h*.jsonl')):
        raw = path.read_bytes()
        hashes[path.name] = hashlib.sha256(raw).hexdigest()
        for line, text in enumerate(raw.decode().splitlines(), 1):
            row = json.loads(text)
            row['_file'], row['_line'] = path.name, line
            records.append(row)
    expected = {(a, b, r) for a in range(1, 26) for b in range(a+1, 53-a)
                if not (b % a == 0 and (b//a) % 2) for r in range(a+b)}
    actual = [key(row) for row in records]
    require(len(actual) == len(set(actual)), 'duplicate class')
    require(set(actual) == expected, 'missing/extra class')
    for row in records:
        structural(row)
    # Stratified random sample: 12 uniformly sampled classes per available h,
    # then a random fill to 600, with no replacement and a recorded seed.
    rng = random.Random(439)
    by_h = defaultdict(list)
    for i, row in enumerate(records):
        by_h[row['a']+row['b']].append(i)
    sampled = set()
    for h, indices in sorted(by_h.items()):
        sampled.update(rng.sample(indices, min(12, len(indices))))
    rest = sorted(set(range(len(records))) - sampled)
    sampled.update(rng.sample(rest, 600-len(sampled)))
    small = {i for i, row in enumerate(records) if row['a']+row['b'] <= 20}
    selected = set(range(len(records))) if args.all else sampled | small
    report = {'records': len(records), 'pairs': len({(a, b) for a, b, r in actual}),
              'file_sha256': hashes, 'all_structural_checks': len(records),
              'sample_seed': 439, 'sample_count': len(sampled),
              'sample_h': sorted({records[i]['a']+records[i]['b'] for i in sampled}),
              'h_le_20_count': len(small), 'overlap': len(small & sampled),
              'full_certificate_count': len(selected),
              'counts_by_h': dict(sorted(Counter(a+b for a, b, r in actual).items())),
              'period_types': dict(Counter(row['ptype'] for row in records)),
              'constant_equal_h': sum(row['p'] == [0, row['a']+row['b']] for row in records),
              'noncoprime_classes': sum(math.gcd(row['a'], row['b']) > 1 for row in records),
              'max_q1': max(row['q1'] for row in records),
              'max_alpha': max(row['l'][0] for row in records),
              'all_reported_mex_total': sum(row['tests'] for row in records)}
    results = []
    for number, i in enumerate(sorted(selected), 1):
        row = records[i]
        try:
            result = certify(row)
        except Exception as exc:
            raise RuntimeError((row['_file'], row['_line'], key(row), str(exc))) from exc
        results.append({'key': key(row), 'file': row['_file'], 'line': row['_line'],
                        'sampled': i in sampled, **result})
        if number % 250 == 0:
            print(f'Passed {number}/{len(selected)} certificate classes', flush=True)
    # Corrupt a real prefix while preserving lengths and the end-marker witness.
    original = next(records[i] for i in sorted(selected) if records[i]['U'])
    broken = copy.deepcopy(original)
    old = broken['U'][0][0]
    broken['U'][0][0] = str((int(old[0])+1) % 4) + old[1:]
    structural(broken)
    try:
        certify(broken)
    except ValueError as exc:
        report['broken_control'] = {'key': key(original), 'file': original['_file'],
                                    'line': original['_line'], 'rejected': str(exc),
                                    'old_first_letter': old[0],
                                    'new_first_letter': broken['U'][0][0][0]}
    else:
        raise ValueError('broken control incorrectly accepted')
    report['checked_representative_mex'] = sum(r['representative_mex'] for r in results)
    report['checked_direct_mex'] = sum(r['direct_mex'] for r in results)
    report['checked_direct_parameters'] = sum(r['direct_parameters'] for r in results)
    report['elapsed_seconds'] = round(time.monotonic()-start, 3)
    report['pass'] = True
    (HERE/'sample_manifest.json').write_text(json.dumps(results, indent=2)+'\n')
    (HERE/'check_results.json').write_text(json.dumps(report, indent=2)+'\n')
    print(json.dumps(report, indent=2), flush=True)


if __name__ == '__main__':
    main()
