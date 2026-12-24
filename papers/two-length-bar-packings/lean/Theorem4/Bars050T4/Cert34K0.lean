import Bars050T4.Cert34Data

/-! Checks of the steps of the certificate for (3,4), part 0. -/

set_option Elab.async false
set_option maxRecDepth 100000

namespace Bars050

theorem c1_34_0 : ((SG1_34.drop 0).take 28).all ok1_34 = true := by decide +kernel  -- 2969 steps

theorem c1_34_1 : ((SG1_34.drop 28).take 30).all ok1_34 = true := by decide +kernel  -- 2962 steps

theorem c1_34_2 : ((SG1_34.drop 58).take 44).all ok1_34 = true := by decide +kernel  -- 2883 steps

theorem c1_34_3 : ((SG1_34.drop 102).take 6).all ok1_34 = true := by decide +kernel  -- 2669 steps

theorem c1_34_4 : ((SG1_34.drop 108).take 34).all ok1_34 = true := by decide +kernel  -- 2992 steps

theorem c1_34_5 : ((SG1_34.drop 142).take 27).all ok1_34 = true := by decide +kernel  -- 2815 steps

theorem c1_34_6 : ((SG1_34.drop 169).take 65).all ok1_34 = true := by decide +kernel  -- 2888 steps

theorem c1_34_7 : ((SG1_34.drop 234).take 35).all ok1_34 = true := by decide +kernel  -- 2980 steps

theorem c1_34_8 : ((SG1_34.drop 269).take 25).all ok1_34 = true := by decide +kernel  -- 2611 steps

theorem c1_34_9 : ((SG1_34.drop 294).take 2).all ok1_34 = true := by decide +kernel  -- 2829 steps

theorem c1_34_10 : ((SG1_34.drop 296).take 58).all ok1_34 = true := by decide +kernel  -- 2846 steps

theorem c1_34_11 : ((SG1_34.drop 354).take 34).all ok1_34 = true := by decide +kernel  -- 2746 steps

theorem c1_34_12 : ((SG1_34.drop 388).take 62).all ok1_34 = true := by decide +kernel  -- 2725 steps

theorem c1_34_13 : ((SG1_34.drop 450).take 125).all ok1_34 = true := by decide +kernel  -- 2954 steps

theorem c1_34_14 : ((SG1_34.drop 575).take 68).all ok1_34 = true := by decide +kernel  -- 2921 steps

theorem c1_34_15 : ((SG1_34.drop 643).take 52).all ok1_34 = true := by decide +kernel  -- 2975 steps

theorem c1_34_16 : ((SG1_34.drop 695).take 64).all ok1_34 = true := by decide +kernel  -- 2990 steps

theorem c1_34_17 : ((SG1_34.drop 759).take 8).all ok1_34 = true := by decide +kernel  -- 2920 steps

theorem c1_34_18 : ((SG1_34.drop 767).take 17).all ok1_34 = true := by decide +kernel  -- 2002 steps

theorem c1_34_19 : ((SG1_34.drop 784).take 6).all ok1_34 = true := by decide +kernel  -- 2961 steps

theorem c1_34_20 : ((SG1_34.drop 790).take 22).all ok1_34 = true := by decide +kernel  -- 2828 steps

end Bars050
