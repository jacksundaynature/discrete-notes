"""Exact checks for the diagram on page 34."""
from fractions import Fraction as F
from math import comb
from itertools import combinations, permutations
from games import classical


def play(m, limits=(5,7,9,11)):
    # Probability of reaching the next interview, by smallest late rank.
    live = {25: F(1)}
    result = F(0)
    for t in range(1,14):
        k = m+t
        next_live = {}
        for old, mass in live.items():
            for u in range(1,k+1):
                rank = 11-m+u
                smallest = min(old,rank)
                if u == k and (t > 4 or smallest <= limits[t-1]):
                    result += mass / (m+13)
                else:
                    next_live[smallest] = next_live.get(smallest,0) + mass/k
        live = next_live
    return result


def direct(m):
    # Enumerate the ordered sample of four ranks among the first m+4 high scores.
    # If the current leader is selected, it survives the remaining nine
    # draws with probability (m+4)/d. Otherwise count later winning times.
    d = m+13
    later = sum((F(m+4, j-1) for j in range(m+5,d+1)), F(0))
    wins = alive = total = 0
    for group in combinations(range(1,m+5),4):
        early_best = max(set(range(1,m+5)).difference(group),default=0)
        for arrival in permutations(group):
            total += 1
            best = early_best
            smallest = m+5
            for t, (y, limit) in enumerate(zip(arrival, (5,7,9,11)), 1):
                smallest = min(smallest,y)
                j = smallest + 11 - m - sum(v < smallest for v in arrival[t:])
                if y > best and j <= limit:
                    wins += int(y == m+4)
                    break
                best = max(y,best)
            else:
                alive += 1
    return ((m+4)*wins + later*alive)/(total*d)


def elevate(row, degree):
    while len(row)-1 < degree:
        n = len(row)
        row = [row[0]] + [(j*row[j-1]+(n-j)*row[j])/n for j in range(1,n)] + [row[-1]]
    return row


def main():
    values = [play(m) for m in range(11, -1, -1)]
    assert values[0] == F(1885269798611,5397062711040)
    assert values[-1] == F(35201,90090)
    assert values == [direct(m) for m in range(11, -1, -1)]
    assert play(0, (5,7,9,12)) != values[-1]
    # Magnitudes in the (x-1)^(11-k) x^k basis on page 35.
    printed = [
        F(1885269798611,5397062711040), F(4661371313,1189828640),
        F(7429958203,372468096), F(81121037923,1333266480),
        F(8709570881,70543200), F(1480843127,8465184),
        F(2832259067,16039296), F(11016021,86632),
        F(8920823,139776), F(7012567,327600),
        F(7800211,1834560), F(35201,90090)
    ]
    print("k, conditional win with 11-k high, signed printed coefficient")
    for k, value in enumerate(values):
        assert comb(11,k)*value == printed[k]
        print(k, value, (-1)**(11-k)*comb(11,k)*value)
    delta = [b-a for a,b in zip(values,values[1:])]
    assert min(delta) < 0
    raised = elevate(delta,17)
    assert min(raised) == raised[15] == F(71,1044480)
    assert min(elevate(delta,16)) <= 0
    p = classical(13)[0]
    options = [classical(13+m)[0] for m in range(1,12)]
    assert p-max(options) == F(551,1009008)
    assert values[-1] < p
    print("P(13), max with positive count, gap:", p, max(options), p-max(options))
    print("Degree 10 minimum, degree 17 minimum:", min(delta), min(raised))
    print("Controls rejected endpoint optimality, all positive original differences,")
    print("degree 16 positivity and an altered last threshold.")
    print("PASS")


if __name__ == "__main__":
    main()
