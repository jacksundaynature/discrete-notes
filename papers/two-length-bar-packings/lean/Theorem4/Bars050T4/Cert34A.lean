import Bars050T4.Cert34Data

/-! The states allowed by the rules for (3,4), checked in blocks of columns. -/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Bars050

theorem al1_34_0 : (((cols4 G1_34).drop 0).take 113).flatMap (stOf G1_34 3) = flat ((SG1_34.drop 0).take 374) := by
  decide +kernel
theorem al1_34_1 : (((cols4 G1_34).drop 113).take 113).flatMap (stOf G1_34 3) = flat ((SG1_34.drop 374).take 195) := by
  decide +kernel
theorem al1_34_2 : (((cols4 G1_34).drop 226).take 113).flatMap (stOf G1_34 3) = flat ((SG1_34.drop 569).take 195) := by
  decide +kernel
theorem al1_34_3 : (((cols4 G1_34).drop 339).take 112).flatMap (stOf G1_34 3) = flat ((SG1_34.drop 764).take 194) := by
  decide +kernel
theorem al1_34_end : ((cols4 G1_34).drop 451).flatMap (stOf G1_34 3) = flat (SG1_34.drop 958) := by decide +kernel
/-- The states allowed by the rules are exactly the listed states. -/
theorem alist1_34 : Alist G1_34 3 4 = flat SG1_34 :=
  flat_chunks (stOf G1_34 3) (cols4 G1_34) SG1_34 0 113 0 374 al1_34_0 (flat_chunks (stOf G1_34 3) (cols4 G1_34) SG1_34 113 113 374 195 al1_34_1 (flat_chunks (stOf G1_34 3) (cols4 G1_34) SG1_34 226 113 569 195 al1_34_2 (flat_chunks (stOf G1_34 3) (cols4 G1_34) SG1_34 339 112 764 194 al1_34_3 (al1_34_end))))
theorem al2_34_0 : (((cols4 G2_34).drop 0).take 111).flatMap (stOf G2_34 4) = flat ((SG2_34.drop 0).take 1166) := by
  decide +kernel
theorem al2_34_1 : (((cols4 G2_34).drop 111).take 111).flatMap (stOf G2_34 4) = flat ((SG2_34.drop 1166).take 801) := by
  decide +kernel
theorem al2_34_2 : (((cols4 G2_34).drop 222).take 111).flatMap (stOf G2_34 4) = flat ((SG2_34.drop 1967).take 518) := by
  decide +kernel
theorem al2_34_3 : (((cols4 G2_34).drop 333).take 109).flatMap (stOf G2_34 4) = flat ((SG2_34.drop 2485).take 429) := by
  decide +kernel
theorem al2_34_end : ((cols4 G2_34).drop 442).flatMap (stOf G2_34 4) = flat (SG2_34.drop 2914) := by decide +kernel
/-- The states allowed by the rules are exactly the listed states. -/
theorem alist2_34 : Alist G2_34 4 4 = flat SG2_34 :=
  flat_chunks (stOf G2_34 4) (cols4 G2_34) SG2_34 0 111 0 1166 al2_34_0 (flat_chunks (stOf G2_34 4) (cols4 G2_34) SG2_34 111 111 1166 801 al2_34_1 (flat_chunks (stOf G2_34 4) (cols4 G2_34) SG2_34 222 111 1967 518 al2_34_2 (flat_chunks (stOf G2_34 4) (cols4 G2_34) SG2_34 333 109 2485 429 al2_34_3 (al2_34_end))))

end Bars050
