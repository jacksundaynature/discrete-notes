module
import Bounds

open AMR072

#check theorem1a
#check det_slack
#check odd_nonleaves
#check det_odd
#check red_even
#check closed
#print axioms closed
#print axioms incidence
#print axioms red_bound
#print axioms err_bound
#print axioms packed
#print axioms packing
#print axioms det_bound
#print axioms red_even
#print axioms det_odd
#print axioms red_F
#print axioms det_F
#print axioms err_F
#print axioms theorem1a

-- Tests for the exceptional and ordinary branches of F.
example : F .red 3 6 = 4 := by decide +kernel
example : F .red 3 8 = 4 := by decide +kernel
example : F .det 3 5 = 4 := by decide +kernel
example : F .det 3 8 = 6 := by decide +kernel
example : F .det 3 7 = 5 := by decide +kernel
example : F .err 3 4 = 3 := by decide +kernel
