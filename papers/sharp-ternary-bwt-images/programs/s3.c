/* S3(n): words L over {0,1,2}, adjacent letters distinct, stable-sort permutation one n-cycle,
   Hamming(L,sort L)=ceil(n/2).  mode "brute": no use of the block theorem.  mode "fast": per block
   exactly floor(m_a/2) matches (odd block may have one more), as in Theorem 2.1 of the source. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
static int n, fast, m[3], F[128], L[128], used[3], end_[3];
static unsigned long long cnt;
static int one_cycle(void) {
    int c[3] = {0, m[0], m[0] + m[1]}, p[128], i, x, len = 0;
    for (i = 0; i < n; i++) p[i] = c[L[i]]++;
    x = 0; do { x = p[x]; len++; } while (x);
    return len == n;
}
static void dfs(int i, int matches, int bm) {
    if (i == n) { if (matches == n / 2 && one_cycle()) cnt++; return; }
    int blk = F[i];
    if (i == 0 || F[i - 1] != blk) bm = 0;
    for (int a = 0; a < 3; a++) {
        if (used[a] == m[a] || (i && L[i - 1] == a)) continue;
        int k = bm + (a == blk), mt = matches + (a == blk);
        if (mt > n / 2) continue;
        if (mt + (n - i - 1) < n / 2) continue;
        if (fast) {
            int t = m[blk] / 2, hi = t + (m[blk] & 1), left = end_[blk] - i - 1;
            if (k > hi || k + left < t) continue;
        }
        L[i] = a; used[a]++; dfs(i + 1, mt, k); used[a]--;
    }
}
int main(int argc, char **argv) {
    fast = !strcmp(argv[1], "fast");
    for (n = atoi(argv[2]); n <= atoi(argv[3]); n++) {
        unsigned long long tot = 0;
        for (m[0] = 0; m[0] <= n; m[0]++) for (m[1] = 0; m[0] + m[1] <= n; m[1]++) {
            m[2] = n - m[0] - m[1];
            int odd = (m[0] & 1) + (m[1] & 1) + (m[2] & 1);
            if (fast && odd != (n & 1)) continue;
            int i = 0;
            for (int a = 0; a < 3; a++) { for (int j = 0; j < m[a]; j++) F[i++] = a; end_[a] = i; }
            cnt = 0; dfs(0, 0, 0); tot += cnt;
        }
        printf("%d %llu\n", n, tot); fflush(stdout);
    }
    return 0;
}
