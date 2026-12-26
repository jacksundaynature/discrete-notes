import KravitzCheck

/-- Lengths 230 to 308: the search, run as compiled code. -/
theorem KravitzWindow.part3 : KravitzCheck.steps KravitzCheck.table 230 79 = true := by native_decide
