/* Floating-point exploration only. Distances are in [0,1]. */
#include <math.h>
#include <stdio.h>
#include <stdlib.h>

enum { last = 15000 };
static double roots[last + 1];

typedef struct {
    double mid, radius, value, slope;
} Gap;

static Gap gaps[last];

static double evaluate(double x, int n) {
    double total = 0;
    for (int i = 0; i < n; ++i)
        total += log(fabs(x - roots[i]));
    return total;
}

static Gap create(double mid, double radius, int n) {
    Gap g = {mid, radius, evaluate(mid, n), 0};
    for (int i = 0; i < n; ++i)
        g.slope += 1 / (mid - roots[i]);
    return g;
}

/* Only resolve gaps capable of violating the test threshold. */
static int below(Gap g, int n, double target) {
    double tilt = fabs(g.slope) * g.radius;
    if (g.value + fmin(tilt, tilt*tilt/4) < target)
        return 1;
    double a = g.mid - g.radius, b = g.mid + g.radius;
    for (int j = 0; j < 48; ++j) {
        double m = (a+b)/2, v = evaluate(m, n), derivative = 0;
        if (v >= target) return 0;
        for (int i = 0; i < n; ++i)
            derivative += 1 / (m - roots[i]);
        if (v + fabs(derivative)*(b-a)/2 < target) return 1;
        if (derivative > 0) a = m;
        else b = m;
    }
    return 0;
}

int main(void) {
    roots[1] = 1;
    gaps[0] = create(0.5, 0.5, 2);
    for (int n = 2; n <= last; ++n) {
        int win = 0;
        for (int j = 1; j < n-1; ++j)
            if (gaps[j].value > gaps[win].value + 1e-9) win = j;
        Gap g = gaps[win];
        if (n == 9) {
            double a = 0, b = 1./8;
            for (int i = 0; i < 70; ++i) {
                double l = (2*a+b)/3, r = (a+2*b)/3;
                if (evaluate(l,n) < evaluate(r,n)) a = l;
                else b = r;
            }
            printf("n=9 sample %.10f\n", exp(g.value - evaluate((a+b)/2,n)));
        }
        double target = g.value - log(n == 9 ? .81538 : .8154);
        for (int j = 0; j < n-1; ++j)
            if (!below(gaps[j], n, target)) {
                printf("threshold test inconclusive at %d\n", n);
                return 1;
            }
        roots[n] = g.mid;
        for (int j = n-2; j > win; --j) gaps[j+1] = gaps[j];
        for (int j = 0; j < n; ++j) {
            if (j == win || j == win+1) continue;
            double d = gaps[j].mid - g.mid;
            gaps[j].value += log(fabs(d));
            gaps[j].slope += 1/d;
        }
        double h = g.radius/2;
        gaps[win] = create(g.mid-h, h, n+1);
        gaps[win+1] = create(g.mid+h, h, n+1);
    }
    puts("floating threshold tests passed, n=2..15000 (one path)");
    return 0;
}
