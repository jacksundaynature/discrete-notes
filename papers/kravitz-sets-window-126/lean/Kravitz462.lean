import Kravitz308
import KravitzPart4

open Finset KravitzCheck

namespace KravitzWindow

/-- The conjecture of Lev, Matolcsi, Pach and Varga: `Δ_{42,0}({0, …, 461}) = 126`. -/
theorem localMaxInt_42_Icc_461 : localMaxInt 42 (Icc (0 : ℤ) 461) = 126 := by
  have := localMax_of_good (m := 462) (v := 126) (steps_sound (a := 309) good_309 (by norm_num) 154 part4)
    (by decide +kernel) (by decide +kernel)
  simpa using this

end KravitzWindow

#print axioms KravitzWindow.localMaxInt_42_Icc_461
