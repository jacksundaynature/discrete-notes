module
import Zarankiewicz
open AMR157

#print AMR157.Legal
#print AMR157.ones
#print AMR157.z
#check z_spec
#check z_attained
#check matrix_bound
#check theorem1

#print axioms trim
#print axioms partition
#print axioms g_nonneg
#print axioms arithmetic
#print axioms budget
#print axioms restrict_size
#print axioms constraints
#print axioms local_count
#print axioms collisions
#print axioms odd_upper
#print axioms parity
#print axioms only_two
#print axioms row_obstruction
#print axioms z_attained
#print axioms z_spec
#print axioms matrix_bound
#print axioms theorem1

-- Both residue classes, including the minimum admissible m.
example : z 8 6 ≤ 27 := theorem1 (by decide) (by decide) (by decide)
example : z 10 22 ≤ 91 := theorem1 (by decide) (by decide) (by decide)
