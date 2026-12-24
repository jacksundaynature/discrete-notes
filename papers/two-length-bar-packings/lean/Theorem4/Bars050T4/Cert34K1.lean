import Bars050T4.Cert34Data

/-! Checks of the steps of the certificate for (3,4), part 1. -/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Bars050

theorem c1_34_21 : ((SG1_34.drop 812).take 12).all ok1_34 = true := by decide +kernel  -- 2540 steps

theorem c1_34_22 : ((SG1_34.drop 824).take 2).all ok1_34 = true := by decide +kernel  -- 2625 steps

theorem c1_34_23 : ((SG1_34.drop 826).take 14).all ok1_34 = true := by decide +kernel  -- 2928 steps

theorem c1_34_24 : ((SG1_34.drop 840).take 16).all ok1_34 = true := by decide +kernel  -- 2499 steps

theorem c1_34_25 : ((SG1_34.drop 856).take 27).all ok1_34 = true := by decide +kernel  -- 2955 steps

theorem c1_34_26 : ((SG1_34.drop 883).take 16).all ok1_34 = true := by decide +kernel  -- 2925 steps

theorem c1_34_27 : ((SG1_34.drop 899).take 18).all ok1_34 = true := by decide +kernel  -- 2772 steps

theorem c1_34_28 : ((SG1_34.drop 917).take 2).all ok1_34 = true := by decide +kernel  -- 1650 steps

theorem c1_34_29 : ((SG1_34.drop 919).take 1).all ok1_34 = true := by decide +kernel  -- 3025 steps

theorem c1_34_30 : ((SG1_34.drop 920).take 5).all ok1_34 = true := by decide +kernel  -- 2990 steps

theorem c1_34_31 : ((SG1_34.drop 925).take 6).all ok1_34 = true := by decide +kernel  -- 2946 steps

theorem c1_34_32 : ((SG1_34.drop 931).take 6).all ok1_34 = true := by decide +kernel  -- 2562 steps

theorem c1_34_33 : ((SG1_34.drop 937).take 7).all ok1_34 = true := by decide +kernel  -- 2331 steps

theorem c1_34_34 : ((SG1_34.drop 944).take 5).all ok1_34 = true := by decide +kernel  -- 1862 steps

theorem c1_34_35 : ((SG1_34.drop 949).take 1).all ok1_34 = true := by decide +kernel  -- 1155 steps

theorem c1_34_36 : ((SG1_34.drop 950).take 1).all ok1_34 = true := by decide +kernel  -- 3025 steps

theorem c1_34_37 : ((SG1_34.drop 951).take 2).all ok1_34 = true := by decide +kernel  -- 2829 steps

theorem c1_34_38 : ((SG1_34.drop 953).take 3).all ok1_34 = true := by decide +kernel  -- 1875 steps

theorem c1_34_39 : ((SG1_34.drop 956).take 1).all ok1_34 = true := by decide +kernel  -- 3025 steps

theorem c1_34_40 : ((SG1_34.drop 957).take 1).all ok1_34 = true := by decide +kernel  -- 3025 steps

end Bars050
