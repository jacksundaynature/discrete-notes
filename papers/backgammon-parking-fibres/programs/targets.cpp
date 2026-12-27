// Direct multiplicities for a specified final street.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <sstream>
#include <unordered_map>
#include <vector>
using namespace std;
using Word = uint64_t;

Word target(const vector<int>& goal) {
    int n = goal.size();
    unordered_map<Word,Word> states{{0,1}}, next;
    for (int car=1; car<=n; ++car) {
        next.clear();
        for (auto entry : states) {
            Word row = entry.first;
            int vacancy = 0;
            while ((row >> (4*vacancy)) & 15) ++vacancy;
            for (int spot=0; spot<n; ++spot) {
                int displaced = (row >> (4*spot)) & 15;
                if (goal[spot] < car) continue;
                if (displaced && goal[vacancy] <= car && goal[vacancy] != displaced) continue;
                Word after = row ^ (Word(displaced ^ car) << (4*spot));
                after |= Word(displaced) << (4*vacancy);
                next[after] += entry.second;
            }
        }
        states.swap(next);
    }
    Word final_row = 0;
    for (int i=n-1; i>=0; --i) final_row = (final_row << 4) + goal[i];
    return states[final_row];
}

int main() {
    ifstream file("output/search.txt");
    string line;
    int checked = 0;
    while (getline(file,line)) {
        replace(line.begin(),line.end(),',',' ');
        istringstream input(line);
        int n, low, cumulative;
        Word visited, pruned;
        input >> n >> low >> cumulative >> visited >> pruned;
        if (n < 12) continue;
        vector<int> goal(n);
        for (auto& v : goal) input >> v;
        assert(input && input.eof());
        auto value = target(goal);
        cout << n << " " << value << endl;
        assert(value == Word(low));
        ++checked;
    }
    assert(checked == 4);
}
