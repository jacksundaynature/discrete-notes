import KravitzCheck

/-- Lengths 228 to 229: the search, run as compiled code. -/
theorem KravitzWindow.part2 : KravitzCheck.steps KravitzCheck.table 228 2 = true := by native_decide
