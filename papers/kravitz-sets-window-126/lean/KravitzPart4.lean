import KravitzCheck

/-- Lengths 309 to 462: the search, run as compiled code. -/
theorem KravitzWindow.part4 : KravitzCheck.steps KravitzCheck.table 309 154 = true := by native_decide
