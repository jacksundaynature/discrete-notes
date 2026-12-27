// Full force sets for joins of a core of order <=8 with a clique.
// A value encodes mover score in units of 1024 and a bitset of other scores.
struct Padding {
    struct State {
        int w, a, b, next[8], moves;
    };
    vector<State> states;
    int id[256][256], layer[3][6561][2], n, full;

    void init(int order) {
        n=order;
        full=(1<<n)-1;
        states.clear();
        for (int w=0; w<=full; ++w) {
            for (int a=full^w;; a=(a-1)&(full^w)) {
                int b=full^w^a;
                State s{w,a,b,{},0};
                for (int m=w; m; m &= m-1)
                    s.next[s.moves++]=id[w^bit(m)][b];
                id[w][a]=int(states.size());
                states.push_back(s);
                if (!a) break;
            }
        }
    }

    static int total(int x) {
        return x/1024 + 31-__builtin_clz(x%1024);
    }
    static void include(int& best, int x, int reward) {
        int own=31-__builtin_clz(x%1024)+reward;
        int other=1<<(x/1024);
        if (own>best/1024) best=1024*own+other;
        else if (own==best/1024) best|=other;
    }

    void test(const Graph& g, int& latest, ostream* example=nullptr) {
        // Only presence of a universal source for the LAST player matters.
        // With one white, seeding an opponent-only target is always legal.
        int single[256][8], idle[256]={}, all[256]={};
        for (int w=0; w<=full; ++w) {
            for (int s=full^w; s; s &= s-1) {
                int i=indexOf(s), x=g[i]&w;
                idle[w] |= !x;
                single[w][i]=sizeOf(x)==1 ? x : 0;
                all[w] |= single[w][i];
            }
        }
        int R=0,D=0;
        for (int t=0; t<=7; ++t) {
            auto& current=layer[t%3];
            auto& previous=layer[(t+2)%3];
            auto& old=layer[(t+1)%3];
            int diff[2]={};
            for (int j=0; j<int(states.size()); ++j) {
                const State& s=states[j];
                int w=s.w;
                int left=sizeOf(w)+t, last=left%2;
                if (left<=1) {
                    // A core force needs a mover-owned source.
                    bool mine=false;
                    for (int a=s.a; a; a &= a-1)
                        if (t || (g[indexOf(a)]&w)) mine=true;
                    current[j][0]=mine ? 1025 : 1;
                    current[j][1]=left ? 1025 : 1;
                } else {
                    int mine=0, targets=0;
                    if (!t) {
                        for (int a=s.a; a; a &= a-1) mine |= single[w][indexOf(a)];
                        targets=all[w];
                    } else if (t==1) {
                        for (int a=s.a; a; a &= a-1)
                            if (!(g[indexOf(a)]&w)) mine=256;
                        if (idle[w]) targets=256;
                    }
                    int white=w | (t ? 256 : 0);
                    int safe=white & ~targets;
                    int legal=safe ? safe|mine : white;
                    for (int flag=0; flag<=1; ++flag) {
                        int best=0;
                        if (legal & 256)
                            include(best,previous[id[w][s.b]][flag|last],!!(mine&256));
                        int k=0;
                        for (int m=w; m; m &= m-1) {
                            int v=bit(m);
                            if (legal&v) include(best,current[s.next[k]][flag],!!(mine&v));
                            ++k;
                        }
                        current[j][flag]=best;
                    }
                }
                if (t<2) {
                    // Test both flags even if the optimal continuations differ.
                    for (int flag=0; flag<2; ++flag) {
                        int score=total(current[j][flag]);
                        R=max(R,score);
                        if (t==0 && idle[w]) D=max(D,score);
                    }
                }
                if (t>=3)
                    for (int flag=0; flag<2; ++flag)
                        diff[flag] += current[j][flag]!=old[j][flag];
            }
            int f=total(current[id[full][0]][0]);
            if (t>=2 && (f<1 || R>f+1 || D>f)) {
                cout<<"FAIL "<<n<<" "<<t<<" "<<R<<" "<<D<<" "<<f;
                for(int i=0;i<n;++i) cout<<" "<<g[i];
                cout<<endl;
                assert(false);
            }
            if (example && t>=1) {
                for (int j=0; j<int(states.size()); ++j) {
                    const State& s=states[j];
                    *example<<t<<" "<<s.a<<" "<<s.b<<" "<<current[j][0]<<" "<<current[j][1]<<'\n';
                }
                int x=current[id[full][0]][0];
                cout<<"example "<<t<<" mover "<<x/1024<<" other-mask "<<x%1024;
                if (t>=3) cout<<" differences "<<diff[0]<<" "<<diff[1];
                cout<<endl;
                const int answer[]={0,2052,3076,2060,3076,2060};
                assert(t<=5 && x==answer[t]);
                if (t==4) assert(diff[0]==74 && diff[1]==23);
                if (t==5) assert(!diff[0] && !diff[1]);
            }
            if (t>=3 && !diff[0] && !diff[1]) {
                latest=max(latest,t);
                return;
            }
        }
        assert(false);
    }
};
