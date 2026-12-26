"""Check an LRAT refutation (RUP hints only) of a clause list."""

def check(clauses, path):
    db = {i + 1: list(c) for i, c in enumerate(clauses)}
    for line in open(path):
        t = line.split()
        if t[1] == "d":
            for i in t[2:-1]:
                del db[int(i)]
            continue
        nums = [int(x) for x in t]
        cid, rest = nums[0], nums[1:]
        z = rest.index(0)
        lits, hints = rest[:z], rest[z + 1:-1]
        true = {-l for l in lits}
        conflict = False
        for h in hints:
            assert h > 0, "RAT step not supported"
            open_ = {l for l in db[h] if -l not in true}
            if not open_:
                conflict = True
                break
            assert len(open_) == 1, "hint %d is not unit at clause %d" % (h, cid)
            true |= open_
        assert conflict, "no conflict at clause %d" % cid
        db[cid] = lits
        if not lits:
            return True
    raise AssertionError("empty clause never derived")
