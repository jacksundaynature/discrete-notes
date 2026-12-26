import KravitzCheck

/-- Lengths 1 to 227: the search, run as compiled code. -/
theorem KravitzWindow.part1 : KravitzCheck.steps KravitzCheck.table 1 227 = true := by native_decide
