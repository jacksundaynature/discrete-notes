"""Certifies G(52) and G(53) with budget_search.py (written by OpenAI Codex), which does not use dominance pruning. Sizes are numbers of internal vertices."""
from budget_search import enumerate_budget,lower_table
for n,g in ((13,1091720),(52,2034734170336329013529400000),(53,7457077343848350697670250000)):
    low=lower_table(n,n+2)
    print("n =",n,"| trees with B(2) <= %d:"%g,len(list(enumerate_budget(n,(1,),g,low))),"| with B(2) <= %d:"%(g-1),len(list(enumerate_budget(n,(1,),g-1,low))))
