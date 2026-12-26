import B037.Cover
import B037.Cert00
import B037.Cert01
import B037.Cert02a
import B037.Cert02b
import B037.Cert03a
import B037.Cert03b
import B037.Cert04a
import B037.Cert04b
import B037.Cert05a
import B037.Cert05b
import B037.Cert06a
import B037.Cert06b

/-! Proposition 5 from the blocks of the files `Cert00` to `Cert06b`. -/

set_option maxRecDepth 100000

namespace Bars037B

/-- A block of indices gives the check for each index in its range. -/
theorem blk {f : ℕ → Bool} {a n : ℕ} (h : (List.range' a n).all f = true) {g : ℕ} (h1 : a ≤ g) (h2 : g < a + n) :
    f g = true := by
  simp only [List.all_eq_true, List.mem_range'_1] at h
  exact h g ⟨h1, h2⟩

theorem allA4 : ∀ g, g < nidx 4 → okIdx Ft Pt 20000 2 4 g = true := by
  intro g hg
  have hN : g < 74088 := hg
  have h0 : 0 ≤ g := Nat.zero_le g
  by_cases c0 : g < 64
  · exact blk a4_0 h0 c0
  by_cases c1 : g < 92
  · exact blk a4_1 (Nat.le_of_not_lt c0) c1
  by_cases c2 : g < 117
  · exact blk a4_2 (Nat.le_of_not_lt c1) c2
  by_cases c3 : g < 133
  · exact blk a4_3 (Nat.le_of_not_lt c2) c3
  by_cases c4 : g < 154
  · exact blk a4_4 (Nat.le_of_not_lt c3) c4
  by_cases c5 : g < 160
  · exact blk a4_5 (Nat.le_of_not_lt c4) c5
  by_cases c6 : g < 166
  · exact blk a4_6 (Nat.le_of_not_lt c5) c6
  by_cases c7 : g < 171
  · exact blk a4_7 (Nat.le_of_not_lt c6) c7
  by_cases c8 : g < 172
  · exact blk a4_8 (Nat.le_of_not_lt c7) c8
  by_cases c9 : g < 173
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) a4_9 a4_10)) (Nat.le_of_not_lt c8) c9
  by_cases c10 : g < 383
  · exact blk a4_11 (Nat.le_of_not_lt c9) c10
  by_cases c11 : g < 561
  · exact blk a4_12 (Nat.le_of_not_lt c10) c11
  by_cases c12 : g < 733
  · exact blk a4_13 (Nat.le_of_not_lt c11) c12
  by_cases c13 : g < 811
  · exact blk a4_14 (Nat.le_of_not_lt c12) c13
  by_cases c14 : g < 918
  · exact blk a4_15 (Nat.le_of_not_lt c13) c14
  by_cases c15 : g < 954
  · exact blk a4_16 (Nat.le_of_not_lt c14) c15
  by_cases c16 : g < 984
  · exact blk a4_17 (Nat.le_of_not_lt c15) c16
  by_cases c17 : g < 1014
  · exact blk a4_18 (Nat.le_of_not_lt c16) c17
  by_cases c18 : g < 1026
  · exact blk a4_19 (Nat.le_of_not_lt c17) c18
  by_cases c19 : g < 1032
  · exact blk a4_20 (Nat.le_of_not_lt c18) c19
  by_cases c20 : g < 1033
  · exact blk (one_a (all_cat (a := 0) (k := 5) (l := 2) a4_21 a4_22)) (Nat.le_of_not_lt c19) c20
  by_cases c21 : g < 1689
  · exact blk a4_23 (Nat.le_of_not_lt c20) c21
  by_cases c22 : g < 2085
  · exact blk a4_24 (Nat.le_of_not_lt c21) c22
  by_cases c23 : g < 2550
  · exact blk a4_25 (Nat.le_of_not_lt c22) c23
  by_cases c24 : g < 3122
  · exact blk a4_26 (Nat.le_of_not_lt c23) c24
  by_cases c25 : g < 3196
  · exact blk a4_27 (Nat.le_of_not_lt c24) c25
  by_cases c26 : g < 3841
  · exact blk a4_28 (Nat.le_of_not_lt c25) c26
  by_cases c27 : g < 4579
  · exact blk a4_29 (Nat.le_of_not_lt c26) c27
  by_cases c28 : g < 4654
  · exact blk a4_30 (Nat.le_of_not_lt c27) c28
  by_cases c29 : g < 4835
  · exact blk a4_31 (Nat.le_of_not_lt c28) c29
  by_cases c30 : g < 5442
  · exact blk a4_32 (Nat.le_of_not_lt c29) c30
  by_cases c31 : g < 5550
  · exact blk a4_33 (Nat.le_of_not_lt c30) c31
  by_cases c32 : g < 7200
  · exact blk a4_34 (Nat.le_of_not_lt c31) c32
  by_cases c33 : g < 7236
  · exact blk a4_35 (Nat.le_of_not_lt c32) c33
  by_cases c34 : g < 7272
  · exact blk a4_36 (Nat.le_of_not_lt c33) c34
  by_cases c35 : g < 7273
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) a4_37 a4_38) a4_39)) (Nat.le_of_not_lt c34) c35
  by_cases c36 : g < 7416
  · exact blk a4_40 (Nat.le_of_not_lt c35) c36
  by_cases c37 : g < 7452
  · exact blk a4_41 (Nat.le_of_not_lt c36) c37
  by_cases c38 : g < 7488
  · exact blk a4_42 (Nat.le_of_not_lt c37) c38
  by_cases c39 : g < 7489
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) a4_43 a4_44) a4_45)) (Nat.le_of_not_lt c38) c39
  by_cases c40 : g < 10791
  · exact blk a4_46 (Nat.le_of_not_lt c39) c40
  by_cases c41 : g < 11431
  · exact blk a4_47 (Nat.le_of_not_lt c40) c41
  by_cases c42 : g < 11652
  · exact blk a4_48 (Nat.le_of_not_lt c41) c42
  by_cases c43 : g < 12955
  · exact blk a4_49 (Nat.le_of_not_lt c42) c43
  by_cases c44 : g < 14676
  · exact blk a4_50 (Nat.le_of_not_lt c43) c44
  by_cases c45 : g < 17892
  · exact blk a4_51 (Nat.le_of_not_lt c44) c45
  by_cases c46 : g < 18108
  · exact blk a4_52 (Nat.le_of_not_lt c45) c46
  by_cases c47 : g < 21268
  · exact blk a4_53 (Nat.le_of_not_lt c46) c47
  by_cases c48 : g < 21551
  · exact blk a4_54 (Nat.le_of_not_lt c47) c48
  by_cases c49 : g < 22188
  · exact blk a4_55 (Nat.le_of_not_lt c48) c49
  by_cases c50 : g < 24328
  · exact blk a4_56 (Nat.le_of_not_lt c49) c50
  by_cases c51 : g < 26646
  · exact blk a4_57 (Nat.le_of_not_lt c50) c51
  by_cases c52 : g < 28656
  · exact blk a4_58 (Nat.le_of_not_lt c51) c52
  by_cases c53 : g < 31809
  · exact blk a4_59 (Nat.le_of_not_lt c52) c53
  by_cases c54 : g < 32033
  · exact blk a4_60 (Nat.le_of_not_lt c53) c54
  by_cases c55 : g < 32664
  · exact blk a4_61 (Nat.le_of_not_lt c54) c55
  by_cases c56 : g < 33333
  · exact blk a4_62 (Nat.le_of_not_lt c55) c56
  by_cases c57 : g < 35479
  · exact blk a4_63 (Nat.le_of_not_lt c56) c57
  by_cases c58 : g < 37194
  · exact blk a4_64 (Nat.le_of_not_lt c57) c58
  by_cases c59 : g < 39132
  · exact blk a4_65 (Nat.le_of_not_lt c58) c59
  by_cases c60 : g < 49132
  · exact blk a4_66 (Nat.le_of_not_lt c59) c60
  by_cases c61 : g < 50976
  · exact blk a4_67 (Nat.le_of_not_lt c60) c61
  by_cases c62 : g < 50977
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a4_68 a4_69) a4_70) a4_71)) (Nat.le_of_not_lt c61) c62
  by_cases c63 : g < 51410
  · exact blk a4_72 (Nat.le_of_not_lt c62) c63
  by_cases c64 : g < 51411
  · exact blk a4_73 (Nat.le_of_not_lt c63) c64
  by_cases c65 : g < 51412
  · exact blk a4_74 (Nat.le_of_not_lt c64) c65
  by_cases c66 : g < 51413
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) a4_75 a4_76) a4_77)) (Nat.le_of_not_lt c65) c66
  by_cases c67 : g < 51844
  · exact blk a4_78 (Nat.le_of_not_lt c66) c67
  by_cases c68 : g < 52272
  · exact blk a4_79 (Nat.le_of_not_lt c67) c68
  by_cases c69 : g < 52273
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a4_80 a4_81) a4_82) a4_83)) (Nat.le_of_not_lt c68) c69
  by_cases c70 : g < 61560
  · exact blk a4_84 (Nat.le_of_not_lt c69) c70
  by_cases c71 : g < 61561
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a4_85 a4_86) a4_87) a4_88)) (Nat.le_of_not_lt c70) c71
  by_cases c72 : g < 61776
  · exact blk a4_89 (Nat.le_of_not_lt c71) c72
  by_cases c73 : g < 61777
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a4_90 a4_91) a4_92) a4_93)) (Nat.le_of_not_lt c72) c73
  by_cases c74 : g < 61994
  · exact blk a4_94 (Nat.le_of_not_lt c73) c74
  by_cases c75 : g < 61995
  · exact blk a4_95 (Nat.le_of_not_lt c74) c75
  by_cases c76 : g < 61996
  · exact blk a4_96 (Nat.le_of_not_lt c75) c76
  by_cases c77 : g < 61997
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) a4_97 a4_98) a4_99)) (Nat.le_of_not_lt c76) c77
  by_cases c78 : g < 62428
  · exact blk a4_100 (Nat.le_of_not_lt c77) c78
  by_cases c79 : g < 62856
  · exact blk a4_101 (Nat.le_of_not_lt c78) c79
  by_cases c80 : g < 62857
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a4_102 a4_103) a4_104) a4_105)) (Nat.le_of_not_lt c79) c80
  by_cases c81 : g < 63517
  · exact blk a4_106 (Nat.le_of_not_lt c80) c81
  by_cases c82 : g < 63520
  · exact blk a4_107 (Nat.le_of_not_lt c81) c82
  by_cases c83 : g < 63525
  · exact blk a4_108 (Nat.le_of_not_lt c82) c83
  by_cases c84 : g < 63529
  · exact blk a4_109 (Nat.le_of_not_lt c83) c84
  by_cases c85 : g < 63531
  · exact blk a4_110 (Nat.le_of_not_lt c84) c85
  by_cases c86 : g < 63532
  · exact blk a4_111 (Nat.le_of_not_lt c85) c86
  by_cases c87 : g < 63533
  · exact blk (one_a (all_cat (a := 0) (k := 5) (l := 2) a4_112 a4_113)) (Nat.le_of_not_lt c86) c87
  by_cases c88 : g < 63945
  · exact blk a4_114 (Nat.le_of_not_lt c87) c88
  by_cases c89 : g < 64165
  · exact blk a4_115 (Nat.le_of_not_lt c88) c89
  by_cases c90 : g < 64374
  · exact blk a4_116 (Nat.le_of_not_lt c89) c90
  by_cases c91 : g < 64380
  · exact blk a4_117 (Nat.le_of_not_lt c90) c91
  by_cases c92 : g < 64386
  · exact blk a4_118 (Nat.le_of_not_lt c91) c92
  by_cases c93 : g < 64392
  · exact blk a4_119 (Nat.le_of_not_lt c92) c93
  by_cases c94 : g < 64393
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) a4_120 a4_121) a4_122)) (Nat.le_of_not_lt c93) c94
  by_cases c95 : g < 65050
  · exact blk a4_123 (Nat.le_of_not_lt c94) c95
  by_cases c96 : g < 65695
  · exact blk a4_124 (Nat.le_of_not_lt c95) c96
  by_cases c97 : g < 66542
  · exact blk a4_125 (Nat.le_of_not_lt c96) c97
  by_cases c98 : g < 66767
  · exact blk a4_126 (Nat.le_of_not_lt c97) c98
  by_cases c99 : g < 67416
  · exact blk a4_127 (Nat.le_of_not_lt c98) c99
  by_cases c100 : g < 68050
  · exact blk a4_128 (Nat.le_of_not_lt c99) c100
  by_cases c101 : g < 68695
  · exact blk a4_129 (Nat.le_of_not_lt c100) c101
  by_cases c102 : g < 70632
  · exact blk a4_130 (Nat.le_of_not_lt c101) c102
  by_cases c103 : g < 70633
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a4_131 a4_132) a4_133) a4_134)) (Nat.le_of_not_lt c102) c103
  by_cases c104 : g < 70848
  · exact blk a4_135 (Nat.le_of_not_lt c103) c104
  by_cases c105 : g < 70849
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a4_136 a4_137) a4_138) a4_139)) (Nat.le_of_not_lt c104) c105
  exact blk a4_140 (Nat.le_of_not_lt c105) hN

theorem allA5 : ∀ g, g < nidx 5 → okIdx Ft Pt 20000 2 5 g = true := by
  intro g hg
  have hN : g < 117649 := hg
  have h0 : 0 ≤ g := Nat.zero_le g
  by_cases c0 : g < 78
  · exact blk a5_0 h0 c0
  by_cases c1 : g < 108
  · exact blk a5_1 (Nat.le_of_not_lt c0) c1
  by_cases c2 : g < 123
  · exact blk a5_2 (Nat.le_of_not_lt c1) c2
  by_cases c3 : g < 137
  · exact blk a5_3 (Nat.le_of_not_lt c2) c3
  by_cases c4 : g < 165
  · exact blk a5_4 (Nat.le_of_not_lt c3) c4
  by_cases c5 : g < 179
  · exact blk a5_5 (Nat.le_of_not_lt c4) c5
  by_cases c6 : g < 206
  · exact blk a5_6 (Nat.le_of_not_lt c5) c6
  by_cases c7 : g < 221
  · exact blk a5_7 (Nat.le_of_not_lt c6) c7
  by_cases c8 : g < 235
  · exact blk a5_8 (Nat.le_of_not_lt c7) c8
  by_cases c9 : g < 257
  · exact blk a5_9 (Nat.le_of_not_lt c8) c9
  by_cases c10 : g < 264
  · exact blk a5_10 (Nat.le_of_not_lt c9) c10
  by_cases c11 : g < 271
  · exact blk a5_11 (Nat.le_of_not_lt c10) c11
  by_cases c12 : g < 278
  · exact blk a5_12 (Nat.le_of_not_lt c11) c12
  by_cases c13 : g < 283
  · exact blk a5_13 (Nat.le_of_not_lt c12) c13
  by_cases c14 : g < 285
  · exact blk a5_14 (Nat.le_of_not_lt c13) c14
  by_cases c15 : g < 286
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) a5_15 a5_16)) (Nat.le_of_not_lt c14) c15
  by_cases c16 : g < 566
  · exact blk a5_17 (Nat.le_of_not_lt c15) c16
  by_cases c17 : g < 629
  · exact blk a5_18 (Nat.le_of_not_lt c16) c17
  by_cases c18 : g < 823
  · exact blk a5_19 (Nat.le_of_not_lt c17) c18
  by_cases c19 : g < 950
  · exact blk a5_20 (Nat.le_of_not_lt c18) c19
  by_cases c20 : g < 1135
  · exact blk a5_21 (Nat.le_of_not_lt c19) c20
  by_cases c21 : g < 1247
  · exact blk a5_22 (Nat.le_of_not_lt c20) c21
  by_cases c22 : g < 1310
  · exact blk a5_23 (Nat.le_of_not_lt c21) c22
  by_cases c23 : g < 1449
  · exact blk a5_24 (Nat.le_of_not_lt c22) c23
  by_cases c24 : g < 1491
  · exact blk a5_25 (Nat.le_of_not_lt c23) c24
  by_cases c25 : g < 1526
  · exact blk a5_26 (Nat.le_of_not_lt c24) c25
  by_cases c26 : g < 1554
  · exact blk a5_27 (Nat.le_of_not_lt c25) c26
  by_cases c27 : g < 1589
  · exact blk a5_28 (Nat.le_of_not_lt c26) c27
  by_cases c28 : g < 1624
  · exact blk a5_29 (Nat.le_of_not_lt c27) c28
  by_cases c29 : g < 1638
  · exact blk a5_30 (Nat.le_of_not_lt c28) c29
  by_cases c30 : g < 1652
  · exact blk a5_31 (Nat.le_of_not_lt c29) c30
  by_cases c31 : g < 1653
  · exact blk (one_a (all_cat (a := 0) (k := 5) (l := 2) a5_32 a5_33)) (Nat.le_of_not_lt c30) c31
  by_cases c32 : g < 2644
  · exact blk a5_34 (Nat.le_of_not_lt c31) c32
  by_cases c33 : g < 2693
  · exact blk a5_35 (Nat.le_of_not_lt c32) c33
  by_cases c34 : g < 3327
  · exact blk a5_36 (Nat.le_of_not_lt c33) c34
  by_cases c35 : g < 3962
  · exact blk a5_37 (Nat.le_of_not_lt c34) c35
  by_cases c36 : g < 4870
  · exact blk a5_38 (Nat.le_of_not_lt c35) c36
  by_cases c37 : g < 4974
  · exact blk a5_39 (Nat.le_of_not_lt c36) c37
  by_cases c38 : g < 5066
  · exact blk a5_40 (Nat.le_of_not_lt c37) c38
  by_cases c39 : g < 5284
  · exact blk a5_41 (Nat.le_of_not_lt c38) c39
  by_cases c40 : g < 5766
  · exact blk a5_42 (Nat.le_of_not_lt c39) c40
  by_cases c41 : g < 6307
  · exact blk a5_43 (Nat.le_of_not_lt c40) c41
  by_cases c42 : g < 6447
  · exact blk a5_44 (Nat.le_of_not_lt c41) c42
  by_cases c43 : g < 7313
  · exact blk a5_45 (Nat.le_of_not_lt c42) c43
  by_cases c44 : g < 7411
  · exact blk a5_46 (Nat.le_of_not_lt c43) c44
  by_cases c45 : g < 7460
  · exact blk a5_47 (Nat.le_of_not_lt c44) c45
  by_cases c46 : g < 8143
  · exact blk a5_48 (Nat.le_of_not_lt c45) c46
  by_cases c47 : g < 8680
  · exact blk a5_49 (Nat.le_of_not_lt c46) c47
  by_cases c48 : g < 8827
  · exact blk a5_50 (Nat.le_of_not_lt c47) c48
  by_cases c49 : g < 11417
  · exact blk a5_51 (Nat.le_of_not_lt c48) c49
  by_cases c50 : g < 11466
  · exact blk a5_52 (Nat.le_of_not_lt c49) c50
  by_cases c51 : g < 11515
  · exact blk a5_53 (Nat.le_of_not_lt c50) c51
  by_cases c52 : g < 11564
  · exact blk a5_54 (Nat.le_of_not_lt c51) c52
  by_cases c53 : g < 11565
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) a5_55 a5_56) a5_57)) (Nat.le_of_not_lt c52) c53
  by_cases c54 : g < 11760
  · exact blk a5_58 (Nat.le_of_not_lt c53) c54
  by_cases c55 : g < 11809
  · exact blk a5_59 (Nat.le_of_not_lt c54) c55
  by_cases c56 : g < 11858
  · exact blk a5_60 (Nat.le_of_not_lt c55) c56
  by_cases c57 : g < 11907
  · exact blk a5_61 (Nat.le_of_not_lt c56) c57
  by_cases c58 : g < 11908
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) a5_62 a5_63) a5_64)) (Nat.le_of_not_lt c57) c58
  by_cases c59 : g < 17131
  · exact blk a5_65 (Nat.le_of_not_lt c58) c59
  by_cases c60 : g < 17141
  · exact blk a5_66 (Nat.le_of_not_lt c59) c60
  by_cases c61 : g < 18138
  · exact blk a5_67 (Nat.le_of_not_lt c60) c61
  by_cases c62 : g < 18508
  · exact blk a5_68 (Nat.le_of_not_lt c61) c62
  by_cases c63 : g < 20233
  · exact blk a5_69 (Nat.le_of_not_lt c62) c63
  by_cases c64 : g < 22612
  · exact blk a5_70 (Nat.le_of_not_lt c63) c64
  by_cases c65 : g < 25683
  · exact blk a5_71 (Nat.le_of_not_lt c64) c65
  by_cases c66 : g < 28763
  · exact blk a5_72 (Nat.le_of_not_lt c65) c66
  by_cases c67 : g < 33743
  · exact blk a5_73 (Nat.le_of_not_lt c66) c67
  by_cases c68 : g < 33832
  · exact blk a5_74 (Nat.le_of_not_lt c67) c68
  by_cases c69 : g < 34089
  · exact blk a5_75 (Nat.le_of_not_lt c68) c69
  by_cases c70 : g < 34924
  · exact blk a5_76 (Nat.le_of_not_lt c69) c70
  by_cases c71 : g < 35238
  · exact blk a5_77 (Nat.le_of_not_lt c70) c71
  by_cases c72 : g < 37576
  · exact blk a5_78 (Nat.le_of_not_lt c71) c72
  by_cases c73 : g < 39230
  · exact blk a5_79 (Nat.le_of_not_lt c72) c73
  by_cases c74 : g < 41072
  · exact blk a5_80 (Nat.le_of_not_lt c73) c74
  by_cases c75 : g < 45129
  · exact blk a5_81 (Nat.le_of_not_lt c74) c75
  by_cases c76 : g < 50478
  · exact blk a5_82 (Nat.le_of_not_lt c75) c76
  by_cases c77 : g < 50494
  · exact blk a5_83 (Nat.le_of_not_lt c76) c77
  by_cases c78 : g < 50508
  · exact blk a5_84 (Nat.le_of_not_lt c77) c78
  by_cases c79 : g < 51181
  · exact blk a5_85 (Nat.le_of_not_lt c78) c79
  by_cases c80 : g < 51856
  · exact blk a5_86 (Nat.le_of_not_lt c79) c80
  by_cases c81 : g < 51877
  · exact blk a5_87 (Nat.le_of_not_lt c80) c81
  by_cases c82 : g < 54285
  · exact blk a5_88 (Nat.le_of_not_lt c81) c82
  by_cases c83 : g < 56658
  · exact blk a5_89 (Nat.le_of_not_lt c82) c83
  by_cases c84 : g < 59052
  · exact blk a5_90 (Nat.le_of_not_lt c83) c84
  by_cases c85 : g < 62132
  · exact blk a5_91 (Nat.le_of_not_lt c84) c85
  by_cases c86 : g < 72132
  · exact blk a5_92 (Nat.le_of_not_lt c85) c86
  by_cases c87 : g < 80948
  · exact blk a5_93 (Nat.le_of_not_lt c86) c87
  by_cases c88 : g < 80949
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a5_94 a5_95) a5_96) a5_97)) (Nat.le_of_not_lt c87) c88
  by_cases c89 : g < 81636
  · exact blk a5_98 (Nat.le_of_not_lt c88) c89
  by_cases c90 : g < 81637
  · exact blk a5_99 (Nat.le_of_not_lt c89) c90
  by_cases c91 : g < 81638
  · exact blk a5_100 (Nat.le_of_not_lt c90) c91
  by_cases c92 : g < 81639
  · exact blk a5_101 (Nat.le_of_not_lt c91) c92
  by_cases c93 : g < 81640
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) a5_102 a5_103) a5_104)) (Nat.le_of_not_lt c92) c93
  by_cases c94 : g < 82324
  · exact blk a5_105 (Nat.le_of_not_lt c93) c94
  by_cases c95 : g < 83006
  · exact blk a5_106 (Nat.le_of_not_lt c94) c95
  by_cases c96 : g < 83007
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a5_107 a5_108) a5_109) a5_110)) (Nat.le_of_not_lt c95) c96
  by_cases c97 : g < 93007
  · exact blk a5_111 (Nat.le_of_not_lt c96) c97
  by_cases c98 : g < 97755
  · exact blk a5_112 (Nat.le_of_not_lt c97) c98
  by_cases c99 : g < 97756
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a5_113 a5_114) a5_115) a5_116)) (Nat.le_of_not_lt c98) c99
  by_cases c100 : g < 98098
  · exact blk a5_117 (Nat.le_of_not_lt c99) c100
  by_cases c101 : g < 98099
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a5_118 a5_119) a5_120) a5_121)) (Nat.le_of_not_lt c100) c101
  by_cases c102 : g < 98443
  · exact blk a5_122 (Nat.le_of_not_lt c101) c102
  by_cases c103 : g < 98444
  · exact blk a5_123 (Nat.le_of_not_lt c102) c103
  by_cases c104 : g < 98445
  · exact blk a5_124 (Nat.le_of_not_lt c103) c104
  by_cases c105 : g < 98446
  · exact blk a5_125 (Nat.le_of_not_lt c104) c105
  by_cases c106 : g < 98447
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) a5_126 a5_127) a5_128)) (Nat.le_of_not_lt c105) c106
  by_cases c107 : g < 99131
  · exact blk a5_129 (Nat.le_of_not_lt c106) c107
  by_cases c108 : g < 99813
  · exact blk a5_130 (Nat.le_of_not_lt c107) c108
  by_cases c109 : g < 99814
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a5_131 a5_132) a5_133) a5_134)) (Nat.le_of_not_lt c108) c109
  by_cases c110 : g < 100854
  · exact blk a5_135 (Nat.le_of_not_lt c109) c110
  by_cases c111 : g < 100859
  · exact blk a5_136 (Nat.le_of_not_lt c110) c111
  by_cases c112 : g < 100864
  · exact blk a5_137 (Nat.le_of_not_lt c111) c112
  by_cases c113 : g < 100868
  · exact blk a5_138 (Nat.le_of_not_lt c112) c113
  by_cases c114 : g < 100873
  · exact blk a5_139 (Nat.le_of_not_lt c113) c114
  by_cases c115 : g < 100878
  · exact blk a5_140 (Nat.le_of_not_lt c114) c115
  by_cases c116 : g < 100880
  · exact blk a5_141 (Nat.le_of_not_lt c115) c116
  by_cases c117 : g < 100882
  · exact blk a5_142 (Nat.le_of_not_lt c116) c117
  by_cases c118 : g < 100883
  · exact blk (one_a (all_cat (a := 0) (k := 5) (l := 2) a5_143 a5_144)) (Nat.le_of_not_lt c117) c118
  by_cases c119 : g < 101226
  · exact blk a5_145 (Nat.le_of_not_lt c118) c119
  by_cases c120 : g < 101553
  · exact blk a5_146 (Nat.le_of_not_lt c119) c120
  by_cases c121 : g < 101886
  · exact blk a5_147 (Nat.le_of_not_lt c120) c121
  by_cases c122 : g < 101907
  · exact blk a5_148 (Nat.le_of_not_lt c121) c122
  by_cases c123 : g < 102228
  · exact blk a5_149 (Nat.le_of_not_lt c122) c123
  by_cases c124 : g < 102235
  · exact blk a5_150 (Nat.le_of_not_lt c123) c124
  by_cases c125 : g < 102242
  · exact blk a5_151 (Nat.le_of_not_lt c124) c125
  by_cases c126 : g < 102249
  · exact blk a5_152 (Nat.le_of_not_lt c125) c126
  by_cases c127 : g < 102250
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) a5_153 a5_154) a5_155)) (Nat.le_of_not_lt c126) c127
  by_cases c128 : g < 103290
  · exact blk a5_156 (Nat.le_of_not_lt c127) c128
  by_cases c129 : g < 103976
  · exact blk a5_157 (Nat.le_of_not_lt c128) c129
  by_cases c130 : g < 105659
  · exact blk a5_158 (Nat.le_of_not_lt c129) c130
  by_cases c131 : g < 105676
  · exact blk a5_159 (Nat.le_of_not_lt c130) c131
  by_cases c132 : g < 106355
  · exact blk a5_160 (Nat.le_of_not_lt c131) c132
  by_cases c133 : g < 107044
  · exact blk a5_161 (Nat.le_of_not_lt c132) c133
  by_cases c134 : g < 108055
  · exact blk a5_162 (Nat.le_of_not_lt c133) c134
  by_cases c135 : g < 108401
  · exact blk a5_163 (Nat.le_of_not_lt c134) c135
  by_cases c136 : g < 109424
  · exact blk a5_164 (Nat.le_of_not_lt c135) c136
  by_cases c137 : g < 112161
  · exact blk a5_165 (Nat.le_of_not_lt c136) c137
  by_cases c138 : g < 112162
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a5_166 a5_167) a5_168) a5_169)) (Nat.le_of_not_lt c137) c138
  by_cases c139 : g < 112504
  · exact blk a5_170 (Nat.le_of_not_lt c138) c139
  by_cases c140 : g < 112505
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a5_171 a5_172) a5_173) a5_174)) (Nat.le_of_not_lt c139) c140
  exact blk a5_175 (Nat.le_of_not_lt c140) hN

theorem allA6 : ∀ g, g < nidx 6 → okIdx Ft Pt 20000 2 6 g = true := by
  intro g hg
  have hN : g < 175616 := hg
  have h0 : 0 ≤ g := Nat.zero_le g
  by_cases c0 : g < 93
  · exact blk a6_0 h0 c0
  by_cases c1 : g < 110
  · exact blk a6_1 (Nat.le_of_not_lt c0) c1
  by_cases c2 : g < 142
  · exact blk a6_2 (Nat.le_of_not_lt c1) c2
  by_cases c3 : g < 157
  · exact blk a6_3 (Nat.le_of_not_lt c2) c3
  by_cases c4 : g < 171
  · exact blk a6_4 (Nat.le_of_not_lt c3) c4
  by_cases c5 : g < 182
  · exact blk a6_5 (Nat.le_of_not_lt c4) c5
  by_cases c6 : g < 212
  · exact blk a6_6 (Nat.le_of_not_lt c5) c6
  by_cases c7 : g < 226
  · exact blk a6_7 (Nat.le_of_not_lt c6) c7
  by_cases c8 : g < 238
  · exact blk a6_8 (Nat.le_of_not_lt c7) c8
  by_cases c9 : g < 267
  · exact blk a6_9 (Nat.le_of_not_lt c8) c9
  by_cases c10 : g < 282
  · exact blk a6_10 (Nat.le_of_not_lt c9) c10
  by_cases c11 : g < 294
  · exact blk a6_11 (Nat.le_of_not_lt c10) c11
  by_cases c12 : g < 308
  · exact blk a6_12 (Nat.le_of_not_lt c11) c12
  by_cases c13 : g < 338
  · exact blk a6_13 (Nat.le_of_not_lt c12) c13
  by_cases c14 : g < 350
  · exact blk a6_14 (Nat.le_of_not_lt c13) c14
  by_cases c15 : g < 364
  · exact blk a6_15 (Nat.le_of_not_lt c14) c15
  by_cases c16 : g < 374
  · exact blk a6_16 (Nat.le_of_not_lt c15) c16
  by_cases c17 : g < 398
  · exact blk a6_17 (Nat.le_of_not_lt c16) c17
  by_cases c18 : g < 405
  · exact blk a6_18 (Nat.le_of_not_lt c17) c18
  by_cases c19 : g < 412
  · exact blk a6_19 (Nat.le_of_not_lt c18) c19
  by_cases c20 : g < 419
  · exact blk a6_20 (Nat.le_of_not_lt c19) c20
  by_cases c21 : g < 426
  · exact blk a6_21 (Nat.le_of_not_lt c20) c21
  by_cases c22 : g < 433
  · exact blk a6_22 (Nat.le_of_not_lt c21) c22
  by_cases c23 : g < 436
  · exact blk a6_23 (Nat.le_of_not_lt c22) c23
  by_cases c24 : g < 438
  · exact blk a6_24 (Nat.le_of_not_lt c23) c24
  by_cases c25 : g < 439
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) a6_25 a6_26)) (Nat.le_of_not_lt c24) c25
  by_cases c26 : g < 759
  · exact blk a6_27 (Nat.le_of_not_lt c25) c26
  by_cases c27 : g < 919
  · exact blk a6_28 (Nat.le_of_not_lt c26) c27
  by_cases c28 : g < 1115
  · exact blk a6_29 (Nat.le_of_not_lt c27) c28
  by_cases c29 : g < 1238
  · exact blk a6_30 (Nat.le_of_not_lt c28) c29
  by_cases c30 : g < 1355
  · exact blk a6_31 (Nat.le_of_not_lt c29) c30
  by_cases c31 : g < 1437
  · exact blk a6_32 (Nat.le_of_not_lt c30) c31
  by_cases c32 : g < 1625
  · exact blk a6_33 (Nat.le_of_not_lt c31) c32
  by_cases c33 : g < 1761
  · exact blk a6_34 (Nat.le_of_not_lt c32) c33
  by_cases c34 : g < 1889
  · exact blk a6_35 (Nat.le_of_not_lt c33) c34
  by_cases c35 : g < 1961
  · exact blk a6_36 (Nat.le_of_not_lt c34) c35
  by_cases c36 : g < 2136
  · exact blk a6_37 (Nat.le_of_not_lt c35) c36
  by_cases c37 : g < 2184
  · exact blk a6_38 (Nat.le_of_not_lt c36) c37
  by_cases c38 : g < 2216
  · exact blk a6_39 (Nat.le_of_not_lt c37) c38
  by_cases c39 : g < 2256
  · exact blk a6_40 (Nat.le_of_not_lt c38) c39
  by_cases c40 : g < 2288
  · exact blk a6_41 (Nat.le_of_not_lt c39) c40
  by_cases c41 : g < 2328
  · exact blk a6_42 (Nat.le_of_not_lt c40) c41
  by_cases c42 : g < 2352
  · exact blk a6_43 (Nat.le_of_not_lt c41) c42
  by_cases c43 : g < 2392
  · exact blk a6_44 (Nat.le_of_not_lt c42) c43
  by_cases c44 : g < 2416
  · exact blk a6_45 (Nat.le_of_not_lt c43) c44
  by_cases c45 : g < 2448
  · exact blk a6_46 (Nat.le_of_not_lt c44) c45
  by_cases c46 : g < 2464
  · exact blk a6_47 (Nat.le_of_not_lt c45) c46
  by_cases c47 : g < 2480
  · exact blk a6_48 (Nat.le_of_not_lt c46) c47
  by_cases c48 : g < 2481
  · exact blk (one_a (all_cat (a := 0) (k := 5) (l := 2) a6_49 a6_50)) (Nat.le_of_not_lt c47) c48
  by_cases c49 : g < 3899
  · exact blk a6_51 (Nat.le_of_not_lt c48) c49
  by_cases c50 : g < 4028
  · exact blk a6_52 (Nat.le_of_not_lt c49) c50
  by_cases c51 : g < 4543
  · exact blk a6_53 (Nat.le_of_not_lt c50) c51
  by_cases c52 : g < 5561
  · exact blk a6_54 (Nat.le_of_not_lt c51) c52
  by_cases c53 : g < 6072
  · exact blk a6_55 (Nat.le_of_not_lt c52) c53
  by_cases c54 : g < 7283
  · exact blk a6_56 (Nat.le_of_not_lt c53) c54
  by_cases c55 : g < 7386
  · exact blk a6_57 (Nat.le_of_not_lt c54) c55
  by_cases c56 : g < 7462
  · exact blk a6_58 (Nat.le_of_not_lt c55) c56
  by_cases c57 : g < 7539
  · exact blk a6_59 (Nat.le_of_not_lt c56) c57
  by_cases c58 : g < 7590
  · exact blk a6_60 (Nat.le_of_not_lt c57) c58
  by_cases c59 : g < 7959
  · exact blk a6_61 (Nat.le_of_not_lt c58) c59
  by_cases c60 : g < 8475
  · exact blk a6_62 (Nat.le_of_not_lt c59) c60
  by_cases c61 : g < 8945
  · exact blk a6_63 (Nat.le_of_not_lt c60) c61
  by_cases c62 : g < 9392
  · exact blk a6_64 (Nat.le_of_not_lt c61) c62
  by_cases c63 : g < 9576
  · exact blk a6_65 (Nat.le_of_not_lt c62) c63
  by_cases c64 : g < 10828
  · exact blk a6_66 (Nat.le_of_not_lt c63) c64
  by_cases c65 : g < 10955
  · exact blk a6_67 (Nat.le_of_not_lt c64) c65
  by_cases c66 : g < 11081
  · exact blk a6_68 (Nat.le_of_not_lt c65) c66
  by_cases c67 : g < 11147
  · exact blk a6_69 (Nat.le_of_not_lt c66) c67
  by_cases c68 : g < 11535
  · exact blk a6_70 (Nat.le_of_not_lt c67) c68
  by_cases c69 : g < 12425
  · exact blk a6_71 (Nat.le_of_not_lt c68) c69
  by_cases c70 : g < 13000
  · exact blk a6_72 (Nat.le_of_not_lt c69) c70
  by_cases c71 : g < 13192
  · exact blk a6_73 (Nat.le_of_not_lt c70) c71
  by_cases c72 : g < 17024
  · exact blk a6_74 (Nat.le_of_not_lt c71) c72
  by_cases c73 : g < 17088
  · exact blk a6_75 (Nat.le_of_not_lt c72) c73
  by_cases c74 : g < 17152
  · exact blk a6_76 (Nat.le_of_not_lt c73) c74
  by_cases c75 : g < 17216
  · exact blk a6_77 (Nat.le_of_not_lt c74) c75
  by_cases c76 : g < 17280
  · exact blk a6_78 (Nat.le_of_not_lt c75) c76
  by_cases c77 : g < 17281
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) a6_79 a6_80) a6_81)) (Nat.le_of_not_lt c76) c77
  by_cases c78 : g < 17536
  · exact blk a6_82 (Nat.le_of_not_lt c77) c78
  by_cases c79 : g < 17600
  · exact blk a6_83 (Nat.le_of_not_lt c78) c79
  by_cases c80 : g < 17664
  · exact blk a6_84 (Nat.le_of_not_lt c79) c80
  by_cases c81 : g < 17728
  · exact blk a6_85 (Nat.le_of_not_lt c80) c81
  by_cases c82 : g < 17792
  · exact blk a6_86 (Nat.le_of_not_lt c81) c82
  by_cases c83 : g < 17793
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) a6_87 a6_88) a6_89)) (Nat.le_of_not_lt c82) c83
  by_cases c84 : g < 25566
  · exact blk a6_90 (Nat.le_of_not_lt c83) c84
  by_cases c85 : g < 25585
  · exact blk a6_91 (Nat.le_of_not_lt c84) c85
  by_cases c86 : g < 26087
  · exact blk a6_92 (Nat.le_of_not_lt c85) c86
  by_cases c87 : g < 27121
  · exact blk a6_93 (Nat.le_of_not_lt c86) c87
  by_cases c88 : g < 27632
  · exact blk a6_94 (Nat.le_of_not_lt c87) c88
  by_cases c89 : g < 29695
  · exact blk a6_95 (Nat.le_of_not_lt c88) c89
  by_cases c90 : g < 32748
  · exact blk a6_96 (Nat.le_of_not_lt c89) c90
  by_cases c91 : g < 36297
  · exact blk a6_97 (Nat.le_of_not_lt c90) c91
  by_cases c92 : g < 42432
  · exact blk a6_98 (Nat.le_of_not_lt c91) c92
  by_cases c93 : g < 42944
  · exact blk a6_99 (Nat.le_of_not_lt c92) c93
  by_cases c94 : g < 50334
  · exact blk a6_100 (Nat.le_of_not_lt c93) c94
  by_cases c95 : g < 50410
  · exact blk a6_101 (Nat.le_of_not_lt c94) c95
  by_cases c96 : g < 50485
  · exact blk a6_102 (Nat.le_of_not_lt c95) c96
  by_cases c97 : g < 50578
  · exact blk a6_103 (Nat.le_of_not_lt c96) c97
  by_cases c98 : g < 51039
  · exact blk a6_104 (Nat.le_of_not_lt c97) c98
  by_cases c99 : g < 51929
  · exact blk a6_105 (Nat.le_of_not_lt c98) c99
  by_cases c100 : g < 52448
  · exact blk a6_106 (Nat.le_of_not_lt c99) c100
  by_cases c101 : g < 52616
  · exact blk a6_107 (Nat.le_of_not_lt c100) c101
  by_cases c102 : g < 54591
  · exact blk a6_108 (Nat.le_of_not_lt c101) c102
  by_cases c103 : g < 57582
  · exact blk a6_109 (Nat.le_of_not_lt c102) c103
  by_cases c104 : g < 58295
  · exact blk a6_110 (Nat.le_of_not_lt c103) c104
  by_cases c105 : g < 59800
  · exact blk a6_111 (Nat.le_of_not_lt c104) c105
  by_cases c106 : g < 62665
  · exact blk a6_112 (Nat.le_of_not_lt c105) c106
  by_cases c107 : g < 67392
  · exact blk a6_113 (Nat.le_of_not_lt c106) c107
  by_cases c108 : g < 67968
  · exact blk a6_114 (Nat.le_of_not_lt c107) c108
  by_cases c109 : g < 75350
  · exact blk a6_115 (Nat.le_of_not_lt c108) c109
  by_cases c110 : g < 75364
  · exact blk a6_116 (Nat.le_of_not_lt c109) c110
  by_cases c111 : g < 75378
  · exact blk a6_117 (Nat.le_of_not_lt c110) c111
  by_cases c112 : g < 75895
  · exact blk a6_118 (Nat.le_of_not_lt c111) c112
  by_cases c113 : g < 76905
  · exact blk a6_119 (Nat.le_of_not_lt c112) c113
  by_cases c114 : g < 77408
  · exact blk a6_120 (Nat.le_of_not_lt c113) c114
  by_cases c115 : g < 78971
  · exact blk a6_121 (Nat.le_of_not_lt c114) c115
  by_cases c116 : g < 82532
  · exact blk a6_122 (Nat.le_of_not_lt c115) c116
  by_cases c117 : g < 84576
  · exact blk a6_123 (Nat.le_of_not_lt c116) c117
  by_cases c118 : g < 87625
  · exact blk a6_124 (Nat.le_of_not_lt c117) c118
  by_cases c119 : g < 92736
  · exact blk a6_125 (Nat.le_of_not_lt c118) c119
  by_cases c120 : g < 102736
  · exact blk a6_126 (Nat.le_of_not_lt c119) c120
  by_cases c121 : g < 112736
  · exact blk a6_127 (Nat.le_of_not_lt c120) c121
  by_cases c122 : g < 120832
  · exact blk a6_128 (Nat.le_of_not_lt c121) c122
  by_cases c123 : g < 120833
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a6_129 a6_130) a6_131) a6_132)) (Nat.le_of_not_lt c122) c123
  by_cases c124 : g < 121858
  · exact blk a6_133 (Nat.le_of_not_lt c123) c124
  by_cases c125 : g < 121859
  · exact blk a6_134 (Nat.le_of_not_lt c124) c125
  by_cases c126 : g < 121860
  · exact blk a6_135 (Nat.le_of_not_lt c125) c126
  by_cases c127 : g < 121861
  · exact blk a6_136 (Nat.le_of_not_lt c126) c127
  by_cases c128 : g < 121862
  · exact blk a6_137 (Nat.le_of_not_lt c127) c128
  by_cases c129 : g < 121863
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) a6_138 a6_139) a6_140)) (Nat.le_of_not_lt c128) c129
  by_cases c130 : g < 122884
  · exact blk a6_141 (Nat.le_of_not_lt c129) c130
  by_cases c131 : g < 123393
  · exact blk a6_142 (Nat.le_of_not_lt c130) c131
  by_cases c132 : g < 123904
  · exact blk a6_143 (Nat.le_of_not_lt c131) c132
  by_cases c133 : g < 123905
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a6_144 a6_145) a6_146) a6_147)) (Nat.le_of_not_lt c132) c133
  by_cases c134 : g < 133905
  · exact blk a6_148 (Nat.le_of_not_lt c133) c134
  by_cases c135 : g < 143905
  · exact blk a6_149 (Nat.le_of_not_lt c134) c135
  by_cases c136 : g < 145920
  · exact blk a6_150 (Nat.le_of_not_lt c135) c136
  by_cases c137 : g < 145921
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a6_151 a6_152) a6_153) a6_154)) (Nat.le_of_not_lt c136) c137
  by_cases c138 : g < 146432
  · exact blk a6_155 (Nat.le_of_not_lt c137) c138
  by_cases c139 : g < 146433
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a6_156 a6_157) a6_158) a6_159)) (Nat.le_of_not_lt c138) c139
  by_cases c140 : g < 146946
  · exact blk a6_160 (Nat.le_of_not_lt c139) c140
  by_cases c141 : g < 146947
  · exact blk a6_161 (Nat.le_of_not_lt c140) c141
  by_cases c142 : g < 146948
  · exact blk a6_162 (Nat.le_of_not_lt c141) c142
  by_cases c143 : g < 146949
  · exact blk a6_163 (Nat.le_of_not_lt c142) c143
  by_cases c144 : g < 146950
  · exact blk a6_164 (Nat.le_of_not_lt c143) c144
  by_cases c145 : g < 146951
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) a6_165 a6_166) a6_167)) (Nat.le_of_not_lt c144) c145
  by_cases c146 : g < 147972
  · exact blk a6_168 (Nat.le_of_not_lt c145) c146
  by_cases c147 : g < 148481
  · exact blk a6_169 (Nat.le_of_not_lt c146) c147
  by_cases c148 : g < 148992
  · exact blk a6_170 (Nat.le_of_not_lt c147) c148
  by_cases c149 : g < 148993
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a6_171 a6_172) a6_173) a6_174)) (Nat.le_of_not_lt c148) c149
  by_cases c150 : g < 150542
  · exact blk a6_175 (Nat.le_of_not_lt c149) c150
  by_cases c151 : g < 150547
  · exact blk a6_176 (Nat.le_of_not_lt c150) c151
  by_cases c152 : g < 150550
  · exact blk a6_177 (Nat.le_of_not_lt c151) c152
  by_cases c153 : g < 150555
  · exact blk a6_178 (Nat.le_of_not_lt c152) c153
  by_cases c154 : g < 150558
  · exact blk a6_179 (Nat.le_of_not_lt c153) c154
  by_cases c155 : g < 150563
  · exact blk a6_180 (Nat.le_of_not_lt c154) c155
  by_cases c156 : g < 150566
  · exact blk a6_181 (Nat.le_of_not_lt c155) c156
  by_cases c157 : g < 150571
  · exact blk a6_182 (Nat.le_of_not_lt c156) c157
  by_cases c158 : g < 150574
  · exact blk a6_183 (Nat.le_of_not_lt c157) c158
  by_cases c159 : g < 150578
  · exact blk a6_184 (Nat.le_of_not_lt c158) c159
  by_cases c160 : g < 150580
  · exact blk a6_185 (Nat.le_of_not_lt c159) c160
  by_cases c161 : g < 150582
  · exact blk a6_186 (Nat.le_of_not_lt c160) c161
  by_cases c162 : g < 150583
  · exact blk (one_a (all_cat (a := 0) (k := 5) (l := 2) a6_187 a6_188)) (Nat.le_of_not_lt c161) c162
  by_cases c163 : g < 151095
  · exact blk a6_189 (Nat.le_of_not_lt c162) c163
  by_cases c164 : g < 151578
  · exact blk a6_190 (Nat.le_of_not_lt c163) c164
  by_cases c165 : g < 151603
  · exact blk a6_191 (Nat.le_of_not_lt c164) c165
  by_cases c166 : g < 152089
  · exact blk a6_192 (Nat.le_of_not_lt c165) c166
  by_cases c167 : g < 152113
  · exact blk a6_193 (Nat.le_of_not_lt c166) c167
  by_cases c168 : g < 152592
  · exact blk a6_194 (Nat.le_of_not_lt c167) c168
  by_cases c169 : g < 152600
  · exact blk a6_195 (Nat.le_of_not_lt c168) c169
  by_cases c170 : g < 152608
  · exact blk a6_196 (Nat.le_of_not_lt c169) c170
  by_cases c171 : g < 152616
  · exact blk a6_197 (Nat.le_of_not_lt c170) c171
  by_cases c172 : g < 152624
  · exact blk a6_198 (Nat.le_of_not_lt c171) c172
  by_cases c173 : g < 152625
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) a6_199 a6_200) a6_201)) (Nat.le_of_not_lt c172) c173
  by_cases c174 : g < 154174
  · exact blk a6_202 (Nat.le_of_not_lt c173) c174
  by_cases c175 : g < 155197
  · exact blk a6_203 (Nat.le_of_not_lt c174) c175
  by_cases c176 : g < 156216
  · exact blk a6_204 (Nat.le_of_not_lt c175) c176
  by_cases c177 : g < 157717
  · exact blk a6_205 (Nat.le_of_not_lt c176) c177
  by_cases c178 : g < 157734
  · exact blk a6_206 (Nat.le_of_not_lt c177) c178
  by_cases c179 : g < 157750
  · exact blk a6_207 (Nat.le_of_not_lt c178) c179
  by_cases c180 : g < 158773
  · exact blk a6_208 (Nat.le_of_not_lt c179) c180
  by_cases c181 : g < 159784
  · exact blk a6_209 (Nat.le_of_not_lt c180) c181
  by_cases c182 : g < 161291
  · exact blk a6_210 (Nat.le_of_not_lt c181) c182
  by_cases c183 : g < 161294
  · exact blk a6_211 (Nat.le_of_not_lt c182) c183
  by_cases c184 : g < 162825
  · exact blk a6_212 (Nat.le_of_not_lt c183) c184
  by_cases c185 : g < 167424
  · exact blk a6_213 (Nat.le_of_not_lt c184) c185
  by_cases c186 : g < 167425
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a6_214 a6_215) a6_216) a6_217)) (Nat.le_of_not_lt c185) c186
  by_cases c187 : g < 167936
  · exact blk a6_218 (Nat.le_of_not_lt c186) c187
  by_cases c188 : g < 167937
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a6_219 a6_220) a6_221) a6_222)) (Nat.le_of_not_lt c187) c188
  exact blk a6_223 (Nat.le_of_not_lt c188) hN

theorem allA7 : ∀ g, g < nidx 7 → okIdx Ft Pt 20000 2 7 g = true := by
  intro g hg
  have hN : g < 250047 := hg
  have h0 : 0 ≤ g := Nat.zero_le g
  by_cases c0 : g < 111
  · exact blk a7_0 h0 c0
  by_cases c1 : g < 129
  · exact blk a7_1 (Nat.le_of_not_lt c0) c1
  by_cases c2 : g < 147
  · exact blk a7_2 (Nat.le_of_not_lt c1) c2
  by_cases c3 : g < 181
  · exact blk a7_3 (Nat.le_of_not_lt c2) c3
  by_cases c4 : g < 194
  · exact blk a7_4 (Nat.le_of_not_lt c3) c4
  by_cases c5 : g < 208
  · exact blk a7_5 (Nat.le_of_not_lt c4) c5
  by_cases c6 : g < 221
  · exact blk a7_6 (Nat.le_of_not_lt c5) c6
  by_cases c7 : g < 232
  · exact blk a7_7 (Nat.le_of_not_lt c6) c7
  by_cases c8 : g < 264
  · exact blk a7_8 (Nat.le_of_not_lt c7) c8
  by_cases c9 : g < 277
  · exact blk a7_9 (Nat.le_of_not_lt c8) c9
  by_cases c10 : g < 291
  · exact blk a7_10 (Nat.le_of_not_lt c9) c10
  by_cases c11 : g < 304
  · exact blk a7_11 (Nat.le_of_not_lt c10) c11
  by_cases c12 : g < 334
  · exact blk a7_12 (Nat.le_of_not_lt c11) c12
  by_cases c13 : g < 349
  · exact blk a7_13 (Nat.le_of_not_lt c12) c13
  by_cases c14 : g < 363
  · exact blk a7_14 (Nat.le_of_not_lt c13) c14
  by_cases c15 : g < 376
  · exact blk a7_15 (Nat.le_of_not_lt c14) c15
  by_cases c16 : g < 390
  · exact blk a7_16 (Nat.le_of_not_lt c15) c16
  by_cases c17 : g < 420
  · exact blk a7_17 (Nat.le_of_not_lt c16) c17
  by_cases c18 : g < 435
  · exact blk a7_18 (Nat.le_of_not_lt c17) c18
  by_cases c19 : g < 448
  · exact blk a7_19 (Nat.le_of_not_lt c18) c19
  by_cases c20 : g < 462
  · exact blk a7_20 (Nat.le_of_not_lt c19) c20
  by_cases c21 : g < 475
  · exact blk a7_21 (Nat.le_of_not_lt c20) c21
  by_cases c22 : g < 507
  · exact blk a7_22 (Nat.le_of_not_lt c21) c22
  by_cases c23 : g < 520
  · exact blk a7_23 (Nat.le_of_not_lt c22) c23
  by_cases c24 : g < 534
  · exact blk a7_24 (Nat.le_of_not_lt c23) c24
  by_cases c25 : g < 547
  · exact blk a7_25 (Nat.le_of_not_lt c24) c25
  by_cases c26 : g < 577
  · exact blk a7_26 (Nat.le_of_not_lt c25) c26
  by_cases c27 : g < 586
  · exact blk a7_27 (Nat.le_of_not_lt c26) c27
  by_cases c28 : g < 592
  · exact blk a7_28 (Nat.le_of_not_lt c27) c28
  by_cases c29 : g < 599
  · exact blk a7_29 (Nat.le_of_not_lt c28) c29
  by_cases c30 : g < 606
  · exact blk a7_30 (Nat.le_of_not_lt c29) c30
  by_cases c31 : g < 613
  · exact blk a7_31 (Nat.le_of_not_lt c30) c31
  by_cases c32 : g < 619
  · exact blk a7_32 (Nat.le_of_not_lt c31) c32
  by_cases c33 : g < 626
  · exact blk a7_33 (Nat.le_of_not_lt c32) c33
  by_cases c34 : g < 632
  · exact blk a7_34 (Nat.le_of_not_lt c33) c34
  by_cases c35 : g < 635
  · exact blk a7_35 (Nat.le_of_not_lt c34) c35
  by_cases c36 : g < 637
  · exact blk a7_36 (Nat.le_of_not_lt c35) c36
  by_cases c37 : g < 638
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) a7_37 a7_38)) (Nat.le_of_not_lt c36) c37
  by_cases c38 : g < 1025
  · exact blk a7_39 (Nat.le_of_not_lt c37) c38
  by_cases c39 : g < 1205
  · exact blk a7_40 (Nat.le_of_not_lt c38) c39
  by_cases c40 : g < 1349
  · exact blk a7_41 (Nat.le_of_not_lt c39) c40
  by_cases c41 : g < 1589
  · exact blk a7_42 (Nat.le_of_not_lt c40) c41
  by_cases c42 : g < 1690
  · exact blk a7_43 (Nat.le_of_not_lt c41) c42
  by_cases c43 : g < 1807
  · exact blk a7_44 (Nat.le_of_not_lt c42) c43
  by_cases c44 : g < 1904
  · exact blk a7_45 (Nat.le_of_not_lt c43) c44
  by_cases c45 : g < 2001
  · exact blk a7_46 (Nat.le_of_not_lt c44) c45
  by_cases c46 : g < 2066
  · exact blk a7_47 (Nat.le_of_not_lt c45) c46
  by_cases c47 : g < 2095
  · exact blk a7_48 (Nat.le_of_not_lt c46) c47
  by_cases c48 : g < 2413
  · exact blk a7_49 (Nat.le_of_not_lt c47) c48
  by_cases c49 : g < 2557
  · exact blk a7_50 (Nat.le_of_not_lt c48) c49
  by_cases c50 : g < 2701
  · exact blk a7_51 (Nat.le_of_not_lt c49) c50
  by_cases c51 : g < 2791
  · exact blk a7_52 (Nat.le_of_not_lt c50) c51
  by_cases c52 : g < 3015
  · exact blk a7_53 (Nat.le_of_not_lt c51) c52
  by_cases c53 : g < 3060
  · exact blk a7_54 (Nat.le_of_not_lt c52) c53
  by_cases c54 : g < 3114
  · exact blk a7_55 (Nat.le_of_not_lt c53) c54
  by_cases c55 : g < 3141
  · exact blk a7_56 (Nat.le_of_not_lt c54) c55
  by_cases c56 : g < 3186
  · exact blk a7_57 (Nat.le_of_not_lt c55) c56
  by_cases c57 : g < 3222
  · exact blk a7_58 (Nat.le_of_not_lt c56) c57
  by_cases c58 : g < 3267
  · exact blk a7_59 (Nat.le_of_not_lt c57) c58
  by_cases c59 : g < 3303
  · exact blk a7_60 (Nat.le_of_not_lt c58) c59
  by_cases c60 : g < 3348
  · exact blk a7_61 (Nat.le_of_not_lt c59) c60
  by_cases c61 : g < 3384
  · exact blk a7_62 (Nat.le_of_not_lt c60) c61
  by_cases c62 : g < 3429
  · exact blk a7_63 (Nat.le_of_not_lt c61) c62
  by_cases c63 : g < 3465
  · exact blk a7_64 (Nat.le_of_not_lt c62) c63
  by_cases c64 : g < 3501
  · exact blk a7_65 (Nat.le_of_not_lt c63) c64
  by_cases c65 : g < 3519
  · exact blk a7_66 (Nat.le_of_not_lt c64) c65
  by_cases c66 : g < 3537
  · exact blk a7_67 (Nat.le_of_not_lt c65) c66
  by_cases c67 : g < 3546
  · exact blk a7_68 (Nat.le_of_not_lt c66) c67
  by_cases c68 : g < 3547
  · exact blk (one_a (all_cat (a := 0) (k := 5) (l := 2) a7_69 a7_70)) (Nat.le_of_not_lt c67) c68
  by_cases c69 : g < 5425
  · exact blk a7_71 (Nat.le_of_not_lt c68) c69
  by_cases c70 : g < 5664
  · exact blk a7_72 (Nat.le_of_not_lt c69) c70
  by_cases c71 : g < 5748
  · exact blk a7_73 (Nat.le_of_not_lt c70) c71
  by_cases c72 : g < 6479
  · exact blk a7_74 (Nat.le_of_not_lt c71) c72
  by_cases c73 : g < 7525
  · exact blk a7_75 (Nat.le_of_not_lt c72) c73
  by_cases c74 : g < 8415
  · exact blk a7_76 (Nat.le_of_not_lt c73) c74
  by_cases c75 : g < 8658
  · exact blk a7_77 (Nat.le_of_not_lt c74) c75
  by_cases c76 : g < 10339
  · exact blk a7_78 (Nat.le_of_not_lt c75) c76
  by_cases c77 : g < 10425
  · exact blk a7_79 (Nat.le_of_not_lt c76) c77
  by_cases c78 : g < 10504
  · exact blk a7_80 (Nat.le_of_not_lt c77) c78
  by_cases c79 : g < 10582
  · exact blk a7_81 (Nat.le_of_not_lt c78) c79
  by_cases c80 : g < 10661
  · exact blk a7_82 (Nat.le_of_not_lt c79) c80
  by_cases c81 : g < 10740
  · exact blk a7_83 (Nat.le_of_not_lt c80) c81
  by_cases c82 : g < 10805
  · exact blk a7_84 (Nat.le_of_not_lt c81) c82
  by_cases c83 : g < 10831
  · exact blk a7_85 (Nat.le_of_not_lt c82) c83
  by_cases c84 : g < 11312
  · exact blk a7_86 (Nat.le_of_not_lt c83) c84
  by_cases c85 : g < 11886
  · exact blk a7_87 (Nat.le_of_not_lt c84) c85
  by_cases c86 : g < 12193
  · exact blk a7_88 (Nat.le_of_not_lt c85) c86
  by_cases c87 : g < 12691
  · exact blk a7_89 (Nat.le_of_not_lt c86) c87
  by_cases c88 : g < 13302
  · exact blk a7_90 (Nat.le_of_not_lt c87) c88
  by_cases c89 : g < 13482
  · exact blk a7_91 (Nat.le_of_not_lt c88) c89
  by_cases c90 : g < 13662
  · exact blk a7_92 (Nat.le_of_not_lt c89) c90
  by_cases c91 : g < 15401
  · exact blk a7_93 (Nat.le_of_not_lt c90) c91
  by_cases c92 : g < 15487
  · exact blk a7_94 (Nat.le_of_not_lt c91) c92
  by_cases c93 : g < 15645
  · exact blk a7_95 (Nat.le_of_not_lt c92) c93
  by_cases c94 : g < 15730
  · exact blk a7_96 (Nat.le_of_not_lt c93) c94
  by_cases c95 : g < 15887
  · exact blk a7_97 (Nat.le_of_not_lt c94) c95
  by_cases c96 : g < 15892
  · exact blk a7_98 (Nat.le_of_not_lt c95) c96
  by_cases c97 : g < 16945
  · exact blk a7_99 (Nat.le_of_not_lt c96) c97
  by_cases c98 : g < 17830
  · exact blk a7_100 (Nat.le_of_not_lt c97) c98
  by_cases c99 : g < 18477
  · exact blk a7_101 (Nat.le_of_not_lt c98) c99
  by_cases c100 : g < 18801
  · exact blk a7_102 (Nat.le_of_not_lt c99) c100
  by_cases c101 : g < 24219
  · exact blk a7_103 (Nat.le_of_not_lt c100) c101
  by_cases c102 : g < 24300
  · exact blk a7_104 (Nat.le_of_not_lt c101) c102
  by_cases c103 : g < 24381
  · exact blk a7_105 (Nat.le_of_not_lt c102) c103
  by_cases c104 : g < 24462
  · exact blk a7_106 (Nat.le_of_not_lt c103) c104
  by_cases c105 : g < 24543
  · exact blk a7_107 (Nat.le_of_not_lt c104) c105
  by_cases c106 : g < 24624
  · exact blk a7_108 (Nat.le_of_not_lt c105) c106
  by_cases c107 : g < 24625
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) a7_109 a7_110) a7_111)) (Nat.le_of_not_lt c106) c107
  by_cases c108 : g < 24948
  · exact blk a7_112 (Nat.le_of_not_lt c107) c108
  by_cases c109 : g < 25029
  · exact blk a7_113 (Nat.le_of_not_lt c108) c109
  by_cases c110 : g < 25110
  · exact blk a7_114 (Nat.le_of_not_lt c109) c110
  by_cases c111 : g < 25191
  · exact blk a7_115 (Nat.le_of_not_lt c110) c111
  by_cases c112 : g < 25272
  · exact blk a7_116 (Nat.le_of_not_lt c111) c112
  by_cases c113 : g < 25353
  · exact blk a7_117 (Nat.le_of_not_lt c112) c113
  by_cases c114 : g < 25354
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) a7_118 a7_119) a7_120)) (Nat.le_of_not_lt c113) c114
  by_cases c115 : g < 35354
  · exact blk a7_121 (Nat.le_of_not_lt c114) c115
  by_cases c116 : g < 36401
  · exact blk a7_122 (Nat.le_of_not_lt c115) c116
  by_cases c117 : g < 36420
  · exact blk a7_123 (Nat.le_of_not_lt c116) c117
  by_cases c118 : g < 36436
  · exact blk a7_124 (Nat.le_of_not_lt c117) c118
  by_cases c119 : g < 37169
  · exact blk a7_125 (Nat.le_of_not_lt c118) c119
  by_cases c120 : g < 38602
  · exact blk a7_126 (Nat.le_of_not_lt c119) c120
  by_cases c121 : g < 39330
  · exact blk a7_127 (Nat.le_of_not_lt c120) c121
  by_cases c122 : g < 41548
  · exact blk a7_128 (Nat.le_of_not_lt c121) c122
  by_cases c123 : g < 46599
  · exact blk a7_129 (Nat.le_of_not_lt c122) c123
  by_cases c124 : g < 47357
  · exact blk a7_130 (Nat.le_of_not_lt c123) c124
  by_cases c125 : g < 51690
  · exact blk a7_131 (Nat.le_of_not_lt c124) c125
  by_cases c126 : g < 60426
  · exact blk a7_132 (Nat.le_of_not_lt c125) c126
  by_cases c127 : g < 61155
  · exact blk a7_133 (Nat.le_of_not_lt c126) c127
  by_cases c128 : g < 71155
  · exact blk a7_134 (Nat.le_of_not_lt c127) c128
  by_cases c129 : g < 71674
  · exact blk a7_135 (Nat.le_of_not_lt c128) c129
  by_cases c130 : g < 71751
  · exact blk a7_136 (Nat.le_of_not_lt c129) c130
  by_cases c131 : g < 71827
  · exact blk a7_137 (Nat.le_of_not_lt c130) c131
  by_cases c132 : g < 71904
  · exact blk a7_138 (Nat.le_of_not_lt c131) c132
  by_cases c133 : g < 71980
  · exact blk a7_139 (Nat.le_of_not_lt c132) c133
  by_cases c134 : g < 72057
  · exact blk a7_140 (Nat.le_of_not_lt c133) c134
  by_cases c135 : g < 72728
  · exact blk a7_141 (Nat.le_of_not_lt c134) c135
  by_cases c136 : g < 73426
  · exact blk a7_142 (Nat.le_of_not_lt c135) c136
  by_cases c137 : g < 74224
  · exact blk a7_143 (Nat.le_of_not_lt c136) c137
  by_cases c138 : g < 74691
  · exact blk a7_144 (Nat.le_of_not_lt c137) c138
  by_cases c139 : g < 74871
  · exact blk a7_145 (Nat.le_of_not_lt c138) c139
  by_cases c140 : g < 76867
  · exact blk a7_146 (Nat.le_of_not_lt c139) c140
  by_cases c141 : g < 79695
  · exact blk a7_147 (Nat.le_of_not_lt c140) c141
  by_cases c142 : g < 81956
  · exact blk a7_148 (Nat.le_of_not_lt c141) c142
  by_cases c143 : g < 82193
  · exact blk a7_149 (Nat.le_of_not_lt c142) c143
  by_cases c144 : g < 83545
  · exact blk a7_150 (Nat.le_of_not_lt c143) c144
  by_cases c145 : g < 85014
  · exact blk a7_151 (Nat.le_of_not_lt c144) c145
  by_cases c146 : g < 87249
  · exact blk a7_152 (Nat.le_of_not_lt c145) c146
  by_cases c147 : g < 90243
  · exact blk a7_153 (Nat.le_of_not_lt c146) c147
  by_cases c148 : g < 96066
  · exact blk a7_154 (Nat.le_of_not_lt c147) c148
  by_cases c149 : g < 96795
  · exact blk a7_155 (Nat.le_of_not_lt c148) c149
  by_cases c150 : g < 106795
  · exact blk a7_156 (Nat.le_of_not_lt c149) c150
  by_cases c151 : g < 107269
  · exact blk a7_157 (Nat.le_of_not_lt c150) c151
  by_cases c152 : g < 107283
  · exact blk a7_158 (Nat.le_of_not_lt c151) c152
  by_cases c153 : g < 107296
  · exact blk a7_159 (Nat.le_of_not_lt c152) c153
  by_cases c154 : g < 107310
  · exact blk a7_160 (Nat.le_of_not_lt c153) c154
  by_cases c155 : g < 108044
  · exact blk a7_161 (Nat.le_of_not_lt c154) c155
  by_cases c156 : g < 109450
  · exact blk a7_162 (Nat.le_of_not_lt c155) c156
  by_cases c157 : g < 110187
  · exact blk a7_163 (Nat.le_of_not_lt c156) c157
  by_cases c158 : g < 110223
  · exact blk a7_164 (Nat.le_of_not_lt c157) c158
  by_cases c159 : g < 115335
  · exact blk a7_165 (Nat.le_of_not_lt c158) c159
  by_cases c160 : g < 117511
  · exact blk a7_166 (Nat.le_of_not_lt c159) c160
  by_cases c161 : g < 120411
  · exact blk a7_167 (Nat.le_of_not_lt c160) c161
  by_cases c162 : g < 124026
  · exact blk a7_168 (Nat.le_of_not_lt c161) c162
  by_cases c163 : g < 131301
  · exact blk a7_169 (Nat.le_of_not_lt c162) c163
  by_cases c164 : g < 132030
  · exact blk a7_170 (Nat.le_of_not_lt c163) c164
  by_cases c165 : g < 142030
  · exact blk a7_171 (Nat.le_of_not_lt c164) c165
  by_cases c166 : g < 152030
  · exact blk a7_172 (Nat.le_of_not_lt c165) c166
  by_cases c167 : g < 162030
  · exact blk a7_173 (Nat.le_of_not_lt c166) c167
  by_cases c168 : g < 172030
  · exact blk a7_174 (Nat.le_of_not_lt c167) c168
  by_cases c169 : g < 172044
  · exact blk a7_175 (Nat.le_of_not_lt c168) c169
  by_cases c170 : g < 172045
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a7_176 a7_177) a7_178) a7_179)) (Nat.le_of_not_lt c169) c170
  by_cases c171 : g < 173504
  · exact blk a7_180 (Nat.le_of_not_lt c170) c171
  by_cases c172 : g < 173505
  · exact blk a7_181 (Nat.le_of_not_lt c171) c172
  by_cases c173 : g < 173506
  · exact blk a7_182 (Nat.le_of_not_lt c172) c173
  by_cases c174 : g < 173507
  · exact blk a7_183 (Nat.le_of_not_lt c173) c174
  by_cases c175 : g < 173508
  · exact blk a7_184 (Nat.le_of_not_lt c174) c175
  by_cases c176 : g < 173509
  · exact blk a7_185 (Nat.le_of_not_lt c175) c176
  by_cases c177 : g < 173510
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) a7_186 a7_187) a7_188)) (Nat.le_of_not_lt c176) c177
  by_cases c178 : g < 174964
  · exact blk a7_189 (Nat.le_of_not_lt c177) c178
  by_cases c179 : g < 175690
  · exact blk a7_190 (Nat.le_of_not_lt c178) c179
  by_cases c180 : g < 176418
  · exact blk a7_191 (Nat.le_of_not_lt c179) c180
  by_cases c181 : g < 176419
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a7_192 a7_193) a7_194) a7_195)) (Nat.le_of_not_lt c180) c181
  by_cases c182 : g < 186419
  · exact blk a7_196 (Nat.le_of_not_lt c181) c182
  by_cases c183 : g < 196419
  · exact blk a7_197 (Nat.le_of_not_lt c182) c183
  by_cases c184 : g < 206419
  · exact blk a7_198 (Nat.le_of_not_lt c183) c184
  by_cases c185 : g < 207765
  · exact blk a7_199 (Nat.le_of_not_lt c184) c185
  by_cases c186 : g < 207766
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a7_200 a7_201) a7_202) a7_203)) (Nat.le_of_not_lt c185) c186
  by_cases c187 : g < 208494
  · exact blk a7_204 (Nat.le_of_not_lt c186) c187
  by_cases c188 : g < 208495
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a7_205 a7_206) a7_207) a7_208)) (Nat.le_of_not_lt c187) c188
  by_cases c189 : g < 209225
  · exact blk a7_209 (Nat.le_of_not_lt c188) c189
  by_cases c190 : g < 209226
  · exact blk a7_210 (Nat.le_of_not_lt c189) c190
  by_cases c191 : g < 209227
  · exact blk a7_211 (Nat.le_of_not_lt c190) c191
  by_cases c192 : g < 209228
  · exact blk a7_212 (Nat.le_of_not_lt c191) c192
  by_cases c193 : g < 209229
  · exact blk a7_213 (Nat.le_of_not_lt c192) c193
  by_cases c194 : g < 209230
  · exact blk a7_214 (Nat.le_of_not_lt c193) c194
  by_cases c195 : g < 209231
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) a7_215 a7_216) a7_217)) (Nat.le_of_not_lt c194) c195
  by_cases c196 : g < 210685
  · exact blk a7_218 (Nat.le_of_not_lt c195) c196
  by_cases c197 : g < 211411
  · exact blk a7_219 (Nat.le_of_not_lt c196) c197
  by_cases c198 : g < 212139
  · exact blk a7_220 (Nat.le_of_not_lt c197) c198
  by_cases c199 : g < 212140
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a7_221 a7_222) a7_223) a7_224)) (Nat.le_of_not_lt c198) c199
  by_cases c200 : g < 214341
  · exact blk a7_225 (Nat.le_of_not_lt c199) c200
  by_cases c201 : g < 214347
  · exact blk a7_226 (Nat.le_of_not_lt c200) c201
  by_cases c202 : g < 214351
  · exact blk a7_227 (Nat.le_of_not_lt c201) c202
  by_cases c203 : g < 214356
  · exact blk a7_228 (Nat.le_of_not_lt c202) c203
  by_cases c204 : g < 214360
  · exact blk a7_229 (Nat.le_of_not_lt c203) c204
  by_cases c205 : g < 214365
  · exact blk a7_230 (Nat.le_of_not_lt c204) c205
  by_cases c206 : g < 214369
  · exact blk a7_231 (Nat.le_of_not_lt c205) c206
  by_cases c207 : g < 214374
  · exact blk a7_232 (Nat.le_of_not_lt c206) c207
  by_cases c208 : g < 214378
  · exact blk a7_233 (Nat.le_of_not_lt c207) c208
  by_cases c209 : g < 214383
  · exact blk a7_234 (Nat.le_of_not_lt c208) c209
  by_cases c210 : g < 214387
  · exact blk a7_235 (Nat.le_of_not_lt c209) c210
  by_cases c211 : g < 214391
  · exact blk a7_236 (Nat.le_of_not_lt c210) c211
  by_cases c212 : g < 214393
  · exact blk a7_237 (Nat.le_of_not_lt c211) c212
  by_cases c213 : g < 214395
  · exact blk a7_238 (Nat.le_of_not_lt c212) c213
  by_cases c214 : g < 214396
  · exact blk a7_239 (Nat.le_of_not_lt c213) c214
  by_cases c215 : g < 214397
  · exact blk (one_a (all_cat (a := 0) (k := 5) (l := 2) a7_240 a7_241)) (Nat.le_of_not_lt c214) c215
  by_cases c216 : g < 215117
  · exact blk a7_242 (Nat.le_of_not_lt c215) c216
  by_cases c217 : g < 215805
  · exact blk a7_243 (Nat.le_of_not_lt c216) c217
  by_cases c218 : g < 215827
  · exact blk a7_244 (Nat.le_of_not_lt c217) c218
  by_cases c219 : g < 215851
  · exact blk a7_245 (Nat.le_of_not_lt c218) c219
  by_cases c220 : g < 216541
  · exact blk a7_246 (Nat.le_of_not_lt c219) c220
  by_cases c221 : g < 216577
  · exact blk a7_247 (Nat.le_of_not_lt c220) c221
  by_cases c222 : g < 217260
  · exact blk a7_248 (Nat.le_of_not_lt c221) c222
  by_cases c223 : g < 217269
  · exact blk a7_249 (Nat.le_of_not_lt c222) c223
  by_cases c224 : g < 217278
  · exact blk a7_250 (Nat.le_of_not_lt c223) c224
  by_cases c225 : g < 217287
  · exact blk a7_251 (Nat.le_of_not_lt c224) c225
  by_cases c226 : g < 217296
  · exact blk a7_252 (Nat.le_of_not_lt c225) c226
  by_cases c227 : g < 217305
  · exact blk a7_253 (Nat.le_of_not_lt c226) c227
  by_cases c228 : g < 217306
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) a7_254 a7_255) a7_256)) (Nat.le_of_not_lt c227) c228
  by_cases c229 : g < 219507
  · exact blk a7_257 (Nat.le_of_not_lt c228) c229
  by_cases c230 : g < 220961
  · exact blk a7_258 (Nat.le_of_not_lt c229) c230
  by_cases c231 : g < 222417
  · exact blk a7_259 (Nat.le_of_not_lt c230) c231
  by_cases c232 : g < 224555
  · exact blk a7_260 (Nat.le_of_not_lt c231) c232
  by_cases c233 : g < 224572
  · exact blk a7_261 (Nat.le_of_not_lt c232) c233
  by_cases c234 : g < 224589
  · exact blk a7_262 (Nat.le_of_not_lt c233) c234
  by_cases c235 : g < 225296
  · exact blk a7_263 (Nat.le_of_not_lt c234) c235
  by_cases c236 : g < 226051
  · exact blk a7_264 (Nat.le_of_not_lt c235) c236
  by_cases c237 : g < 227484
  · exact blk a7_265 (Nat.le_of_not_lt c236) c237
  by_cases c238 : g < 229646
  · exact blk a7_266 (Nat.le_of_not_lt c237) c238
  by_cases c239 : g < 229650
  · exact blk a7_267 (Nat.le_of_not_lt c238) c239
  by_cases c240 : g < 231105
  · exact blk a7_268 (Nat.le_of_not_lt c239) c240
  by_cases c241 : g < 232560
  · exact blk a7_269 (Nat.le_of_not_lt c240) c241
  by_cases c242 : g < 238383
  · exact blk a7_270 (Nat.le_of_not_lt c241) c242
  by_cases c243 : g < 238384
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a7_271 a7_272) a7_273) a7_274)) (Nat.le_of_not_lt c242) c243
  by_cases c244 : g < 239112
  · exact blk a7_275 (Nat.le_of_not_lt c243) c244
  by_cases c245 : g < 239113
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a7_276 a7_277) a7_278) a7_279)) (Nat.le_of_not_lt c244) c245
  by_cases c246 : g < 249113
  · exact blk a7_280 (Nat.le_of_not_lt c245) c246
  exact blk a7_281 (Nat.le_of_not_lt c246) hN

theorem allA8 : ∀ g, g < nidx 8 → okIdx Ft Pt 20000 2 8 g = true := by
  intro g hg
  have hN : g < 343000 := hg
  have h0 : 0 ≤ g := Nat.zero_le g
  by_cases c0 : g < 131
  · exact blk a8_0 h0 c0
  by_cases c1 : g < 148
  · exact blk a8_1 (Nat.le_of_not_lt c0) c1
  by_cases c2 : g < 166
  · exact blk a8_2 (Nat.le_of_not_lt c1) c2
  by_cases c3 : g < 184
  · exact blk a8_3 (Nat.le_of_not_lt c2) c3
  by_cases c4 : g < 218
  · exact blk a8_4 (Nat.le_of_not_lt c3) c4
  by_cases c5 : g < 233
  · exact blk a8_5 (Nat.le_of_not_lt c4) c5
  by_cases c6 : g < 246
  · exact blk a8_6 (Nat.le_of_not_lt c5) c6
  by_cases c7 : g < 258
  · exact blk a8_7 (Nat.le_of_not_lt c6) c7
  by_cases c8 : g < 272
  · exact blk a8_8 (Nat.le_of_not_lt c7) c8
  by_cases c9 : g < 285
  · exact blk a8_9 (Nat.le_of_not_lt c8) c9
  by_cases c10 : g < 318
  · exact blk a8_10 (Nat.le_of_not_lt c9) c10
  by_cases c11 : g < 333
  · exact blk a8_11 (Nat.le_of_not_lt c10) c11
  by_cases c12 : g < 346
  · exact blk a8_12 (Nat.le_of_not_lt c11) c12
  by_cases c13 : g < 358
  · exact blk a8_13 (Nat.le_of_not_lt c12) c13
  by_cases c14 : g < 372
  · exact blk a8_14 (Nat.le_of_not_lt c13) c14
  by_cases c15 : g < 385
  · exact blk a8_15 (Nat.le_of_not_lt c14) c15
  by_cases c16 : g < 418
  · exact blk a8_16 (Nat.le_of_not_lt c15) c16
  by_cases c17 : g < 433
  · exact blk a8_17 (Nat.le_of_not_lt c16) c17
  by_cases c18 : g < 446
  · exact blk a8_18 (Nat.le_of_not_lt c17) c18
  by_cases c19 : g < 458
  · exact blk a8_19 (Nat.le_of_not_lt c18) c19
  by_cases c20 : g < 472
  · exact blk a8_20 (Nat.le_of_not_lt c19) c20
  by_cases c21 : g < 485
  · exact blk a8_21 (Nat.le_of_not_lt c20) c21
  by_cases c22 : g < 518
  · exact blk a8_22 (Nat.le_of_not_lt c21) c22
  by_cases c23 : g < 533
  · exact blk a8_23 (Nat.le_of_not_lt c22) c23
  by_cases c24 : g < 546
  · exact blk a8_24 (Nat.le_of_not_lt c23) c24
  by_cases c25 : g < 558
  · exact blk a8_25 (Nat.le_of_not_lt c24) c25
  by_cases c26 : g < 572
  · exact blk a8_26 (Nat.le_of_not_lt c25) c26
  by_cases c27 : g < 585
  · exact blk a8_27 (Nat.le_of_not_lt c26) c27
  by_cases c28 : g < 618
  · exact blk a8_28 (Nat.le_of_not_lt c27) c28
  by_cases c29 : g < 633
  · exact blk a8_29 (Nat.le_of_not_lt c28) c29
  by_cases c30 : g < 646
  · exact blk a8_30 (Nat.le_of_not_lt c29) c30
  by_cases c31 : g < 658
  · exact blk a8_31 (Nat.le_of_not_lt c30) c31
  by_cases c32 : g < 672
  · exact blk a8_32 (Nat.le_of_not_lt c31) c32
  by_cases c33 : g < 685
  · exact blk a8_33 (Nat.le_of_not_lt c32) c33
  by_cases c34 : g < 718
  · exact blk a8_34 (Nat.le_of_not_lt c33) c34
  by_cases c35 : g < 733
  · exact blk a8_35 (Nat.le_of_not_lt c34) c35
  by_cases c36 : g < 746
  · exact blk a8_36 (Nat.le_of_not_lt c35) c36
  by_cases c37 : g < 758
  · exact blk a8_37 (Nat.le_of_not_lt c36) c37
  by_cases c38 : g < 772
  · exact blk a8_38 (Nat.le_of_not_lt c37) c38
  by_cases c39 : g < 785
  · exact blk a8_39 (Nat.le_of_not_lt c38) c39
  by_cases c40 : g < 814
  · exact blk a8_40 (Nat.le_of_not_lt c39) c40
  by_cases c41 : g < 822
  · exact blk a8_41 (Nat.le_of_not_lt c40) c41
  by_cases c42 : g < 828
  · exact blk a8_42 (Nat.le_of_not_lt c41) c42
  by_cases c43 : g < 835
  · exact blk a8_43 (Nat.le_of_not_lt c42) c43
  by_cases c44 : g < 842
  · exact blk a8_44 (Nat.le_of_not_lt c43) c44
  by_cases c45 : g < 848
  · exact blk a8_45 (Nat.le_of_not_lt c44) c45
  by_cases c46 : g < 855
  · exact blk a8_46 (Nat.le_of_not_lt c45) c46
  by_cases c47 : g < 862
  · exact blk a8_47 (Nat.le_of_not_lt c46) c47
  by_cases c48 : g < 868
  · exact blk a8_48 (Nat.le_of_not_lt c47) c48
  by_cases c49 : g < 875
  · exact blk a8_49 (Nat.le_of_not_lt c48) c49
  by_cases c50 : g < 881
  · exact blk a8_50 (Nat.le_of_not_lt c49) c50
  by_cases c51 : g < 884
  · exact blk a8_51 (Nat.le_of_not_lt c50) c51
  by_cases c52 : g < 887
  · exact blk a8_52 (Nat.le_of_not_lt c51) c52
  by_cases c53 : g < 888
  · exact blk a8_53 (Nat.le_of_not_lt c52) c53
  by_cases c54 : g < 889
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) a8_54 a8_55)) (Nat.le_of_not_lt c53) c54
  by_cases c55 : g < 1339
  · exact blk a8_56 (Nat.le_of_not_lt c54) c55
  by_cases c56 : g < 1539
  · exact blk a8_57 (Nat.le_of_not_lt c55) c56
  by_cases c57 : g < 1739
  · exact blk a8_58 (Nat.le_of_not_lt c56) c57
  by_cases c58 : g < 1869
  · exact blk a8_59 (Nat.le_of_not_lt c57) c58
  by_cases c59 : g < 2148
  · exact blk a8_60 (Nat.le_of_not_lt c58) c59
  by_cases c60 : g < 2254
  · exact blk a8_61 (Nat.le_of_not_lt c59) c60
  by_cases c61 : g < 2347
  · exact blk a8_62 (Nat.le_of_not_lt c60) c61
  by_cases c62 : g < 2443
  · exact blk a8_63 (Nat.le_of_not_lt c61) c62
  by_cases c63 : g < 2536
  · exact blk a8_64 (Nat.le_of_not_lt c62) c63
  by_cases c64 : g < 2632
  · exact blk a8_65 (Nat.le_of_not_lt c63) c64
  by_cases c65 : g < 2725
  · exact blk a8_66 (Nat.le_of_not_lt c64) c65
  by_cases c66 : g < 2815
  · exact blk a8_67 (Nat.le_of_not_lt c65) c66
  by_cases c67 : g < 2853
  · exact blk a8_68 (Nat.le_of_not_lt c66) c67
  by_cases c68 : g < 2884
  · exact blk a8_69 (Nat.le_of_not_lt c67) c68
  by_cases c69 : g < 3221
  · exact blk a8_70 (Nat.le_of_not_lt c68) c69
  by_cases c70 : g < 3361
  · exact blk a8_71 (Nat.le_of_not_lt c69) c70
  by_cases c71 : g < 3521
  · exact blk a8_72 (Nat.le_of_not_lt c70) c71
  by_cases c72 : g < 3661
  · exact blk a8_73 (Nat.le_of_not_lt c71) c72
  by_cases c73 : g < 3811
  · exact blk a8_74 (Nat.le_of_not_lt c72) c73
  by_cases c74 : g < 3871
  · exact blk a8_75 (Nat.le_of_not_lt c73) c74
  by_cases c75 : g < 4130
  · exact blk a8_76 (Nat.le_of_not_lt c74) c75
  by_cases c76 : g < 4180
  · exact blk a8_77 (Nat.le_of_not_lt c75) c76
  by_cases c77 : g < 4240
  · exact blk a8_78 (Nat.le_of_not_lt c76) c77
  by_cases c78 : g < 4280
  · exact blk a8_79 (Nat.le_of_not_lt c77) c78
  by_cases c79 : g < 4330
  · exact blk a8_80 (Nat.le_of_not_lt c78) c79
  by_cases c80 : g < 4370
  · exact blk a8_81 (Nat.le_of_not_lt c79) c80
  by_cases c81 : g < 4420
  · exact blk a8_82 (Nat.le_of_not_lt c80) c81
  by_cases c82 : g < 4460
  · exact blk a8_83 (Nat.le_of_not_lt c81) c82
  by_cases c83 : g < 4510
  · exact blk a8_84 (Nat.le_of_not_lt c82) c83
  by_cases c84 : g < 4550
  · exact blk a8_85 (Nat.le_of_not_lt c83) c84
  by_cases c85 : g < 4580
  · exact blk a8_86 (Nat.le_of_not_lt c84) c85
  by_cases c86 : g < 4630
  · exact blk a8_87 (Nat.le_of_not_lt c85) c86
  by_cases c87 : g < 4670
  · exact blk a8_88 (Nat.le_of_not_lt c86) c87
  by_cases c88 : g < 4720
  · exact blk a8_89 (Nat.le_of_not_lt c87) c88
  by_cases c89 : g < 4760
  · exact blk a8_90 (Nat.le_of_not_lt c88) c89
  by_cases c90 : g < 4810
  · exact blk a8_91 (Nat.le_of_not_lt c89) c90
  by_cases c91 : g < 4830
  · exact blk a8_92 (Nat.le_of_not_lt c90) c91
  by_cases c92 : g < 4850
  · exact blk a8_93 (Nat.le_of_not_lt c91) c92
  by_cases c93 : g < 4870
  · exact blk a8_94 (Nat.le_of_not_lt c92) c93
  by_cases c94 : g < 4880
  · exact blk a8_95 (Nat.le_of_not_lt c93) c94
  by_cases c95 : g < 4881
  · exact blk (one_a (all_cat (a := 0) (k := 5) (l := 2) a8_96 a8_97)) (Nat.le_of_not_lt c94) c95
  by_cases c96 : g < 7397
  · exact blk a8_98 (Nat.le_of_not_lt c95) c96
  by_cases c97 : g < 7598
  · exact blk a8_99 (Nat.le_of_not_lt c96) c97
  by_cases c98 : g < 7798
  · exact blk a8_100 (Nat.le_of_not_lt c97) c98
  by_cases c99 : g < 7897
  · exact blk a8_101 (Nat.le_of_not_lt c98) c99
  by_cases c100 : g < 8899
  · exact blk a8_102 (Nat.le_of_not_lt c99) c100
  by_cases c101 : g < 9894
  · exact blk a8_103 (Nat.le_of_not_lt c100) c101
  by_cases c102 : g < 11390
  · exact blk a8_104 (Nat.le_of_not_lt c101) c102
  by_cases c103 : g < 11890
  · exact blk a8_105 (Nat.le_of_not_lt c102) c103
  by_cases c104 : g < 14154
  · exact blk a8_106 (Nat.le_of_not_lt c103) c104
  by_cases c105 : g < 14247
  · exact blk a8_107 (Nat.le_of_not_lt c104) c105
  by_cases c106 : g < 14328
  · exact blk a8_108 (Nat.le_of_not_lt c105) c106
  by_cases c107 : g < 14378
  · exact blk a8_109 (Nat.le_of_not_lt c106) c107
  by_cases c108 : g < 14458
  · exact blk a8_110 (Nat.le_of_not_lt c107) c108
  by_cases c109 : g < 14538
  · exact blk a8_111 (Nat.le_of_not_lt c108) c109
  by_cases c110 : g < 14588
  · exact blk a8_112 (Nat.le_of_not_lt c109) c110
  by_cases c111 : g < 14668
  · exact blk a8_113 (Nat.le_of_not_lt c110) c111
  by_cases c112 : g < 14748
  · exact blk a8_114 (Nat.le_of_not_lt c111) c112
  by_cases c113 : g < 14825
  · exact blk a8_115 (Nat.le_of_not_lt c112) c113
  by_cases c114 : g < 14848
  · exact blk a8_116 (Nat.le_of_not_lt c113) c114
  by_cases c115 : g < 14874
  · exact blk a8_117 (Nat.le_of_not_lt c114) c115
  by_cases c116 : g < 15359
  · exact blk a8_118 (Nat.le_of_not_lt c115) c116
  by_cases c117 : g < 15889
  · exact blk a8_119 (Nat.le_of_not_lt c116) c117
  by_cases c118 : g < 16385
  · exact blk a8_120 (Nat.le_of_not_lt c117) c118
  by_cases c119 : g < 16665
  · exact blk a8_121 (Nat.le_of_not_lt c118) c119
  by_cases c120 : g < 16867
  · exact blk a8_122 (Nat.le_of_not_lt c119) c120
  by_cases c121 : g < 17631
  · exact blk a8_123 (Nat.le_of_not_lt c120) c121
  by_cases c122 : g < 18230
  · exact blk a8_124 (Nat.le_of_not_lt c121) c122
  by_cases c123 : g < 18430
  · exact blk a8_125 (Nat.le_of_not_lt c122) c123
  by_cases c124 : g < 18630
  · exact blk a8_126 (Nat.le_of_not_lt c123) c124
  by_cases c125 : g < 18820
  · exact blk a8_127 (Nat.le_of_not_lt c124) c125
  by_cases c126 : g < 21112
  · exact blk a8_128 (Nat.le_of_not_lt c125) c126
  by_cases c127 : g < 21217
  · exact blk a8_129 (Nat.le_of_not_lt c126) c127
  by_cases c128 : g < 21411
  · exact blk a8_130 (Nat.le_of_not_lt c127) c128
  by_cases c129 : g < 21514
  · exact blk a8_131 (Nat.le_of_not_lt c128) c129
  by_cases c130 : g < 21617
  · exact blk a8_132 (Nat.le_of_not_lt c129) c130
  by_cases c131 : g < 21811
  · exact blk a8_133 (Nat.le_of_not_lt c130) c131
  by_cases c132 : g < 21817
  · exact blk a8_134 (Nat.le_of_not_lt c131) c132
  by_cases c133 : g < 22819
  · exact blk a8_135 (Nat.le_of_not_lt c132) c133
  by_cases c134 : g < 23715
  · exact blk a8_136 (Nat.le_of_not_lt c133) c134
  by_cases c135 : g < 24811
  · exact blk a8_137 (Nat.le_of_not_lt c134) c135
  by_cases c136 : g < 25410
  · exact blk a8_138 (Nat.le_of_not_lt c135) c136
  by_cases c137 : g < 25810
  · exact blk a8_139 (Nat.le_of_not_lt c136) c137
  by_cases c138 : g < 33200
  · exact blk a8_140 (Nat.le_of_not_lt c137) c138
  by_cases c139 : g < 33300
  · exact blk a8_141 (Nat.le_of_not_lt c138) c139
  by_cases c140 : g < 33400
  · exact blk a8_142 (Nat.le_of_not_lt c139) c140
  by_cases c141 : g < 33500
  · exact blk a8_143 (Nat.le_of_not_lt c140) c141
  by_cases c142 : g < 33600
  · exact blk a8_144 (Nat.le_of_not_lt c141) c142
  by_cases c143 : g < 33700
  · exact blk a8_145 (Nat.le_of_not_lt c142) c143
  by_cases c144 : g < 33800
  · exact blk a8_146 (Nat.le_of_not_lt c143) c144
  by_cases c145 : g < 33801
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) a8_147 a8_148) a8_149)) (Nat.le_of_not_lt c144) c145
  by_cases c146 : g < 34200
  · exact blk a8_150 (Nat.le_of_not_lt c145) c146
  by_cases c147 : g < 34300
  · exact blk a8_151 (Nat.le_of_not_lt c146) c147
  by_cases c148 : g < 34400
  · exact blk a8_152 (Nat.le_of_not_lt c147) c148
  by_cases c149 : g < 34500
  · exact blk a8_153 (Nat.le_of_not_lt c148) c149
  by_cases c150 : g < 34600
  · exact blk a8_154 (Nat.le_of_not_lt c149) c150
  by_cases c151 : g < 34700
  · exact blk a8_155 (Nat.le_of_not_lt c150) c151
  by_cases c152 : g < 34800
  · exact blk a8_156 (Nat.le_of_not_lt c151) c152
  by_cases c153 : g < 34801
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) a8_157 a8_158) a8_159)) (Nat.le_of_not_lt c152) c153
  by_cases c154 : g < 44801
  · exact blk a8_160 (Nat.le_of_not_lt c153) c154
  by_cases c155 : g < 49933
  · exact blk a8_161 (Nat.le_of_not_lt c154) c155
  by_cases c156 : g < 49952
  · exact blk a8_162 (Nat.le_of_not_lt c155) c156
  by_cases c157 : g < 49968
  · exact blk a8_163 (Nat.le_of_not_lt c156) c157
  by_cases c158 : g < 49984
  · exact blk a8_164 (Nat.le_of_not_lt c157) c158
  by_cases c159 : g < 50969
  · exact blk a8_165 (Nat.le_of_not_lt c158) c159
  by_cases c160 : g < 51986
  · exact blk a8_166 (Nat.le_of_not_lt c159) c160
  by_cases c161 : g < 53930
  · exact blk a8_167 (Nat.le_of_not_lt c160) c161
  by_cases c162 : g < 53980
  · exact blk a8_168 (Nat.le_of_not_lt c161) c162
  by_cases c163 : g < 56998
  · exact blk a8_169 (Nat.le_of_not_lt c162) c163
  by_cases c164 : g < 63935
  · exact blk a8_170 (Nat.le_of_not_lt c163) c164
  by_cases c165 : g < 63986
  · exact blk a8_171 (Nat.le_of_not_lt c164) c165
  by_cases c166 : g < 67950
  · exact blk a8_172 (Nat.le_of_not_lt c165) c166
  by_cases c167 : g < 73911
  · exact blk a8_173 (Nat.le_of_not_lt c166) c167
  by_cases c168 : g < 83900
  · exact blk a8_174 (Nat.le_of_not_lt c167) c168
  by_cases c169 : g < 93900
  · exact blk a8_175 (Nat.le_of_not_lt c168) c169
  by_cases c170 : g < 98272
  · exact blk a8_176 (Nat.le_of_not_lt c169) c170
  by_cases c171 : g < 98348
  · exact blk a8_177 (Nat.le_of_not_lt c170) c171
  by_cases c172 : g < 98426
  · exact blk a8_178 (Nat.le_of_not_lt c171) c172
  by_cases c173 : g < 98483
  · exact blk a8_179 (Nat.le_of_not_lt c172) c173
  by_cases c174 : g < 98561
  · exact blk a8_180 (Nat.le_of_not_lt c173) c174
  by_cases c175 : g < 98638
  · exact blk a8_181 (Nat.le_of_not_lt c174) c175
  by_cases c176 : g < 98714
  · exact blk a8_182 (Nat.le_of_not_lt c175) c176
  by_cases c177 : g < 98773
  · exact blk a8_183 (Nat.le_of_not_lt c176) c177
  by_cases c178 : g < 98851
  · exact blk a8_184 (Nat.le_of_not_lt c177) c178
  by_cases c179 : g < 99429
  · exact blk a8_185 (Nat.le_of_not_lt c178) c179
  by_cases c180 : g < 100354
  · exact blk a8_186 (Nat.le_of_not_lt c179) c180
  by_cases c181 : g < 100738
  · exact blk a8_187 (Nat.le_of_not_lt c180) c181
  by_cases c182 : g < 101561
  · exact blk a8_188 (Nat.le_of_not_lt c181) c182
  by_cases c183 : g < 102280
  · exact blk a8_189 (Nat.le_of_not_lt c182) c183
  by_cases c184 : g < 102480
  · exact blk a8_190 (Nat.le_of_not_lt c183) c184
  by_cases c185 : g < 102680
  · exact blk a8_191 (Nat.le_of_not_lt c184) c185
  by_cases c186 : g < 102880
  · exact blk a8_192 (Nat.le_of_not_lt c185) c186
  by_cases c187 : g < 105893
  · exact blk a8_193 (Nat.le_of_not_lt c186) c187
  by_cases c188 : g < 109890
  · exact blk a8_194 (Nat.le_of_not_lt c187) c188
  by_cases c189 : g < 112425
  · exact blk a8_195 (Nat.le_of_not_lt c188) c189
  by_cases c190 : g < 112638
  · exact blk a8_196 (Nat.le_of_not_lt c189) c190
  by_cases c191 : g < 112852
  · exact blk a8_197 (Nat.le_of_not_lt c190) c191
  by_cases c192 : g < 114526
  · exact blk a8_198 (Nat.le_of_not_lt c191) c192
  by_cases c193 : g < 116280
  · exact blk a8_199 (Nat.le_of_not_lt c192) c193
  by_cases c194 : g < 119212
  · exact blk a8_200 (Nat.le_of_not_lt c193) c194
  by_cases c195 : g < 119718
  · exact blk a8_201 (Nat.le_of_not_lt c194) c195
  by_cases c196 : g < 123610
  · exact blk a8_202 (Nat.le_of_not_lt c195) c196
  by_cases c197 : g < 131700
  · exact blk a8_203 (Nat.le_of_not_lt c196) c197
  by_cases c198 : g < 132600
  · exact blk a8_204 (Nat.le_of_not_lt c197) c198
  by_cases c199 : g < 142600
  · exact blk a8_205 (Nat.le_of_not_lt c198) c199
  by_cases c200 : g < 147126
  · exact blk a8_206 (Nat.le_of_not_lt c199) c200
  by_cases c201 : g < 147138
  · exact blk a8_207 (Nat.le_of_not_lt c200) c201
  by_cases c202 : g < 147152
  · exact blk a8_208 (Nat.le_of_not_lt c201) c202
  by_cases c203 : g < 147165
  · exact blk a8_209 (Nat.le_of_not_lt c202) c203
  by_cases c204 : g < 147178
  · exact blk a8_210 (Nat.le_of_not_lt c203) c204
  by_cases c205 : g < 147188
  · exact blk a8_211 (Nat.le_of_not_lt c204) c205
  by_cases c206 : g < 149126
  · exact blk a8_212 (Nat.le_of_not_lt c205) c206
  by_cases c207 : g < 150121
  · exact blk a8_213 (Nat.le_of_not_lt c206) c207
  by_cases c208 : g < 151120
  · exact blk a8_214 (Nat.le_of_not_lt c207) c208
  by_cases c209 : g < 151160
  · exact blk a8_215 (Nat.le_of_not_lt c208) c209
  by_cases c210 : g < 154193
  · exact blk a8_216 (Nat.le_of_not_lt c209) c210
  by_cases c211 : g < 161133
  · exact blk a8_217 (Nat.le_of_not_lt c210) c211
  by_cases c212 : g < 161184
  · exact blk a8_218 (Nat.le_of_not_lt c211) c212
  by_cases c213 : g < 165140
  · exact blk a8_219 (Nat.le_of_not_lt c212) c213
  by_cases c214 : g < 168118
  · exact blk a8_220 (Nat.le_of_not_lt c213) c214
  by_cases c215 : g < 178118
  · exact blk a8_221 (Nat.le_of_not_lt c214) c215
  by_cases c216 : g < 181100
  · exact blk a8_222 (Nat.le_of_not_lt c215) c216
  by_cases c217 : g < 191100
  · exact blk a8_223 (Nat.le_of_not_lt c216) c217
  by_cases c218 : g < 201100
  · exact blk a8_224 (Nat.le_of_not_lt c217) c218
  by_cases c219 : g < 211100
  · exact blk a8_225 (Nat.le_of_not_lt c218) c219
  by_cases c220 : g < 221100
  · exact blk a8_226 (Nat.le_of_not_lt c219) c220
  by_cases c221 : g < 231100
  · exact blk a8_227 (Nat.le_of_not_lt c220) c221
  by_cases c222 : g < 236000
  · exact blk a8_228 (Nat.le_of_not_lt c221) c222
  by_cases c223 : g < 236001
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a8_229 a8_230) a8_231) a8_232)) (Nat.le_of_not_lt c222) c223
  by_cases c224 : g < 238002
  · exact blk a8_233 (Nat.le_of_not_lt c223) c224
  by_cases c225 : g < 238003
  · exact blk a8_234 (Nat.le_of_not_lt c224) c225
  by_cases c226 : g < 238004
  · exact blk a8_235 (Nat.le_of_not_lt c225) c226
  by_cases c227 : g < 238005
  · exact blk a8_236 (Nat.le_of_not_lt c226) c227
  by_cases c228 : g < 238006
  · exact blk a8_237 (Nat.le_of_not_lt c227) c228
  by_cases c229 : g < 238007
  · exact blk a8_238 (Nat.le_of_not_lt c228) c229
  by_cases c230 : g < 238008
  · exact blk a8_239 (Nat.le_of_not_lt c229) c230
  by_cases c231 : g < 238009
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) a8_240 a8_241) a8_242)) (Nat.le_of_not_lt c230) c231
  by_cases c232 : g < 240004
  · exact blk a8_243 (Nat.le_of_not_lt c231) c232
  by_cases c233 : g < 241001
  · exact blk a8_244 (Nat.le_of_not_lt c232) c233
  by_cases c234 : g < 242000
  · exact blk a8_245 (Nat.le_of_not_lt c233) c234
  by_cases c235 : g < 242001
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a8_246 a8_247) a8_248) a8_249)) (Nat.le_of_not_lt c234) c235
  by_cases c236 : g < 252001
  · exact blk a8_250 (Nat.le_of_not_lt c235) c236
  by_cases c237 : g < 262001
  · exact blk a8_251 (Nat.le_of_not_lt c236) c237
  by_cases c238 : g < 272001
  · exact blk a8_252 (Nat.le_of_not_lt c237) c238
  by_cases c239 : g < 282001
  · exact blk a8_253 (Nat.le_of_not_lt c238) c239
  by_cases c240 : g < 285000
  · exact blk a8_254 (Nat.le_of_not_lt c239) c240
  by_cases c241 : g < 285001
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a8_255 a8_256) a8_257) a8_258)) (Nat.le_of_not_lt c240) c241
  by_cases c242 : g < 286000
  · exact blk a8_259 (Nat.le_of_not_lt c241) c242
  by_cases c243 : g < 286001
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a8_260 a8_261) a8_262) a8_263)) (Nat.le_of_not_lt c242) c243
  by_cases c244 : g < 287002
  · exact blk a8_264 (Nat.le_of_not_lt c243) c244
  by_cases c245 : g < 287003
  · exact blk a8_265 (Nat.le_of_not_lt c244) c245
  by_cases c246 : g < 287004
  · exact blk a8_266 (Nat.le_of_not_lt c245) c246
  by_cases c247 : g < 287005
  · exact blk a8_267 (Nat.le_of_not_lt c246) c247
  by_cases c248 : g < 287006
  · exact blk a8_268 (Nat.le_of_not_lt c247) c248
  by_cases c249 : g < 287007
  · exact blk a8_269 (Nat.le_of_not_lt c248) c249
  by_cases c250 : g < 287008
  · exact blk a8_270 (Nat.le_of_not_lt c249) c250
  by_cases c251 : g < 287009
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) a8_271 a8_272) a8_273)) (Nat.le_of_not_lt c250) c251
  by_cases c252 : g < 289004
  · exact blk a8_274 (Nat.le_of_not_lt c251) c252
  by_cases c253 : g < 290001
  · exact blk a8_275 (Nat.le_of_not_lt c252) c253
  by_cases c254 : g < 291000
  · exact blk a8_276 (Nat.le_of_not_lt c253) c254
  by_cases c255 : g < 291001
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a8_277 a8_278) a8_279) a8_280)) (Nat.le_of_not_lt c254) c255
  by_cases c256 : g < 294016
  · exact blk a8_281 (Nat.le_of_not_lt c255) c256
  by_cases c257 : g < 294022
  · exact blk a8_282 (Nat.le_of_not_lt c256) c257
  by_cases c258 : g < 294026
  · exact blk a8_283 (Nat.le_of_not_lt c257) c258
  by_cases c259 : g < 294031
  · exact blk a8_284 (Nat.le_of_not_lt c258) c259
  by_cases c260 : g < 294035
  · exact blk a8_285 (Nat.le_of_not_lt c259) c260
  by_cases c261 : g < 294038
  · exact blk a8_286 (Nat.le_of_not_lt c260) c261
  by_cases c262 : g < 294043
  · exact blk a8_287 (Nat.le_of_not_lt c261) c262
  by_cases c263 : g < 294047
  · exact blk a8_288 (Nat.le_of_not_lt c262) c263
  by_cases c264 : g < 294052
  · exact blk a8_289 (Nat.le_of_not_lt c263) c264
  by_cases c265 : g < 294056
  · exact blk a8_290 (Nat.le_of_not_lt c264) c265
  by_cases c266 : g < 294061
  · exact blk a8_291 (Nat.le_of_not_lt c265) c266
  by_cases c267 : g < 294065
  · exact blk a8_292 (Nat.le_of_not_lt c266) c267
  by_cases c268 : g < 294068
  · exact blk a8_293 (Nat.le_of_not_lt c267) c268
  by_cases c269 : g < 294073
  · exact blk a8_294 (Nat.le_of_not_lt c268) c269
  by_cases c270 : g < 294077
  · exact blk a8_295 (Nat.le_of_not_lt c269) c270
  by_cases c271 : g < 294081
  · exact blk a8_296 (Nat.le_of_not_lt c270) c271
  by_cases c272 : g < 294083
  · exact blk a8_297 (Nat.le_of_not_lt c271) c272
  by_cases c273 : g < 294085
  · exact blk a8_298 (Nat.le_of_not_lt c272) c273
  by_cases c274 : g < 294087
  · exact blk a8_299 (Nat.le_of_not_lt c273) c274
  by_cases c275 : g < 294088
  · exact blk a8_300 (Nat.le_of_not_lt c274) c275
  by_cases c276 : g < 294089
  · exact blk (one_a (all_cat (a := 0) (k := 5) (l := 2) a8_301 a8_302)) (Nat.le_of_not_lt c275) c276
  by_cases c277 : g < 295069
  · exact blk a8_303 (Nat.le_of_not_lt c276) c277
  by_cases c278 : g < 296016
  · exact blk a8_304 (Nat.le_of_not_lt c277) c278
  by_cases c279 : g < 296042
  · exact blk a8_305 (Nat.le_of_not_lt c278) c279
  by_cases c280 : g < 296064
  · exact blk a8_306 (Nat.le_of_not_lt c279) c280
  by_cases c281 : g < 296084
  · exact blk a8_307 (Nat.le_of_not_lt c280) c281
  by_cases c282 : g < 297031
  · exact blk a8_308 (Nat.le_of_not_lt c281) c282
  by_cases c283 : g < 297071
  · exact blk a8_309 (Nat.le_of_not_lt c282) c283
  by_cases c284 : g < 298010
  · exact blk a8_310 (Nat.le_of_not_lt c283) c284
  by_cases c285 : g < 298020
  · exact blk a8_311 (Nat.le_of_not_lt c284) c285
  by_cases c286 : g < 298030
  · exact blk a8_312 (Nat.le_of_not_lt c285) c286
  by_cases c287 : g < 298040
  · exact blk a8_313 (Nat.le_of_not_lt c286) c287
  by_cases c288 : g < 298050
  · exact blk a8_314 (Nat.le_of_not_lt c287) c288
  by_cases c289 : g < 298060
  · exact blk a8_315 (Nat.le_of_not_lt c288) c289
  by_cases c290 : g < 298070
  · exact blk a8_316 (Nat.le_of_not_lt c289) c290
  by_cases c291 : g < 298080
  · exact blk a8_317 (Nat.le_of_not_lt c290) c291
  by_cases c292 : g < 298081
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) a8_318 a8_319) a8_320)) (Nat.le_of_not_lt c291) c292
  by_cases c293 : g < 301096
  · exact blk a8_321 (Nat.le_of_not_lt c292) c293
  by_cases c294 : g < 302099
  · exact blk a8_322 (Nat.le_of_not_lt c293) c294
  by_cases c295 : g < 305090
  · exact blk a8_323 (Nat.le_of_not_lt c294) c295
  by_cases c296 : g < 308025
  · exact blk a8_324 (Nat.le_of_not_lt c295) c296
  by_cases c297 : g < 308042
  · exact blk a8_325 (Nat.le_of_not_lt c296) c297
  by_cases c298 : g < 308058
  · exact blk a8_326 (Nat.le_of_not_lt c297) c298
  by_cases c299 : g < 308075
  · exact blk a8_327 (Nat.le_of_not_lt c298) c299
  by_cases c300 : g < 309039
  · exact blk a8_328 (Nat.le_of_not_lt c299) c300
  by_cases c301 : g < 310057
  · exact blk a8_329 (Nat.le_of_not_lt c300) c301
  by_cases c302 : g < 312020
  · exact blk a8_330 (Nat.le_of_not_lt c301) c302
  by_cases c303 : g < 312060
  · exact blk a8_331 (Nat.le_of_not_lt c302) c303
  by_cases c304 : g < 315012
  · exact blk a8_332 (Nat.le_of_not_lt c303) c304
  by_cases c305 : g < 315016
  · exact blk a8_333 (Nat.le_of_not_lt c304) c305
  by_cases c306 : g < 316019
  · exact blk a8_334 (Nat.le_of_not_lt c305) c306
  by_cases c307 : g < 319010
  · exact blk a8_335 (Nat.le_of_not_lt c306) c307
  by_cases c308 : g < 327000
  · exact blk a8_336 (Nat.le_of_not_lt c307) c308
  by_cases c309 : g < 327001
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a8_337 a8_338) a8_339) a8_340)) (Nat.le_of_not_lt c308) c309
  by_cases c310 : g < 328000
  · exact blk a8_341 (Nat.le_of_not_lt c309) c310
  by_cases c311 : g < 328001
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a8_342 a8_343) a8_344) a8_345)) (Nat.le_of_not_lt c310) c311
  by_cases c312 : g < 338001
  · exact blk a8_346 (Nat.le_of_not_lt c311) c312
  exact blk a8_347 (Nat.le_of_not_lt c312) hN

theorem allA9 : ∀ g, g < nidx 9 → okIdx Ft Pt 20000 2 9 g = true := by
  intro g hg
  have hN : g < 456533 := hg
  have h0 : 0 ≤ g := Nat.zero_le g
  by_cases c0 : g < 152
  · exact blk a9_0 h0 c0
  by_cases c1 : g < 170
  · exact blk a9_1 (Nat.le_of_not_lt c0) c1
  by_cases c2 : g < 188
  · exact blk a9_2 (Nat.le_of_not_lt c1) c2
  by_cases c3 : g < 205
  · exact blk a9_3 (Nat.le_of_not_lt c2) c3
  by_cases c4 : g < 223
  · exact blk a9_4 (Nat.le_of_not_lt c3) c4
  by_cases c5 : g < 260
  · exact blk a9_5 (Nat.le_of_not_lt c4) c5
  by_cases c6 : g < 273
  · exact blk a9_6 (Nat.le_of_not_lt c5) c6
  by_cases c7 : g < 287
  · exact blk a9_7 (Nat.le_of_not_lt c6) c7
  by_cases c8 : g < 300
  · exact blk a9_8 (Nat.le_of_not_lt c7) c8
  by_cases c9 : g < 313
  · exact blk a9_9 (Nat.le_of_not_lt c8) c9
  by_cases c10 : g < 326
  · exact blk a9_10 (Nat.le_of_not_lt c9) c10
  by_cases c11 : g < 339
  · exact blk a9_11 (Nat.le_of_not_lt c10) c11
  by_cases c12 : g < 350
  · exact blk a9_12 (Nat.le_of_not_lt c11) c12
  by_cases c13 : g < 387
  · exact blk a9_13 (Nat.le_of_not_lt c12) c13
  by_cases c14 : g < 400
  · exact blk a9_14 (Nat.le_of_not_lt c13) c14
  by_cases c15 : g < 413
  · exact blk a9_15 (Nat.le_of_not_lt c14) c15
  by_cases c16 : g < 426
  · exact blk a9_16 (Nat.le_of_not_lt c15) c16
  by_cases c17 : g < 438
  · exact blk a9_17 (Nat.le_of_not_lt c16) c17
  by_cases c18 : g < 452
  · exact blk a9_18 (Nat.le_of_not_lt c17) c18
  by_cases c19 : g < 465
  · exact blk a9_19 (Nat.le_of_not_lt c18) c19
  by_cases c20 : g < 499
  · exact blk a9_20 (Nat.le_of_not_lt c19) c20
  by_cases c21 : g < 514
  · exact blk a9_21 (Nat.le_of_not_lt c20) c21
  by_cases c22 : g < 526
  · exact blk a9_22 (Nat.le_of_not_lt c21) c22
  by_cases c23 : g < 540
  · exact blk a9_23 (Nat.le_of_not_lt c22) c23
  by_cases c24 : g < 553
  · exact blk a9_24 (Nat.le_of_not_lt c23) c24
  by_cases c25 : g < 566
  · exact blk a9_25 (Nat.le_of_not_lt c24) c25
  by_cases c26 : g < 579
  · exact blk a9_26 (Nat.le_of_not_lt c25) c26
  by_cases c27 : g < 592
  · exact blk a9_27 (Nat.le_of_not_lt c26) c27
  by_cases c28 : g < 629
  · exact blk a9_28 (Nat.le_of_not_lt c27) c28
  by_cases c29 : g < 642
  · exact blk a9_29 (Nat.le_of_not_lt c28) c29
  by_cases c30 : g < 655
  · exact blk a9_30 (Nat.le_of_not_lt c29) c30
  by_cases c31 : g < 668
  · exact blk a9_31 (Nat.le_of_not_lt c30) c31
  by_cases c32 : g < 680
  · exact blk a9_32 (Nat.le_of_not_lt c31) c32
  by_cases c33 : g < 694
  · exact blk a9_33 (Nat.le_of_not_lt c32) c33
  by_cases c34 : g < 707
  · exact blk a9_34 (Nat.le_of_not_lt c33) c34
  by_cases c35 : g < 741
  · exact blk a9_35 (Nat.le_of_not_lt c34) c35
  by_cases c36 : g < 756
  · exact blk a9_36 (Nat.le_of_not_lt c35) c36
  by_cases c37 : g < 768
  · exact blk a9_37 (Nat.le_of_not_lt c36) c37
  by_cases c38 : g < 782
  · exact blk a9_38 (Nat.le_of_not_lt c37) c38
  by_cases c39 : g < 795
  · exact blk a9_39 (Nat.le_of_not_lt c38) c39
  by_cases c40 : g < 808
  · exact blk a9_40 (Nat.le_of_not_lt c39) c40
  by_cases c41 : g < 821
  · exact blk a9_41 (Nat.le_of_not_lt c40) c41
  by_cases c42 : g < 834
  · exact blk a9_42 (Nat.le_of_not_lt c41) c42
  by_cases c43 : g < 871
  · exact blk a9_43 (Nat.le_of_not_lt c42) c43
  by_cases c44 : g < 884
  · exact blk a9_44 (Nat.le_of_not_lt c43) c44
  by_cases c45 : g < 897
  · exact blk a9_45 (Nat.le_of_not_lt c44) c45
  by_cases c46 : g < 910
  · exact blk a9_46 (Nat.le_of_not_lt c45) c46
  by_cases c47 : g < 922
  · exact blk a9_47 (Nat.le_of_not_lt c46) c47
  by_cases c48 : g < 936
  · exact blk a9_48 (Nat.le_of_not_lt c47) c48
  by_cases c49 : g < 949
  · exact blk a9_49 (Nat.le_of_not_lt c48) c49
  by_cases c50 : g < 983
  · exact blk a9_50 (Nat.le_of_not_lt c49) c50
  by_cases c51 : g < 998
  · exact blk a9_51 (Nat.le_of_not_lt c50) c51
  by_cases c52 : g < 1010
  · exact blk a9_52 (Nat.le_of_not_lt c51) c52
  by_cases c53 : g < 1024
  · exact blk a9_53 (Nat.le_of_not_lt c52) c53
  by_cases c54 : g < 1037
  · exact blk a9_54 (Nat.le_of_not_lt c53) c54
  by_cases c55 : g < 1050
  · exact blk a9_55 (Nat.le_of_not_lt c54) c55
  by_cases c56 : g < 1063
  · exact blk a9_56 (Nat.le_of_not_lt c55) c56
  by_cases c57 : g < 1076
  · exact blk a9_57 (Nat.le_of_not_lt c56) c57
  by_cases c58 : g < 1106
  · exact blk a9_58 (Nat.le_of_not_lt c57) c58
  by_cases c59 : g < 1114
  · exact blk a9_59 (Nat.le_of_not_lt c58) c59
  by_cases c60 : g < 1120
  · exact blk a9_60 (Nat.le_of_not_lt c59) c60
  by_cases c61 : g < 1127
  · exact blk a9_61 (Nat.le_of_not_lt c60) c61
  by_cases c62 : g < 1134
  · exact blk a9_62 (Nat.le_of_not_lt c61) c62
  by_cases c63 : g < 1140
  · exact blk a9_63 (Nat.le_of_not_lt c62) c63
  by_cases c64 : g < 1147
  · exact blk a9_64 (Nat.le_of_not_lt c63) c64
  by_cases c65 : g < 1153
  · exact blk a9_65 (Nat.le_of_not_lt c64) c65
  by_cases c66 : g < 1160
  · exact blk a9_66 (Nat.le_of_not_lt c65) c66
  by_cases c67 : g < 1167
  · exact blk a9_67 (Nat.le_of_not_lt c66) c67
  by_cases c68 : g < 1173
  · exact blk a9_68 (Nat.le_of_not_lt c67) c68
  by_cases c69 : g < 1180
  · exact blk a9_69 (Nat.le_of_not_lt c68) c69
  by_cases c70 : g < 1186
  · exact blk a9_70 (Nat.le_of_not_lt c69) c70
  by_cases c71 : g < 1191
  · exact blk a9_71 (Nat.le_of_not_lt c70) c71
  by_cases c72 : g < 1194
  · exact blk a9_72 (Nat.le_of_not_lt c71) c72
  by_cases c73 : g < 1197
  · exact blk a9_73 (Nat.le_of_not_lt c72) c73
  by_cases c74 : g < 1198
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) a9_74 a9_75)) (Nat.le_of_not_lt c73) c74
  by_cases c75 : g < 1715
  · exact blk a9_76 (Nat.le_of_not_lt c74) c75
  by_cases c76 : g < 1913
  · exact blk a9_77 (Nat.le_of_not_lt c75) c76
  by_cases c77 : g < 2133
  · exact blk a9_78 (Nat.le_of_not_lt c76) c77
  by_cases c78 : g < 2353
  · exact blk a9_79 (Nat.le_of_not_lt c77) c78
  by_cases c79 : g < 2496
  · exact blk a9_80 (Nat.le_of_not_lt c78) c79
  by_cases c80 : g < 2822
  · exact blk a9_81 (Nat.le_of_not_lt c79) c80
  by_cases c81 : g < 2934
  · exact blk a9_82 (Nat.le_of_not_lt c80) c81
  by_cases c82 : g < 3005
  · exact blk a9_83 (Nat.le_of_not_lt c81) c82
  by_cases c83 : g < 3098
  · exact blk a9_84 (Nat.le_of_not_lt c82) c83
  by_cases c84 : g < 3194
  · exact blk a9_85 (Nat.le_of_not_lt c83) c84
  by_cases c85 : g < 3286
  · exact blk a9_86 (Nat.le_of_not_lt c84) c85
  by_cases c86 : g < 3357
  · exact blk a9_87 (Nat.le_of_not_lt c85) c86
  by_cases c87 : g < 3450
  · exact blk a9_88 (Nat.le_of_not_lt c86) c87
  by_cases c88 : g < 3546
  · exact blk a9_89 (Nat.le_of_not_lt c87) c88
  by_cases c89 : g < 3614
  · exact blk a9_90 (Nat.le_of_not_lt c88) c89
  by_cases c90 : g < 3710
  · exact blk a9_91 (Nat.le_of_not_lt c89) c90
  by_cases c91 : g < 3786
  · exact blk a9_92 (Nat.le_of_not_lt c90) c91
  by_cases c92 : g < 3820
  · exact blk a9_93 (Nat.le_of_not_lt c91) c92
  by_cases c93 : g < 3853
  · exact blk a9_94 (Nat.le_of_not_lt c92) c93
  by_cases c94 : g < 4203
  · exact blk a9_95 (Nat.le_of_not_lt c93) c94
  by_cases c95 : g < 4390
  · exact blk a9_96 (Nat.le_of_not_lt c94) c95
  by_cases c96 : g < 4544
  · exact blk a9_97 (Nat.le_of_not_lt c95) c96
  by_cases c97 : g < 4698
  · exact blk a9_98 (Nat.le_of_not_lt c96) c97
  by_cases c98 : g < 4874
  · exact blk a9_99 (Nat.le_of_not_lt c97) c98
  by_cases c99 : g < 5028
  · exact blk a9_100 (Nat.le_of_not_lt c98) c99
  by_cases c100 : g < 5138
  · exact blk a9_101 (Nat.le_of_not_lt c99) c100
  by_cases c101 : g < 5456
  · exact blk a9_102 (Nat.le_of_not_lt c100) c101
  by_cases c102 : g < 5511
  · exact blk a9_103 (Nat.le_of_not_lt c101) c102
  by_cases c103 : g < 5577
  · exact blk a9_104 (Nat.le_of_not_lt c102) c103
  by_cases c104 : g < 5621
  · exact blk a9_105 (Nat.le_of_not_lt c103) c104
  by_cases c105 : g < 5665
  · exact blk a9_106 (Nat.le_of_not_lt c104) c105
  by_cases c106 : g < 5720
  · exact blk a9_107 (Nat.le_of_not_lt c105) c106
  by_cases c107 : g < 5764
  · exact blk a9_108 (Nat.le_of_not_lt c106) c107
  by_cases c108 : g < 5819
  · exact blk a9_109 (Nat.le_of_not_lt c107) c108
  by_cases c109 : g < 5863
  · exact blk a9_110 (Nat.le_of_not_lt c108) c109
  by_cases c110 : g < 5907
  · exact blk a9_111 (Nat.le_of_not_lt c109) c110
  by_cases c111 : g < 5962
  · exact blk a9_112 (Nat.le_of_not_lt c110) c111
  by_cases c112 : g < 6006
  · exact blk a9_113 (Nat.le_of_not_lt c111) c112
  by_cases c113 : g < 6061
  · exact blk a9_114 (Nat.le_of_not_lt c112) c113
  by_cases c114 : g < 6105
  · exact blk a9_115 (Nat.le_of_not_lt c113) c114
  by_cases c115 : g < 6149
  · exact blk a9_116 (Nat.le_of_not_lt c114) c115
  by_cases c116 : g < 6204
  · exact blk a9_117 (Nat.le_of_not_lt c115) c116
  by_cases c117 : g < 6248
  · exact blk a9_118 (Nat.le_of_not_lt c116) c117
  by_cases c118 : g < 6303
  · exact blk a9_119 (Nat.le_of_not_lt c117) c118
  by_cases c119 : g < 6347
  · exact blk a9_120 (Nat.le_of_not_lt c118) c119
  by_cases c120 : g < 6391
  · exact blk a9_121 (Nat.le_of_not_lt c119) c120
  by_cases c121 : g < 6435
  · exact blk a9_122 (Nat.le_of_not_lt c120) c121
  by_cases c122 : g < 6457
  · exact blk a9_123 (Nat.le_of_not_lt c121) c122
  by_cases c123 : g < 6479
  · exact blk a9_124 (Nat.le_of_not_lt c122) c123
  by_cases c124 : g < 6501
  · exact blk a9_125 (Nat.le_of_not_lt c123) c124
  by_cases c125 : g < 6512
  · exact blk a9_126 (Nat.le_of_not_lt c124) c125
  by_cases c126 : g < 6513
  · exact blk (one_a (all_cat (a := 0) (k := 5) (l := 2) a9_127 a9_128)) (Nat.le_of_not_lt c125) c126
  by_cases c127 : g < 9795
  · exact blk a9_129 (Nat.le_of_not_lt c126) c127
  by_cases c128 : g < 10037
  · exact blk a9_130 (Nat.le_of_not_lt c127) c128
  by_cases c129 : g < 10279
  · exact blk a9_131 (Nat.le_of_not_lt c128) c129
  by_cases c130 : g < 10518
  · exact blk a9_132 (Nat.le_of_not_lt c129) c130
  by_cases c131 : g < 10525
  · exact blk a9_133 (Nat.le_of_not_lt c130) c131
  by_cases c132 : g < 11857
  · exact blk a9_134 (Nat.le_of_not_lt c131) c132
  by_cases c133 : g < 13059
  · exact blk a9_135 (Nat.le_of_not_lt c132) c133
  by_cases c134 : g < 14872
  · exact blk a9_136 (Nat.le_of_not_lt c133) c134
  by_cases c135 : g < 15477
  · exact blk a9_137 (Nat.le_of_not_lt c134) c135
  by_cases c136 : g < 15840
  · exact blk a9_138 (Nat.le_of_not_lt c135) c136
  by_cases c137 : g < 18811
  · exact blk a9_139 (Nat.le_of_not_lt c136) c137
  by_cases c138 : g < 18912
  · exact blk a9_140 (Nat.le_of_not_lt c137) c138
  by_cases c139 : g < 18961
  · exact blk a9_141 (Nat.le_of_not_lt c138) c139
  by_cases c140 : g < 19045
  · exact blk a9_142 (Nat.le_of_not_lt c139) c140
  by_cases c141 : g < 19094
  · exact blk a9_143 (Nat.le_of_not_lt c140) c141
  by_cases c142 : g < 19178
  · exact blk a9_144 (Nat.le_of_not_lt c141) c142
  by_cases c143 : g < 19226
  · exact blk a9_145 (Nat.le_of_not_lt c142) c143
  by_cases c144 : g < 19310
  · exact blk a9_146 (Nat.le_of_not_lt c143) c144
  by_cases c145 : g < 19391
  · exact blk a9_147 (Nat.le_of_not_lt c144) c145
  by_cases c146 : g < 19442
  · exact blk a9_148 (Nat.le_of_not_lt c145) c146
  by_cases c147 : g < 19523
  · exact blk a9_149 (Nat.le_of_not_lt c146) c147
  by_cases c148 : g < 19574
  · exact blk a9_150 (Nat.le_of_not_lt c147) c148
  by_cases c149 : g < 19655
  · exact blk a9_151 (Nat.le_of_not_lt c148) c149
  by_cases c150 : g < 19706
  · exact blk a9_152 (Nat.le_of_not_lt c149) c150
  by_cases c151 : g < 19765
  · exact blk a9_153 (Nat.le_of_not_lt c150) c151
  by_cases c152 : g < 19791
  · exact blk a9_154 (Nat.le_of_not_lt c151) c152
  by_cases c153 : g < 19815
  · exact blk a9_155 (Nat.le_of_not_lt c152) c153
  by_cases c154 : g < 20294
  · exact blk a9_156 (Nat.le_of_not_lt c153) c154
  by_cases c155 : g < 20976
  · exact blk a9_157 (Nat.le_of_not_lt c154) c155
  by_cases c156 : g < 21589
  · exact blk a9_158 (Nat.le_of_not_lt c155) c156
  by_cases c157 : g < 21839
  · exact blk a9_159 (Nat.le_of_not_lt c156) c157
  by_cases c158 : g < 22086
  · exact blk a9_160 (Nat.le_of_not_lt c157) c158
  by_cases c159 : g < 22336
  · exact blk a9_161 (Nat.le_of_not_lt c158) c159
  by_cases c160 : g < 22479
  · exact blk a9_162 (Nat.le_of_not_lt c159) c160
  by_cases c161 : g < 23332
  · exact blk a9_163 (Nat.le_of_not_lt c160) c161
  by_cases c162 : g < 24112
  · exact blk a9_164 (Nat.le_of_not_lt c161) c162
  by_cases c163 : g < 24365
  · exact blk a9_165 (Nat.le_of_not_lt c162) c163
  by_cases c164 : g < 24585
  · exact blk a9_166 (Nat.le_of_not_lt c163) c164
  by_cases c165 : g < 24772
  · exact blk a9_167 (Nat.le_of_not_lt c164) c165
  by_cases c166 : g < 24992
  · exact blk a9_168 (Nat.le_of_not_lt c165) c166
  by_cases c167 : g < 25124
  · exact blk a9_169 (Nat.le_of_not_lt c166) c167
  by_cases c168 : g < 28092
  · exact blk a9_170 (Nat.le_of_not_lt c167) c168
  by_cases c169 : g < 28327
  · exact blk a9_171 (Nat.le_of_not_lt c168) c169
  by_cases c170 : g < 28450
  · exact blk a9_172 (Nat.le_of_not_lt c169) c170
  by_cases c171 : g < 28573
  · exact blk a9_173 (Nat.le_of_not_lt c170) c171
  by_cases c172 : g < 28696
  · exact blk a9_174 (Nat.le_of_not_lt c171) c172
  by_cases c173 : g < 28818
  · exact blk a9_175 (Nat.le_of_not_lt c172) c173
  by_cases c174 : g < 29052
  · exact blk a9_176 (Nat.le_of_not_lt c173) c174
  by_cases c175 : g < 29058
  · exact blk a9_177 (Nat.le_of_not_lt c174) c175
  by_cases c176 : g < 30029
  · exact blk a9_178 (Nat.le_of_not_lt c175) c176
  by_cases c177 : g < 31236
  · exact blk a9_179 (Nat.le_of_not_lt c176) c177
  by_cases c178 : g < 32198
  · exact blk a9_180 (Nat.le_of_not_lt c177) c178
  by_cases c179 : g < 33528
  · exact blk a9_181 (Nat.le_of_not_lt c178) c179
  by_cases c180 : g < 34012
  · exact blk a9_182 (Nat.le_of_not_lt c179) c180
  by_cases c181 : g < 34375
  · exact blk a9_183 (Nat.le_of_not_lt c180) c181
  by_cases c182 : g < 44165
  · exact blk a9_184 (Nat.le_of_not_lt c181) c182
  by_cases c183 : g < 44286
  · exact blk a9_185 (Nat.le_of_not_lt c182) c183
  by_cases c184 : g < 44407
  · exact blk a9_186 (Nat.le_of_not_lt c183) c184
  by_cases c185 : g < 44528
  · exact blk a9_187 (Nat.le_of_not_lt c184) c185
  by_cases c186 : g < 44649
  · exact blk a9_188 (Nat.le_of_not_lt c185) c186
  by_cases c187 : g < 44770
  · exact blk a9_189 (Nat.le_of_not_lt c186) c187
  by_cases c188 : g < 44891
  · exact blk a9_190 (Nat.le_of_not_lt c187) c188
  by_cases c189 : g < 45012
  · exact blk a9_191 (Nat.le_of_not_lt c188) c189
  by_cases c190 : g < 45013
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) a9_192 a9_193) a9_194)) (Nat.le_of_not_lt c189) c190
  by_cases c191 : g < 45496
  · exact blk a9_195 (Nat.le_of_not_lt c190) c191
  by_cases c192 : g < 45617
  · exact blk a9_196 (Nat.le_of_not_lt c191) c192
  by_cases c193 : g < 45738
  · exact blk a9_197 (Nat.le_of_not_lt c192) c193
  by_cases c194 : g < 45859
  · exact blk a9_198 (Nat.le_of_not_lt c193) c194
  by_cases c195 : g < 45980
  · exact blk a9_199 (Nat.le_of_not_lt c194) c195
  by_cases c196 : g < 46101
  · exact blk a9_200 (Nat.le_of_not_lt c195) c196
  by_cases c197 : g < 46222
  · exact blk a9_201 (Nat.le_of_not_lt c196) c197
  by_cases c198 : g < 46343
  · exact blk a9_202 (Nat.le_of_not_lt c197) c198
  by_cases c199 : g < 46344
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) a9_203 a9_204) a9_205)) (Nat.le_of_not_lt c198) c199
  by_cases c200 : g < 56344
  · exact blk a9_206 (Nat.le_of_not_lt c199) c200
  by_cases c201 : g < 66344
  · exact blk a9_207 (Nat.le_of_not_lt c200) c201
  by_cases c202 : g < 66464
  · exact blk a9_208 (Nat.le_of_not_lt c201) c202
  by_cases c203 : g < 66481
  · exact blk a9_209 (Nat.le_of_not_lt c202) c203
  by_cases c204 : g < 66500
  · exact blk a9_210 (Nat.le_of_not_lt c203) c204
  by_cases c205 : g < 66519
  · exact blk a9_211 (Nat.le_of_not_lt c204) c205
  by_cases c206 : g < 66533
  · exact blk a9_212 (Nat.le_of_not_lt c205) c206
  by_cases c207 : g < 67836
  · exact blk a9_213 (Nat.le_of_not_lt c206) c207
  by_cases c208 : g < 69175
  · exact blk a9_214 (Nat.le_of_not_lt c207) c208
  by_cases c209 : g < 71764
  · exact blk a9_215 (Nat.le_of_not_lt c208) c209
  by_cases c210 : g < 71819
  · exact blk a9_216 (Nat.le_of_not_lt c209) c210
  by_cases c211 : g < 71852
  · exact blk a9_217 (Nat.le_of_not_lt c210) c211
  by_cases c212 : g < 75865
  · exact blk a9_218 (Nat.le_of_not_lt c211) c212
  by_cases c213 : g < 85099
  · exact blk a9_219 (Nat.le_of_not_lt c212) c213
  by_cases c214 : g < 85148
  · exact blk a9_220 (Nat.le_of_not_lt c213) c214
  by_cases c215 : g < 87806
  · exact blk a9_221 (Nat.le_of_not_lt c214) c215
  by_cases c216 : g < 94394
  · exact blk a9_222 (Nat.le_of_not_lt c215) c216
  by_cases c217 : g < 104394
  · exact blk a9_223 (Nat.le_of_not_lt c216) c217
  by_cases c218 : g < 111683
  · exact blk a9_224 (Nat.le_of_not_lt c217) c218
  by_cases c219 : g < 121683
  · exact blk a9_225 (Nat.le_of_not_lt c218) c219
  by_cases c220 : g < 130752
  · exact blk a9_226 (Nat.le_of_not_lt c219) c220
  by_cases c221 : g < 130831
  · exact blk a9_227 (Nat.le_of_not_lt c220) c221
  by_cases c222 : g < 130887
  · exact blk a9_228 (Nat.le_of_not_lt c221) c222
  by_cases c223 : g < 130968
  · exact blk a9_229 (Nat.le_of_not_lt c222) c223
  by_cases c224 : g < 131024
  · exact blk a9_230 (Nat.le_of_not_lt c223) c224
  by_cases c225 : g < 131103
  · exact blk a9_231 (Nat.le_of_not_lt c224) c225
  by_cases c226 : g < 131181
  · exact blk a9_232 (Nat.le_of_not_lt c225) c226
  by_cases c227 : g < 131239
  · exact blk a9_233 (Nat.le_of_not_lt c226) c227
  by_cases c228 : g < 131320
  · exact blk a9_234 (Nat.le_of_not_lt c227) c228
  by_cases c229 : g < 131376
  · exact blk a9_235 (Nat.le_of_not_lt c228) c229
  by_cases c230 : g < 131455
  · exact blk a9_236 (Nat.le_of_not_lt c229) c230
  by_cases c231 : g < 131511
  · exact blk a9_237 (Nat.le_of_not_lt c230) c231
  by_cases c232 : g < 131590
  · exact blk a9_238 (Nat.le_of_not_lt c231) c232
  by_cases c233 : g < 132120
  · exact blk a9_239 (Nat.le_of_not_lt c232) c233
  by_cases c234 : g < 133360
  · exact blk a9_240 (Nat.le_of_not_lt c233) c234
  by_cases c235 : g < 133691
  · exact blk a9_241 (Nat.le_of_not_lt c234) c235
  by_cases c236 : g < 134050
  · exact blk a9_242 (Nat.le_of_not_lt c235) c236
  by_cases c237 : g < 134872
  · exact blk a9_243 (Nat.le_of_not_lt c236) c237
  by_cases c238 : g < 135576
  · exact blk a9_244 (Nat.le_of_not_lt c237) c238
  by_cases c239 : g < 136202
  · exact blk a9_245 (Nat.le_of_not_lt c238) c239
  by_cases c240 : g < 136422
  · exact blk a9_246 (Nat.le_of_not_lt c239) c240
  by_cases c241 : g < 136642
  · exact blk a9_247 (Nat.le_of_not_lt c240) c241
  by_cases c242 : g < 136829
  · exact blk a9_248 (Nat.le_of_not_lt c241) c242
  by_cases c243 : g < 140351
  · exact blk a9_249 (Nat.le_of_not_lt c242) c243
  by_cases c244 : g < 141690
  · exact blk a9_250 (Nat.le_of_not_lt c243) c244
  by_cases c245 : g < 146278
  · exact blk a9_251 (Nat.le_of_not_lt c244) c245
  by_cases c246 : g < 149510
  · exact blk a9_252 (Nat.le_of_not_lt c245) c246
  by_cases c247 : g < 149728
  · exact blk a9_253 (Nat.le_of_not_lt c246) c247
  by_cases c248 : g < 149946
  · exact blk a9_254 (Nat.le_of_not_lt c247) c248
  by_cases c249 : g < 150131
  · exact blk a9_255 (Nat.le_of_not_lt c248) c249
  by_cases c250 : g < 151227
  · exact blk a9_256 (Nat.le_of_not_lt c249) c250
  by_cases c251 : g < 152607
  · exact blk a9_257 (Nat.le_of_not_lt c250) c251
  by_cases c252 : g < 154682
  · exact blk a9_258 (Nat.le_of_not_lt c251) c252
  by_cases c253 : g < 155331
  · exact blk a9_259 (Nat.le_of_not_lt c252) c253
  by_cases c254 : g < 159006
  · exact blk a9_260 (Nat.le_of_not_lt c253) c254
  by_cases c255 : g < 160104
  · exact blk a9_261 (Nat.le_of_not_lt c254) c255
  by_cases c256 : g < 164692
  · exact blk a9_262 (Nat.le_of_not_lt c255) c256
  by_cases c257 : g < 174692
  · exact blk a9_263 (Nat.le_of_not_lt c256) c257
  by_cases c258 : g < 175450
  · exact blk a9_264 (Nat.le_of_not_lt c257) c258
  by_cases c259 : g < 176539
  · exact blk a9_265 (Nat.le_of_not_lt c258) c259
  by_cases c260 : g < 186539
  · exact blk a9_266 (Nat.le_of_not_lt c259) c260
  by_cases c261 : g < 195806
  · exact blk a9_267 (Nat.le_of_not_lt c260) c261
  by_cases c262 : g < 195819
  · exact blk a9_268 (Nat.le_of_not_lt c261) c262
  by_cases c263 : g < 195831
  · exact blk a9_269 (Nat.le_of_not_lt c262) c263
  by_cases c264 : g < 195845
  · exact blk a9_270 (Nat.le_of_not_lt c263) c264
  by_cases c265 : g < 195858
  · exact blk a9_271 (Nat.le_of_not_lt c264) c265
  by_cases c266 : g < 195871
  · exact blk a9_272 (Nat.le_of_not_lt c265) c266
  by_cases c267 : g < 195884
  · exact blk a9_273 (Nat.le_of_not_lt c266) c267
  by_cases c268 : g < 197218
  · exact blk a9_274 (Nat.le_of_not_lt c267) c268
  by_cases c269 : g < 198519
  · exact blk a9_275 (Nat.le_of_not_lt c268) c269
  by_cases c270 : g < 199849
  · exact blk a9_276 (Nat.le_of_not_lt c269) c270
  by_cases c271 : g < 201146
  · exact blk a9_277 (Nat.le_of_not_lt c270) c271
  by_cases c272 : g < 201190
  · exact blk a9_278 (Nat.le_of_not_lt c271) c272
  by_cases c273 : g < 205213
  · exact blk a9_279 (Nat.le_of_not_lt c272) c273
  by_cases c274 : g < 214454
  · exact blk a9_280 (Nat.le_of_not_lt c273) c274
  by_cases c275 : g < 214505
  · exact blk a9_281 (Nat.le_of_not_lt c274) c275
  by_cases c276 : g < 217181
  · exact blk a9_282 (Nat.le_of_not_lt c275) c276
  by_cases c277 : g < 223744
  · exact blk a9_283 (Nat.le_of_not_lt c276) c277
  by_cases c278 : g < 229064
  · exact blk a9_284 (Nat.le_of_not_lt c277) c278
  by_cases c279 : g < 239064
  · exact blk a9_285 (Nat.le_of_not_lt c278) c279
  by_cases c280 : g < 241032
  · exact blk a9_286 (Nat.le_of_not_lt c279) c280
  by_cases c281 : g < 251032
  · exact blk a9_287 (Nat.le_of_not_lt c280) c281
  by_cases c282 : g < 261032
  · exact blk a9_288 (Nat.le_of_not_lt c281) c282
  by_cases c283 : g < 271032
  · exact blk a9_289 (Nat.le_of_not_lt c282) c283
  by_cases c284 : g < 281032
  · exact blk a9_290 (Nat.le_of_not_lt c283) c284
  by_cases c285 : g < 291032
  · exact blk a9_291 (Nat.le_of_not_lt c284) c285
  by_cases c286 : g < 301032
  · exact blk a9_292 (Nat.le_of_not_lt c285) c286
  by_cases c287 : g < 311032
  · exact blk a9_293 (Nat.le_of_not_lt c286) c287
  by_cases c288 : g < 314116
  · exact blk a9_294 (Nat.le_of_not_lt c287) c288
  by_cases c289 : g < 314117
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a9_295 a9_296) a9_297) a9_298)) (Nat.le_of_not_lt c288) c289
  by_cases c290 : g < 316780
  · exact blk a9_299 (Nat.le_of_not_lt c289) c290
  by_cases c291 : g < 316781
  · exact blk a9_300 (Nat.le_of_not_lt c290) c291
  by_cases c292 : g < 316782
  · exact blk a9_301 (Nat.le_of_not_lt c291) c292
  by_cases c293 : g < 316783
  · exact blk a9_302 (Nat.le_of_not_lt c292) c293
  by_cases c294 : g < 316784
  · exact blk a9_303 (Nat.le_of_not_lt c293) c294
  by_cases c295 : g < 316785
  · exact blk a9_304 (Nat.le_of_not_lt c294) c295
  by_cases c296 : g < 316786
  · exact blk a9_305 (Nat.le_of_not_lt c295) c296
  by_cases c297 : g < 316787
  · exact blk a9_306 (Nat.le_of_not_lt c296) c297
  by_cases c298 : g < 316788
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) a9_307 a9_308) a9_309)) (Nat.le_of_not_lt c297) c298
  by_cases c299 : g < 319444
  · exact blk a9_310 (Nat.le_of_not_lt c298) c299
  by_cases c300 : g < 320772
  · exact blk a9_311 (Nat.le_of_not_lt c299) c300
  by_cases c301 : g < 322102
  · exact blk a9_312 (Nat.le_of_not_lt c300) c301
  by_cases c302 : g < 322103
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a9_313 a9_314) a9_315) a9_316)) (Nat.le_of_not_lt c301) c302
  by_cases c303 : g < 332103
  · exact blk a9_317 (Nat.le_of_not_lt c302) c303
  by_cases c304 : g < 342103
  · exact blk a9_318 (Nat.le_of_not_lt c303) c304
  by_cases c305 : g < 352103
  · exact blk a9_319 (Nat.le_of_not_lt c304) c305
  by_cases c306 : g < 362103
  · exact blk a9_320 (Nat.le_of_not_lt c305) c306
  by_cases c307 : g < 372103
  · exact blk a9_321 (Nat.le_of_not_lt c306) c307
  by_cases c308 : g < 379335
  · exact blk a9_322 (Nat.le_of_not_lt c307) c308
  by_cases c309 : g < 379336
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a9_323 a9_324) a9_325) a9_326)) (Nat.le_of_not_lt c308) c309
  by_cases c310 : g < 380666
  · exact blk a9_327 (Nat.le_of_not_lt c309) c310
  by_cases c311 : g < 380667
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a9_328 a9_329) a9_330) a9_331)) (Nat.le_of_not_lt c310) c311
  by_cases c312 : g < 381999
  · exact blk a9_332 (Nat.le_of_not_lt c311) c312
  by_cases c313 : g < 382000
  · exact blk a9_333 (Nat.le_of_not_lt c312) c313
  by_cases c314 : g < 382001
  · exact blk a9_334 (Nat.le_of_not_lt c313) c314
  by_cases c315 : g < 382002
  · exact blk a9_335 (Nat.le_of_not_lt c314) c315
  by_cases c316 : g < 382003
  · exact blk a9_336 (Nat.le_of_not_lt c315) c316
  by_cases c317 : g < 382004
  · exact blk a9_337 (Nat.le_of_not_lt c316) c317
  by_cases c318 : g < 382005
  · exact blk a9_338 (Nat.le_of_not_lt c317) c318
  by_cases c319 : g < 382006
  · exact blk a9_339 (Nat.le_of_not_lt c318) c319
  by_cases c320 : g < 382007
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) a9_340 a9_341) a9_342)) (Nat.le_of_not_lt c319) c320
  by_cases c321 : g < 384663
  · exact blk a9_343 (Nat.le_of_not_lt c320) c321
  by_cases c322 : g < 385991
  · exact blk a9_344 (Nat.le_of_not_lt c321) c322
  by_cases c323 : g < 387321
  · exact blk a9_345 (Nat.le_of_not_lt c322) c323
  by_cases c324 : g < 387322
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a9_346 a9_347) a9_348) a9_349)) (Nat.le_of_not_lt c323) c324
  by_cases c325 : g < 391331
  · exact blk a9_350 (Nat.le_of_not_lt c324) c325
  by_cases c326 : g < 391337
  · exact blk a9_351 (Nat.le_of_not_lt c325) c326
  by_cases c327 : g < 391341
  · exact blk a9_352 (Nat.le_of_not_lt c326) c327
  by_cases c328 : g < 391345
  · exact blk a9_353 (Nat.le_of_not_lt c327) c328
  by_cases c329 : g < 391350
  · exact blk a9_354 (Nat.le_of_not_lt c328) c329
  by_cases c330 : g < 391354
  · exact blk a9_355 (Nat.le_of_not_lt c329) c330
  by_cases c331 : g < 391359
  · exact blk a9_356 (Nat.le_of_not_lt c330) c331
  by_cases c332 : g < 391363
  · exact blk a9_357 (Nat.le_of_not_lt c331) c332
  by_cases c333 : g < 391367
  · exact blk a9_358 (Nat.le_of_not_lt c332) c333
  by_cases c334 : g < 391372
  · exact blk a9_359 (Nat.le_of_not_lt c333) c334
  by_cases c335 : g < 391376
  · exact blk a9_360 (Nat.le_of_not_lt c334) c335
  by_cases c336 : g < 391381
  · exact blk a9_361 (Nat.le_of_not_lt c335) c336
  by_cases c337 : g < 391385
  · exact blk a9_362 (Nat.le_of_not_lt c336) c337
  by_cases c338 : g < 391389
  · exact blk a9_363 (Nat.le_of_not_lt c337) c338
  by_cases c339 : g < 391394
  · exact blk a9_364 (Nat.le_of_not_lt c338) c339
  by_cases c340 : g < 391398
  · exact blk a9_365 (Nat.le_of_not_lt c339) c340
  by_cases c341 : g < 391403
  · exact blk a9_366 (Nat.le_of_not_lt c340) c341
  by_cases c342 : g < 391407
  · exact blk a9_367 (Nat.le_of_not_lt c341) c342
  by_cases c343 : g < 391411
  · exact blk a9_368 (Nat.le_of_not_lt c342) c343
  by_cases c344 : g < 391415
  · exact blk a9_369 (Nat.le_of_not_lt c343) c344
  by_cases c345 : g < 391417
  · exact blk a9_370 (Nat.le_of_not_lt c344) c345
  by_cases c346 : g < 391419
  · exact blk a9_371 (Nat.le_of_not_lt c345) c346
  by_cases c347 : g < 391421
  · exact blk a9_372 (Nat.le_of_not_lt c346) c347
  by_cases c348 : g < 391422
  · exact blk a9_373 (Nat.le_of_not_lt c347) c348
  by_cases c349 : g < 391423
  · exact blk (one_a (all_cat (a := 0) (k := 5) (l := 2) a9_374 a9_375)) (Nat.le_of_not_lt c348) c349
  by_cases c350 : g < 392721
  · exact blk a9_376 (Nat.le_of_not_lt c349) c350
  by_cases c351 : g < 392754
  · exact blk a9_377 (Nat.le_of_not_lt c350) c351
  by_cases c352 : g < 394003
  · exact blk a9_378 (Nat.le_of_not_lt c351) c352
  by_cases c353 : g < 394025
  · exact blk a9_379 (Nat.le_of_not_lt c352) c353
  by_cases c354 : g < 394047
  · exact blk a9_380 (Nat.le_of_not_lt c353) c354
  by_cases c355 : g < 394069
  · exact blk a9_381 (Nat.le_of_not_lt c354) c355
  by_cases c356 : g < 394084
  · exact blk a9_382 (Nat.le_of_not_lt c355) c356
  by_cases c357 : g < 395352
  · exact blk a9_383 (Nat.le_of_not_lt c356) c357
  by_cases c358 : g < 395396
  · exact blk a9_384 (Nat.le_of_not_lt c357) c358
  by_cases c359 : g < 396649
  · exact blk a9_385 (Nat.le_of_not_lt c358) c359
  by_cases c360 : g < 396660
  · exact blk a9_386 (Nat.le_of_not_lt c359) c360
  by_cases c361 : g < 396671
  · exact blk a9_387 (Nat.le_of_not_lt c360) c361
  by_cases c362 : g < 396682
  · exact blk a9_388 (Nat.le_of_not_lt c361) c362
  by_cases c363 : g < 396693
  · exact blk a9_389 (Nat.le_of_not_lt c362) c363
  by_cases c364 : g < 396704
  · exact blk a9_390 (Nat.le_of_not_lt c363) c364
  by_cases c365 : g < 396715
  · exact blk a9_391 (Nat.le_of_not_lt c364) c365
  by_cases c366 : g < 396726
  · exact blk a9_392 (Nat.le_of_not_lt c365) c366
  by_cases c367 : g < 396737
  · exact blk a9_393 (Nat.le_of_not_lt c366) c367
  by_cases c368 : g < 396738
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) a9_394 a9_395) a9_396)) (Nat.le_of_not_lt c367) c368
  by_cases c369 : g < 400747
  · exact blk a9_397 (Nat.le_of_not_lt c368) c369
  by_cases c370 : g < 400750
  · exact blk a9_398 (Nat.le_of_not_lt c369) c370
  by_cases c371 : g < 403408
  · exact blk a9_399 (Nat.le_of_not_lt c370) c371
  by_cases c372 : g < 406065
  · exact blk a9_400 (Nat.le_of_not_lt c371) c372
  by_cases c373 : g < 409975
  · exact blk a9_401 (Nat.le_of_not_lt c372) c373
  by_cases c374 : g < 409990
  · exact blk a9_402 (Nat.le_of_not_lt c373) c374
  by_cases c375 : g < 410007
  · exact blk a9_403 (Nat.le_of_not_lt c374) c375
  by_cases c376 : g < 410023
  · exact blk a9_404 (Nat.le_of_not_lt c375) c376
  by_cases c377 : g < 410040
  · exact blk a9_405 (Nat.le_of_not_lt c376) c377
  by_cases c378 : g < 410056
  · exact blk a9_406 (Nat.le_of_not_lt c377) c378
  by_cases c379 : g < 412651
  · exact blk a9_407 (Nat.le_of_not_lt c378) c379
  by_cases c380 : g < 412713
  · exact blk a9_408 (Nat.le_of_not_lt c379) c380
  by_cases c381 : g < 415305
  · exact blk a9_409 (Nat.le_of_not_lt c380) c381
  by_cases c382 : g < 415349
  · exact blk a9_410 (Nat.le_of_not_lt c381) c382
  by_cases c383 : g < 419278
  · exact blk a9_411 (Nat.le_of_not_lt c382) c383
  by_cases c384 : g < 419282
  · exact blk a9_412 (Nat.le_of_not_lt c383) c384
  by_cases c385 : g < 419285
  · exact blk a9_413 (Nat.le_of_not_lt c384) c385
  by_cases c386 : g < 421945
  · exact blk a9_414 (Nat.le_of_not_lt c385) c386
  by_cases c387 : g < 424600
  · exact blk a9_415 (Nat.le_of_not_lt c386) c387
  by_cases c388 : g < 434600
  · exact blk a9_416 (Nat.le_of_not_lt c387) c388
  by_cases c389 : g < 435237
  · exact blk a9_417 (Nat.le_of_not_lt c388) c389
  by_cases c390 : g < 435238
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a9_418 a9_419) a9_420) a9_421)) (Nat.le_of_not_lt c389) c390
  by_cases c391 : g < 436568
  · exact blk a9_422 (Nat.le_of_not_lt c390) c391
  by_cases c392 : g < 436569
  · exact blk (one_a (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 5) (l := 1) (all_cat (a := 0) (k := 3) (l := 2) a9_423 a9_424) a9_425) a9_426)) (Nat.le_of_not_lt c391) c392
  by_cases c393 : g < 446569
  · exact blk a9_427 (Nat.le_of_not_lt c392) c393
  exact blk a9_428 (Nat.le_of_not_lt c393) hN

theorem allB : ∀ g, g < nidx 10 → okIdxB Ft Pt 20000 2 g = true := by
  intro g hg
  have hN : g < 592704 := hg
  have h0 : 0 ≤ g := Nat.zero_le g
  by_cases c0 : g < 172
  · exact blk b10_0 h0 c0
  by_cases c1 : g < 184
  · exact blk b10_1 (Nat.le_of_not_lt c0) c1
  by_cases c2 : g < 196
  · exact blk b10_2 (Nat.le_of_not_lt c1) c2
  by_cases c3 : g < 202
  · exact blk b10_3 (Nat.le_of_not_lt c2) c3
  by_cases c4 : g < 210
  · exact blk b10_4 (Nat.le_of_not_lt c3) c4
  by_cases c5 : g < 218
  · exact blk b10_5 (Nat.le_of_not_lt c4) c5
  by_cases c6 : g < 225
  · exact blk b10_6 (Nat.le_of_not_lt c5) c6
  by_cases c7 : g < 232
  · exact blk b10_7 (Nat.le_of_not_lt c6) c7
  by_cases c8 : g < 238
  · exact blk b10_8 (Nat.le_of_not_lt c7) c8
  by_cases c9 : g < 249
  · exact blk b10_9 (Nat.le_of_not_lt c8) c9
  by_cases c10 : g < 261
  · exact blk b10_10 (Nat.le_of_not_lt c9) c10
  by_cases c11 : g < 272
  · exact blk b10_11 (Nat.le_of_not_lt c10) c11
  by_cases c12 : g < 307
  · exact blk b10_12 (Nat.le_of_not_lt c11) c12
  by_cases c13 : g < 318
  · exact blk b10_13 (Nat.le_of_not_lt c12) c13
  by_cases c14 : g < 327
  · exact blk b10_14 (Nat.le_of_not_lt c13) c14
  by_cases c15 : g < 334
  · exact blk b10_15 (Nat.le_of_not_lt c14) c15
  by_cases c16 : g < 344
  · exact blk b10_16 (Nat.le_of_not_lt c15) c16
  by_cases c17 : g < 353
  · exact blk b10_17 (Nat.le_of_not_lt c16) c17
  by_cases c18 : g < 358
  · exact blk b10_18 (Nat.le_of_not_lt c17) c18
  by_cases c19 : g < 365
  · exact blk b10_19 (Nat.le_of_not_lt c18) c19
  by_cases c20 : g < 370
  · exact blk b10_20 (Nat.le_of_not_lt c19) c20
  by_cases c21 : g < 376
  · exact blk b10_21 (Nat.le_of_not_lt c20) c21
  by_cases c22 : g < 382
  · exact blk b10_22 (Nat.le_of_not_lt c21) c22
  by_cases c23 : g < 390
  · exact blk b10_23 (Nat.le_of_not_lt c22) c23
  by_cases c24 : g < 401
  · exact blk b10_24 (Nat.le_of_not_lt c23) c24
  by_cases c25 : g < 410
  · exact blk b10_25 (Nat.le_of_not_lt c24) c25
  by_cases c26 : g < 417
  · exact blk b10_26 (Nat.le_of_not_lt c25) c26
  by_cases c27 : g < 451
  · exact blk b10_27 (Nat.le_of_not_lt c26) c27
  by_cases c28 : g < 462
  · exact blk b10_28 (Nat.le_of_not_lt c27) c28
  by_cases c29 : g < 471
  · exact blk b10_29 (Nat.le_of_not_lt c28) c29
  by_cases c30 : g < 478
  · exact blk b10_30 (Nat.le_of_not_lt c29) c30
  by_cases c31 : g < 488
  · exact blk b10_31 (Nat.le_of_not_lt c30) c31
  by_cases c32 : g < 499
  · exact blk b10_32 (Nat.le_of_not_lt c31) c32
  by_cases c33 : g < 508
  · exact blk b10_33 (Nat.le_of_not_lt c32) c33
  by_cases c34 : g < 514
  · exact blk b10_34 (Nat.le_of_not_lt c33) c34
  by_cases c35 : g < 520
  · exact blk b10_35 (Nat.le_of_not_lt c34) c35
  by_cases c36 : g < 526
  · exact blk b10_36 (Nat.le_of_not_lt c35) c36
  by_cases c37 : g < 535
  · exact blk b10_37 (Nat.le_of_not_lt c36) c37
  by_cases c38 : g < 546
  · exact blk b10_38 (Nat.le_of_not_lt c37) c38
  by_cases c39 : g < 556
  · exact blk b10_39 (Nat.le_of_not_lt c38) c39
  by_cases c40 : g < 562
  · exact blk b10_40 (Nat.le_of_not_lt c39) c40
  by_cases c41 : g < 594
  · exact blk b10_41 (Nat.le_of_not_lt c40) c41
  by_cases c42 : g < 602
  · exact blk b10_42 (Nat.le_of_not_lt c41) c42
  by_cases c43 : g < 610
  · exact blk b10_43 (Nat.le_of_not_lt c42) c43
  by_cases c44 : g < 620
  · exact blk b10_44 (Nat.le_of_not_lt c43) c44
  by_cases c45 : g < 629
  · exact blk b10_45 (Nat.le_of_not_lt c44) c45
  by_cases c46 : g < 633
  · exact blk b10_46 (Nat.le_of_not_lt c45) c46
  by_cases c47 : g < 640
  · exact blk b10_47 (Nat.le_of_not_lt c46) c47
  by_cases c48 : g < 645
  · exact blk b10_48 (Nat.le_of_not_lt c47) c48
  by_cases c49 : g < 652
  · exact blk b10_49 (Nat.le_of_not_lt c48) c49
  by_cases c50 : g < 657
  · exact blk b10_50 (Nat.le_of_not_lt c49) c50
  by_cases c51 : g < 663
  · exact blk b10_51 (Nat.le_of_not_lt c50) c51
  by_cases c52 : g < 667
  · exact blk b10_52 (Nat.le_of_not_lt c51) c52
  by_cases c53 : g < 670
  · exact blk b10_53 (Nat.le_of_not_lt c52) c53
  by_cases c54 : g < 676
  · exact blk b10_54 (Nat.le_of_not_lt c53) c54
  by_cases c55 : g < 681
  · exact blk b10_55 (Nat.le_of_not_lt c54) c55
  by_cases c56 : g < 688
  · exact blk b10_56 (Nat.le_of_not_lt c55) c56
  by_cases c57 : g < 693
  · exact blk b10_57 (Nat.le_of_not_lt c56) c57
  by_cases c58 : g < 700
  · exact blk b10_58 (Nat.le_of_not_lt c57) c58
  by_cases c59 : g < 704
  · exact blk b10_59 (Nat.le_of_not_lt c58) c59
  by_cases c60 : g < 706
  · exact blk b10_60 (Nat.le_of_not_lt c59) c60
  by_cases c61 : g < 735
  · exact blk b10_61 (Nat.le_of_not_lt c60) c61
  by_cases c62 : g < 742
  · exact blk b10_62 (Nat.le_of_not_lt c61) c62
  by_cases c63 : g < 750
  · exact blk b10_63 (Nat.le_of_not_lt c62) c63
  by_cases c64 : g < 754
  · exact blk b10_64 (Nat.le_of_not_lt c63) c64
  by_cases c65 : g < 763
  · exact blk b10_65 (Nat.le_of_not_lt c64) c65
  by_cases c66 : g < 773
  · exact blk b10_66 (Nat.le_of_not_lt c65) c66
  by_cases c67 : g < 778
  · exact blk b10_67 (Nat.le_of_not_lt c66) c67
  by_cases c68 : g < 785
  · exact blk b10_68 (Nat.le_of_not_lt c67) c68
  by_cases c69 : g < 790
  · exact blk b10_69 (Nat.le_of_not_lt c68) c69
  by_cases c70 : g < 797
  · exact blk b10_70 (Nat.le_of_not_lt c69) c70
  by_cases c71 : g < 802
  · exact blk b10_71 (Nat.le_of_not_lt c70) c71
  by_cases c72 : g < 809
  · exact blk b10_72 (Nat.le_of_not_lt c71) c72
  by_cases c73 : g < 814
  · exact blk b10_73 (Nat.le_of_not_lt c72) c73
  by_cases c74 : g < 821
  · exact blk b10_74 (Nat.le_of_not_lt c73) c74
  by_cases c75 : g < 826
  · exact blk b10_75 (Nat.le_of_not_lt c74) c75
  by_cases c76 : g < 833
  · exact blk b10_76 (Nat.le_of_not_lt c75) c76
  by_cases c77 : g < 838
  · exact blk b10_77 (Nat.le_of_not_lt c76) c77
  by_cases c78 : g < 845
  · exact blk b10_78 (Nat.le_of_not_lt c77) c78
  by_cases c79 : g < 850
  · exact blk b10_79 (Nat.le_of_not_lt c78) c79
  by_cases c80 : g < 879
  · exact blk b10_80 (Nat.le_of_not_lt c79) c80
  by_cases c81 : g < 886
  · exact blk b10_81 (Nat.le_of_not_lt c80) c81
  by_cases c82 : g < 893
  · exact blk b10_82 (Nat.le_of_not_lt c81) c82
  by_cases c83 : g < 898
  · exact blk b10_83 (Nat.le_of_not_lt c82) c83
  by_cases c84 : g < 905
  · exact blk b10_84 (Nat.le_of_not_lt c83) c84
  by_cases c85 : g < 910
  · exact blk b10_85 (Nat.le_of_not_lt c84) c85
  by_cases c86 : g < 917
  · exact blk b10_86 (Nat.le_of_not_lt c85) c86
  by_cases c87 : g < 922
  · exact blk b10_87 (Nat.le_of_not_lt c86) c87
  by_cases c88 : g < 929
  · exact blk b10_88 (Nat.le_of_not_lt c87) c88
  by_cases c89 : g < 934
  · exact blk b10_89 (Nat.le_of_not_lt c88) c89
  by_cases c90 : g < 940
  · exact blk b10_90 (Nat.le_of_not_lt c89) c90
  by_cases c91 : g < 945
  · exact blk b10_91 (Nat.le_of_not_lt c90) c91
  by_cases c92 : g < 951
  · exact blk b10_92 (Nat.le_of_not_lt c91) c92
  by_cases c93 : g < 956
  · exact blk b10_93 (Nat.le_of_not_lt c92) c93
  by_cases c94 : g < 965
  · exact blk b10_94 (Nat.le_of_not_lt c93) c94
  by_cases c95 : g < 975
  · exact blk b10_95 (Nat.le_of_not_lt c94) c95
  by_cases c96 : g < 981
  · exact blk b10_96 (Nat.le_of_not_lt c95) c96
  by_cases c97 : g < 987
  · exact blk b10_97 (Nat.le_of_not_lt c96) c97
  by_cases c98 : g < 992
  · exact blk b10_98 (Nat.le_of_not_lt c97) c98
  by_cases c99 : g < 994
  · exact blk b10_99 (Nat.le_of_not_lt c98) c99
  by_cases c100 : g < 1023
  · exact blk b10_100 (Nat.le_of_not_lt c99) c100
  by_cases c101 : g < 1030
  · exact blk b10_101 (Nat.le_of_not_lt c100) c101
  by_cases c102 : g < 1037
  · exact blk b10_102 (Nat.le_of_not_lt c101) c102
  by_cases c103 : g < 1042
  · exact blk b10_103 (Nat.le_of_not_lt c102) c103
  by_cases c104 : g < 1048
  · exact blk b10_104 (Nat.le_of_not_lt c103) c104
  by_cases c105 : g < 1054
  · exact blk b10_105 (Nat.le_of_not_lt c104) c105
  by_cases c106 : g < 1060
  · exact blk b10_106 (Nat.le_of_not_lt c105) c106
  by_cases c107 : g < 1064
  · exact blk b10_107 (Nat.le_of_not_lt c106) c107
  by_cases c108 : g < 1069
  · exact blk b10_108 (Nat.le_of_not_lt c107) c108
  by_cases c109 : g < 1075
  · exact blk b10_109 (Nat.le_of_not_lt c108) c109
  by_cases c110 : g < 1082
  · exact blk b10_110 (Nat.le_of_not_lt c109) c110
  by_cases c111 : g < 1087
  · exact blk b10_111 (Nat.le_of_not_lt c110) c111
  by_cases c112 : g < 1094
  · exact blk b10_112 (Nat.le_of_not_lt c111) c112
  by_cases c113 : g < 1098
  · exact blk b10_113 (Nat.le_of_not_lt c112) c113
  by_cases c114 : g < 1105
  · exact blk b10_114 (Nat.le_of_not_lt c113) c114
  by_cases c115 : g < 1114
  · exact blk b10_115 (Nat.le_of_not_lt c114) c115
  by_cases c116 : g < 1124
  · exact blk b10_116 (Nat.le_of_not_lt c115) c116
  by_cases c117 : g < 1132
  · exact blk b10_117 (Nat.le_of_not_lt c116) c117
  by_cases c118 : g < 1137
  · exact blk b10_118 (Nat.le_of_not_lt c117) c118
  by_cases c119 : g < 1167
  · exact blk b10_119 (Nat.le_of_not_lt c118) c119
  by_cases c120 : g < 1179
  · exact blk b10_120 (Nat.le_of_not_lt c119) c120
  by_cases c121 : g < 1189
  · exact blk b10_121 (Nat.le_of_not_lt c120) c121
  by_cases c122 : g < 1198
  · exact blk b10_122 (Nat.le_of_not_lt c121) c122
  by_cases c123 : g < 1207
  · exact blk b10_123 (Nat.le_of_not_lt c122) c123
  by_cases c124 : g < 1213
  · exact blk b10_124 (Nat.le_of_not_lt c123) c124
  by_cases c125 : g < 1220
  · exact blk b10_125 (Nat.le_of_not_lt c124) c125
  by_cases c126 : g < 1227
  · exact blk b10_126 (Nat.le_of_not_lt c125) c126
  by_cases c127 : g < 1238
  · exact blk b10_127 (Nat.le_of_not_lt c126) c127
  by_cases c128 : g < 1246
  · exact blk b10_128 (Nat.le_of_not_lt c127) c128
  by_cases c129 : g < 1255
  · exact blk b10_129 (Nat.le_of_not_lt c128) c129
  by_cases c130 : g < 1265
  · exact blk b10_130 (Nat.le_of_not_lt c129) c130
  by_cases c131 : g < 1275
  · exact blk b10_131 (Nat.le_of_not_lt c130) c131
  by_cases c132 : g < 1282
  · exact blk b10_132 (Nat.le_of_not_lt c131) c132
  by_cases c133 : g < 1315
  · exact blk b10_133 (Nat.le_of_not_lt c132) c133
  by_cases c134 : g < 1326
  · exact blk b10_134 (Nat.le_of_not_lt c133) c134
  by_cases c135 : g < 1336
  · exact blk b10_135 (Nat.le_of_not_lt c134) c135
  by_cases c136 : g < 1346
  · exact blk b10_136 (Nat.le_of_not_lt c135) c136
  by_cases c137 : g < 1352
  · exact blk b10_137 (Nat.le_of_not_lt c136) c137
  by_cases c138 : g < 1358
  · exact blk b10_138 (Nat.le_of_not_lt c137) c138
  by_cases c139 : g < 1364
  · exact blk b10_139 (Nat.le_of_not_lt c138) c139
  by_cases c140 : g < 1370
  · exact blk b10_140 (Nat.le_of_not_lt c139) c140
  by_cases c141 : g < 1375
  · exact blk b10_141 (Nat.le_of_not_lt c140) c141
  by_cases c142 : g < 1383
  · exact blk b10_142 (Nat.le_of_not_lt c141) c142
  by_cases c143 : g < 1393
  · exact blk b10_143 (Nat.le_of_not_lt c142) c143
  by_cases c144 : g < 1401
  · exact blk b10_144 (Nat.le_of_not_lt c143) c144
  by_cases c145 : g < 1410
  · exact blk b10_145 (Nat.le_of_not_lt c144) c145
  by_cases c146 : g < 1420
  · exact blk b10_146 (Nat.le_of_not_lt c145) c146
  by_cases c147 : g < 1426
  · exact blk b10_147 (Nat.le_of_not_lt c146) c147
  by_cases c148 : g < 1456
  · exact blk b10_148 (Nat.le_of_not_lt c147) c148
  by_cases c149 : g < 1459
  · exact blk b10_149 (Nat.le_of_not_lt c148) c149
  by_cases c150 : g < 1466
  · exact blk b10_150 (Nat.le_of_not_lt c149) c150
  by_cases c151 : g < 1470
  · exact blk b10_151 (Nat.le_of_not_lt c150) c151
  by_cases c152 : g < 1473
  · exact blk b10_152 (Nat.le_of_not_lt c151) c152
  by_cases c153 : g < 1479
  · exact blk b10_153 (Nat.le_of_not_lt c152) c153
  by_cases c154 : g < 1483
  · exact blk b10_154 (Nat.le_of_not_lt c153) c154
  by_cases c155 : g < 1486
  · exact blk b10_155 (Nat.le_of_not_lt c154) c155
  by_cases c156 : g < 1491
  · exact blk b10_156 (Nat.le_of_not_lt c155) c156
  by_cases c157 : g < 1494
  · exact blk b10_157 (Nat.le_of_not_lt c156) c157
  by_cases c158 : g < 1496
  · exact blk b10_158 (Nat.le_of_not_lt c157) c158
  by_cases c159 : g < 1498
  · exact blk b10_159 (Nat.le_of_not_lt c158) c159
  by_cases c160 : g < 1501
  · exact blk b10_160 (Nat.le_of_not_lt c159) c160
  by_cases c161 : g < 1504
  · exact blk b10_161 (Nat.le_of_not_lt c160) c161
  by_cases c162 : g < 1506
  · exact blk b10_162 (Nat.le_of_not_lt c161) c162
  by_cases c163 : g < 1508
  · exact blk b10_163 (Nat.le_of_not_lt c162) c163
  by_cases c164 : g < 1510
  · exact blk b10_164 (Nat.le_of_not_lt c163) c164
  by_cases c165 : g < 1513
  · exact blk b10_165 (Nat.le_of_not_lt c164) c165
  by_cases c166 : g < 1515
  · exact blk b10_166 (Nat.le_of_not_lt c165) c166
  by_cases c167 : g < 1517
  · exact blk b10_167 (Nat.le_of_not_lt c166) c167
  by_cases c168 : g < 1519
  · exact blk b10_168 (Nat.le_of_not_lt c167) c168
  by_cases c169 : g < 1522
  · exact blk b10_169 (Nat.le_of_not_lt c168) c169
  by_cases c170 : g < 1525
  · exact blk b10_170 (Nat.le_of_not_lt c169) c170
  by_cases c171 : g < 1527
  · exact blk b10_171 (Nat.le_of_not_lt c170) c171
  by_cases c172 : g < 1529
  · exact blk b10_172 (Nat.le_of_not_lt c171) c172
  by_cases c173 : g < 1531
  · exact blk b10_173 (Nat.le_of_not_lt c172) c173
  by_cases c174 : g < 1534
  · exact blk b10_174 (Nat.le_of_not_lt c173) c174
  by_cases c175 : g < 1538
  · exact blk b10_175 (Nat.le_of_not_lt c174) c175
  by_cases c176 : g < 1541
  · exact blk b10_176 (Nat.le_of_not_lt c175) c176
  by_cases c177 : g < 1545
  · exact blk b10_177 (Nat.le_of_not_lt c176) c177
  by_cases c178 : g < 1551
  · exact blk b10_178 (Nat.le_of_not_lt c177) c178
  by_cases c179 : g < 1554
  · exact blk b10_179 (Nat.le_of_not_lt c178) c179
  by_cases c180 : g < 1558
  · exact blk b10_180 (Nat.le_of_not_lt c179) c180
  by_cases c181 : g < 1562
  · exact blk b10_181 (Nat.le_of_not_lt c180) c181
  by_cases c182 : g < 1564
  · exact blk b10_182 (Nat.le_of_not_lt c181) c182
  by_cases c183 : g < 1565
  · exact blk b10_183 (Nat.le_of_not_lt c182) c183
  by_cases c184 : g < 1566
  · exact blk b10_184 (Nat.le_of_not_lt c183) c184
  by_cases c185 : g < 1567
  · exact blk b10_185 (Nat.le_of_not_lt c184) c185
  by_cases c186 : g < 1568
  · exact blk b10_186 (Nat.le_of_not_lt c185) c186
  by_cases c187 : g < 1570
  · exact blk b10_187 (Nat.le_of_not_lt c186) c187
  by_cases c188 : g < 1571
  · exact blk (one_b (all_cat (a := 0) (k := 5) (l := 2) b10_188 b10_189)) (Nat.le_of_not_lt c187) c188
  by_cases c189 : g < 2087
  · exact blk b10_190 (Nat.le_of_not_lt c188) c189
  by_cases c190 : g < 2243
  · exact blk b10_191 (Nat.le_of_not_lt c189) c190
  by_cases c191 : g < 2375
  · exact blk b10_192 (Nat.le_of_not_lt c190) c191
  by_cases c192 : g < 2471
  · exact blk b10_193 (Nat.le_of_not_lt c191) c192
  by_cases c193 : g < 2567
  · exact blk b10_194 (Nat.le_of_not_lt c192) c193
  by_cases c194 : g < 2675
  · exact blk b10_195 (Nat.le_of_not_lt c193) c194
  by_cases c195 : g < 2783
  · exact blk b10_196 (Nat.le_of_not_lt c194) c195
  by_cases c196 : g < 2867
  · exact blk b10_197 (Nat.le_of_not_lt c195) c196
  by_cases c197 : g < 3011
  · exact blk b10_198 (Nat.le_of_not_lt c196) c197
  by_cases c198 : g < 3155
  · exact blk b10_199 (Nat.le_of_not_lt c197) c198
  by_cases c199 : g < 3239
  · exact blk b10_200 (Nat.le_of_not_lt c198) c199
  by_cases c200 : g < 3287
  · exact blk b10_201 (Nat.le_of_not_lt c199) c200
  by_cases c201 : g < 3642
  · exact blk b10_202 (Nat.le_of_not_lt c200) c201
  by_cases c202 : g < 3686
  · exact blk b10_203 (Nat.le_of_not_lt c201) c202
  by_cases c203 : g < 3762
  · exact blk b10_204 (Nat.le_of_not_lt c202) c203
  by_cases c204 : g < 3810
  · exact blk b10_205 (Nat.le_of_not_lt c203) c204
  by_cases c205 : g < 3843
  · exact blk b10_206 (Nat.le_of_not_lt c204) c205
  by_cases c206 : g < 3918
  · exact blk b10_207 (Nat.le_of_not_lt c205) c206
  by_cases c207 : g < 3966
  · exact blk b10_208 (Nat.le_of_not_lt c206) c207
  by_cases c208 : g < 4010
  · exact blk b10_209 (Nat.le_of_not_lt c207) c208
  by_cases c209 : g < 4084
  · exact blk b10_210 (Nat.le_of_not_lt c208) c209
  by_cases c210 : g < 4113
  · exact blk b10_211 (Nat.le_of_not_lt c209) c210
  by_cases c211 : g < 4144
  · exact blk b10_212 (Nat.le_of_not_lt c210) c211
  by_cases c212 : g < 4203
  · exact blk b10_213 (Nat.le_of_not_lt c211) c212
  by_cases c213 : g < 4240
  · exact blk b10_214 (Nat.le_of_not_lt c212) c213
  by_cases c214 : g < 4270
  · exact blk b10_215 (Nat.le_of_not_lt c213) c214
  by_cases c215 : g < 4303
  · exact blk b10_216 (Nat.le_of_not_lt c214) c215
  by_cases c216 : g < 4363
  · exact blk b10_217 (Nat.le_of_not_lt c215) c216
  by_cases c217 : g < 4396
  · exact blk b10_218 (Nat.le_of_not_lt c216) c217
  by_cases c218 : g < 4432
  · exact blk b10_219 (Nat.le_of_not_lt c217) c218
  by_cases c219 : g < 4492
  · exact blk b10_220 (Nat.le_of_not_lt c218) c219
  by_cases c220 : g < 4521
  · exact blk b10_221 (Nat.le_of_not_lt c219) c220
  by_cases c221 : g < 4553
  · exact blk b10_222 (Nat.le_of_not_lt c220) c221
  by_cases c222 : g < 4592
  · exact blk b10_223 (Nat.le_of_not_lt c221) c222
  by_cases c223 : g < 4666
  · exact blk b10_224 (Nat.le_of_not_lt c222) c223
  by_cases c224 : g < 4711
  · exact blk b10_225 (Nat.le_of_not_lt c223) c224
  by_cases c225 : g < 4786
  · exact blk b10_226 (Nat.le_of_not_lt c224) c225
  by_cases c226 : g < 4826
  · exact blk b10_227 (Nat.le_of_not_lt c225) c226
  by_cases c227 : g < 4866
  · exact blk b10_228 (Nat.le_of_not_lt c226) c227
  by_cases c228 : g < 4925
  · exact blk b10_229 (Nat.le_of_not_lt c227) c228
  by_cases c229 : g < 4947
  · exact blk b10_230 (Nat.le_of_not_lt c228) c229
  by_cases c230 : g < 4961
  · exact blk b10_231 (Nat.le_of_not_lt c229) c230
  by_cases c231 : g < 4974
  · exact blk b10_232 (Nat.le_of_not_lt c230) c231
  by_cases c232 : g < 4987
  · exact blk b10_233 (Nat.le_of_not_lt c231) c232
  by_cases c233 : g < 5009
  · exact blk b10_234 (Nat.le_of_not_lt c232) c233
  by_cases c234 : g < 5022
  · exact blk b10_235 (Nat.le_of_not_lt c233) c234
  by_cases c235 : g < 5389
  · exact blk b10_236 (Nat.le_of_not_lt c234) c235
  by_cases c236 : g < 5533
  · exact blk b10_237 (Nat.le_of_not_lt c235) c236
  by_cases c237 : g < 5641
  · exact blk b10_238 (Nat.le_of_not_lt c236) c237
  by_cases c238 : g < 5737
  · exact blk b10_239 (Nat.le_of_not_lt c237) c238
  by_cases c239 : g < 5845
  · exact blk b10_240 (Nat.le_of_not_lt c238) c239
  by_cases c240 : g < 5929
  · exact blk b10_241 (Nat.le_of_not_lt c239) c240
  by_cases c241 : g < 5989
  · exact blk b10_242 (Nat.le_of_not_lt c240) c241
  by_cases c242 : g < 6073
  · exact blk b10_243 (Nat.le_of_not_lt c241) c242
  by_cases c243 : g < 6133
  · exact blk b10_244 (Nat.le_of_not_lt c242) c243
  by_cases c244 : g < 6229
  · exact blk b10_245 (Nat.le_of_not_lt c243) c244
  by_cases c245 : g < 6277
  · exact blk b10_246 (Nat.le_of_not_lt c244) c245
  by_cases c246 : g < 6385
  · exact blk b10_247 (Nat.le_of_not_lt c245) c246
  by_cases c247 : g < 6505
  · exact blk b10_248 (Nat.le_of_not_lt c246) c247
  by_cases c248 : g < 6589
  · exact blk b10_249 (Nat.le_of_not_lt c247) c248
  by_cases c249 : g < 6673
  · exact blk b10_250 (Nat.le_of_not_lt c248) c249
  by_cases c250 : g < 6697
  · exact blk b10_251 (Nat.le_of_not_lt c249) c250
  by_cases c251 : g < 6733
  · exact blk b10_252 (Nat.le_of_not_lt c250) c251
  by_cases c252 : g < 7092
  · exact blk b10_253 (Nat.le_of_not_lt c251) c252
  by_cases c253 : g < 7116
  · exact blk b10_254 (Nat.le_of_not_lt c252) c253
  by_cases c254 : g < 7140
  · exact blk b10_255 (Nat.le_of_not_lt c253) c254
  by_cases c255 : g < 7176
  · exact blk b10_256 (Nat.le_of_not_lt c254) c255
  by_cases c256 : g < 7236
  · exact blk b10_257 (Nat.le_of_not_lt c255) c256
  by_cases c257 : g < 7260
  · exact blk b10_258 (Nat.le_of_not_lt c256) c257
  by_cases c258 : g < 7272
  · exact blk b10_259 (Nat.le_of_not_lt c257) c258
  by_cases c259 : g < 7284
  · exact blk b10_260 (Nat.le_of_not_lt c258) c259
  by_cases c260 : g < 7308
  · exact blk b10_261 (Nat.le_of_not_lt c259) c260
  by_cases c261 : g < 7368
  · exact blk b10_262 (Nat.le_of_not_lt c260) c261
  by_cases c262 : g < 7404
  · exact blk b10_263 (Nat.le_of_not_lt c261) c262
  by_cases c263 : g < 7428
  · exact blk b10_264 (Nat.le_of_not_lt c262) c263
  by_cases c264 : g < 7452
  · exact blk b10_265 (Nat.le_of_not_lt c263) c264
  by_cases c265 : g < 7500
  · exact blk b10_266 (Nat.le_of_not_lt c264) c265
  by_cases c266 : g < 7536
  · exact blk b10_267 (Nat.le_of_not_lt c265) c266
  by_cases c267 : g < 7548
  · exact blk b10_268 (Nat.le_of_not_lt c266) c267
  by_cases c268 : g < 7560
  · exact blk b10_269 (Nat.le_of_not_lt c267) c268
  by_cases c269 : g < 7572
  · exact blk b10_270 (Nat.le_of_not_lt c268) c269
  by_cases c270 : g < 7584
  · exact blk b10_271 (Nat.le_of_not_lt c269) c270
  by_cases c271 : g < 7596
  · exact blk b10_272 (Nat.le_of_not_lt c270) c271
  by_cases c272 : g < 7608
  · exact blk b10_273 (Nat.le_of_not_lt c271) c272
  by_cases c273 : g < 7644
  · exact blk b10_274 (Nat.le_of_not_lt c272) c273
  by_cases c274 : g < 7668
  · exact blk b10_275 (Nat.le_of_not_lt c273) c274
  by_cases c275 : g < 7692
  · exact blk b10_276 (Nat.le_of_not_lt c274) c275
  by_cases c276 : g < 7704
  · exact blk b10_277 (Nat.le_of_not_lt c275) c276
  by_cases c277 : g < 7716
  · exact blk b10_278 (Nat.le_of_not_lt c276) c277
  by_cases c278 : g < 7728
  · exact blk b10_279 (Nat.le_of_not_lt c277) c278
  by_cases c279 : g < 7740
  · exact blk b10_280 (Nat.le_of_not_lt c278) c279
  by_cases c280 : g < 7752
  · exact blk b10_281 (Nat.le_of_not_lt c279) c280
  by_cases c281 : g < 7788
  · exact blk b10_282 (Nat.le_of_not_lt c280) c281
  by_cases c282 : g < 7812
  · exact blk b10_283 (Nat.le_of_not_lt c281) c282
  by_cases c283 : g < 7824
  · exact blk b10_284 (Nat.le_of_not_lt c282) c283
  by_cases c284 : g < 7836
  · exact blk b10_285 (Nat.le_of_not_lt c283) c284
  by_cases c285 : g < 7848
  · exact blk b10_286 (Nat.le_of_not_lt c284) c285
  by_cases c286 : g < 7860
  · exact blk b10_287 (Nat.le_of_not_lt c285) c286
  by_cases c287 : g < 7884
  · exact blk b10_288 (Nat.le_of_not_lt c286) c287
  by_cases c288 : g < 7896
  · exact blk b10_289 (Nat.le_of_not_lt c287) c288
  by_cases c289 : g < 7932
  · exact blk b10_290 (Nat.le_of_not_lt c288) c289
  by_cases c290 : g < 7956
  · exact blk b10_291 (Nat.le_of_not_lt c289) c290
  by_cases c291 : g < 7968
  · exact blk b10_292 (Nat.le_of_not_lt c290) c291
  by_cases c292 : g < 7980
  · exact blk b10_293 (Nat.le_of_not_lt c291) c292
  by_cases c293 : g < 7992
  · exact blk b10_294 (Nat.le_of_not_lt c292) c293
  by_cases c294 : g < 8004
  · exact blk b10_295 (Nat.le_of_not_lt c293) c294
  by_cases c295 : g < 8028
  · exact blk b10_296 (Nat.le_of_not_lt c294) c295
  by_cases c296 : g < 8040
  · exact blk b10_297 (Nat.le_of_not_lt c295) c296
  by_cases c297 : g < 8076
  · exact blk b10_298 (Nat.le_of_not_lt c296) c297
  by_cases c298 : g < 8112
  · exact blk b10_299 (Nat.le_of_not_lt c297) c298
  by_cases c299 : g < 8124
  · exact blk b10_300 (Nat.le_of_not_lt c298) c299
  by_cases c300 : g < 8148
  · exact blk b10_301 (Nat.le_of_not_lt c299) c300
  by_cases c301 : g < 8184
  · exact blk b10_302 (Nat.le_of_not_lt c300) c301
  by_cases c302 : g < 8244
  · exact blk b10_303 (Nat.le_of_not_lt c301) c302
  by_cases c303 : g < 8268
  · exact blk b10_304 (Nat.le_of_not_lt c302) c303
  by_cases c304 : g < 8280
  · exact blk b10_305 (Nat.le_of_not_lt c303) c304
  by_cases c305 : g < 8304
  · exact blk b10_306 (Nat.le_of_not_lt c304) c305
  by_cases c306 : g < 8328
  · exact blk b10_307 (Nat.le_of_not_lt c305) c306
  by_cases c307 : g < 8376
  · exact blk b10_308 (Nat.le_of_not_lt c306) c307
  by_cases c308 : g < 8388
  · exact blk b10_309 (Nat.le_of_not_lt c307) c308
  by_cases c309 : g < 8400
  · exact blk b10_310 (Nat.le_of_not_lt c308) c309
  by_cases c310 : g < 8401
  · exact blk (one_b (all_cat (a := 0) (k := 6) (l := 1) b10_311 b10_312)) (Nat.le_of_not_lt c309) c310
  by_cases c311 : g < 8412
  · exact blk b10_313 (Nat.le_of_not_lt c310) c311
  by_cases c312 : g < 8413
  · exact blk (one_b (all_cat (a := 0) (k := 6) (l := 1) b10_314 b10_315)) (Nat.le_of_not_lt c311) c312
  by_cases c313 : g < 8424
  · exact blk b10_316 (Nat.le_of_not_lt c312) c313
  by_cases c314 : g < 8425
  · exact blk (one_b (all_cat (a := 0) (k := 6) (l := 1) b10_317 b10_318)) (Nat.le_of_not_lt c313) c314
  by_cases c315 : g < 8436
  · exact blk b10_319 (Nat.le_of_not_lt c314) c315
  by_cases c316 : g < 8437
  · exact blk (one_b (all_cat (a := 0) (k := 6) (l := 1) b10_320 b10_321)) (Nat.le_of_not_lt c315) c316
  by_cases c317 : g < 8460
  · exact blk b10_322 (Nat.le_of_not_lt c316) c317
  by_cases c318 : g < 8472
  · exact blk b10_323 (Nat.le_of_not_lt c317) c318
  by_cases c319 : g < 8473
  · exact blk (one_b (all_cat (a := 0) (k := 5) (l := 2) b10_324 b10_325)) (Nat.le_of_not_lt c318) c319
  by_cases c320 : g < 12523
  · exact blk b10_326 (Nat.le_of_not_lt c319) c320
  by_cases c321 : g < 12670
  · exact blk b10_327 (Nat.le_of_not_lt c320) c321
  by_cases c322 : g < 12814
  · exact blk b10_328 (Nat.le_of_not_lt c321) c322
  by_cases c323 : g < 12956
  · exact blk b10_329 (Nat.le_of_not_lt c322) c323
  by_cases c324 : g < 13098
  · exact blk b10_330 (Nat.le_of_not_lt c323) c324
  by_cases c325 : g < 13240
  · exact blk b10_331 (Nat.le_of_not_lt c324) c325
  by_cases c326 : g < 13383
  · exact blk b10_332 (Nat.le_of_not_lt c325) c326
  by_cases c327 : g < 13530
  · exact blk b10_333 (Nat.le_of_not_lt c326) c327
  by_cases c328 : g < 13672
  · exact blk b10_334 (Nat.le_of_not_lt c327) c328
  by_cases c329 : g < 13675
  · exact blk b10_335 (Nat.le_of_not_lt c328) c329
  by_cases c330 : g < 13678
  · exact blk b10_336 (Nat.le_of_not_lt c329) c330
  by_cases c331 : g < 14831
  · exact blk b10_337 (Nat.le_of_not_lt c330) c331
  by_cases c332 : g < 16119
  · exact blk b10_338 (Nat.le_of_not_lt c331) c332
  by_cases c333 : g < 16557
  · exact blk b10_339 (Nat.le_of_not_lt c332) c333
  by_cases c334 : g < 17129
  · exact blk b10_340 (Nat.le_of_not_lt c333) c334
  by_cases c335 : g < 18421
  · exact blk b10_341 (Nat.le_of_not_lt c334) c335
  by_cases c336 : g < 19716
  · exact blk b10_342 (Nat.le_of_not_lt c335) c336
  by_cases c337 : g < 20004
  · exact blk b10_343 (Nat.le_of_not_lt c336) c337
  by_cases c338 : g < 20292
  · exact blk b10_344 (Nat.le_of_not_lt c337) c338
  by_cases c339 : g < 20580
  · exact blk b10_345 (Nat.le_of_not_lt c338) c339
  by_cases c340 : g < 24379
  · exact blk b10_346 (Nat.le_of_not_lt c339) c340
  by_cases c341 : g < 24415
  · exact blk b10_347 (Nat.le_of_not_lt c340) c341
  by_cases c342 : g < 24460
  · exact blk b10_348 (Nat.le_of_not_lt c341) c342
  by_cases c343 : g < 24533
  · exact blk b10_349 (Nat.le_of_not_lt c342) c343
  by_cases c344 : g < 24559
  · exact blk b10_350 (Nat.le_of_not_lt c343) c344
  by_cases c345 : g < 24586
  · exact blk b10_351 (Nat.le_of_not_lt c344) c345
  by_cases c346 : g < 24657
  · exact blk b10_352 (Nat.le_of_not_lt c345) c346
  by_cases c347 : g < 24697
  · exact blk b10_353 (Nat.le_of_not_lt c346) c347
  by_cases c348 : g < 24723
  · exact blk b10_354 (Nat.le_of_not_lt c347) c348
  by_cases c349 : g < 24798
  · exact blk b10_355 (Nat.le_of_not_lt c348) c349
  by_cases c350 : g < 24826
  · exact blk b10_356 (Nat.le_of_not_lt c349) c350
  by_cases c351 : g < 24850
  · exact blk b10_357 (Nat.le_of_not_lt c350) c351
  by_cases c352 : g < 24871
  · exact blk b10_358 (Nat.le_of_not_lt c351) c352
  by_cases c353 : g < 24895
  · exact blk b10_359 (Nat.le_of_not_lt c352) c353
  by_cases c354 : g < 24957
  · exact blk b10_360 (Nat.le_of_not_lt c353) c354
  by_cases c355 : g < 24982
  · exact blk b10_361 (Nat.le_of_not_lt c354) c355
  by_cases c356 : g < 25006
  · exact blk b10_362 (Nat.le_of_not_lt c355) c356
  by_cases c357 : g < 25030
  · exact blk b10_363 (Nat.le_of_not_lt c356) c357
  by_cases c358 : g < 25089
  · exact blk b10_364 (Nat.le_of_not_lt c357) c358
  by_cases c359 : g < 25114
  · exact blk b10_365 (Nat.le_of_not_lt c358) c359
  by_cases c360 : g < 25137
  · exact blk b10_366 (Nat.le_of_not_lt c359) c360
  by_cases c361 : g < 25166
  · exact blk b10_367 (Nat.le_of_not_lt c360) c361
  by_cases c362 : g < 25225
  · exact blk b10_368 (Nat.le_of_not_lt c361) c362
  by_cases c363 : g < 25249
  · exact blk b10_369 (Nat.le_of_not_lt c362) c363
  by_cases c364 : g < 25268
  · exact blk b10_370 (Nat.le_of_not_lt c363) c364
  by_cases c365 : g < 25291
  · exact blk b10_371 (Nat.le_of_not_lt c364) c365
  by_cases c366 : g < 25324
  · exact blk b10_372 (Nat.le_of_not_lt c365) c366
  by_cases c367 : g < 25394
  · exact blk b10_373 (Nat.le_of_not_lt c366) c367
  by_cases c368 : g < 25420
  · exact blk b10_374 (Nat.le_of_not_lt c367) c368
  by_cases c369 : g < 25457
  · exact blk b10_375 (Nat.le_of_not_lt c368) c369
  by_cases c370 : g < 25530
  · exact blk b10_376 (Nat.le_of_not_lt c369) c370
  by_cases c371 : g < 25556
  · exact blk b10_377 (Nat.le_of_not_lt c370) c371
  by_cases c372 : g < 25582
  · exact blk b10_378 (Nat.le_of_not_lt c371) c372
  by_cases c373 : g < 25616
  · exact blk b10_379 (Nat.le_of_not_lt c372) c373
  by_cases c374 : g < 25673
  · exact blk b10_380 (Nat.le_of_not_lt c373) c374
  by_cases c375 : g < 25687
  · exact blk b10_381 (Nat.le_of_not_lt c374) c375
  by_cases c376 : g < 25698
  · exact blk b10_382 (Nat.le_of_not_lt c375) c376
  by_cases c377 : g < 25709
  · exact blk b10_383 (Nat.le_of_not_lt c376) c377
  by_cases c378 : g < 25720
  · exact blk b10_384 (Nat.le_of_not_lt c377) c378
  by_cases c379 : g < 25732
  · exact blk b10_385 (Nat.le_of_not_lt c378) c379
  by_cases c380 : g < 25747
  · exact blk b10_386 (Nat.le_of_not_lt c379) c380
  by_cases c381 : g < 25762
  · exact blk b10_387 (Nat.le_of_not_lt c380) c381
  by_cases c382 : g < 26555
  · exact blk b10_388 (Nat.le_of_not_lt c381) c382
  by_cases c383 : g < 26855
  · exact blk b10_389 (Nat.le_of_not_lt c382) c383
  by_cases c384 : g < 27203
  · exact blk b10_390 (Nat.le_of_not_lt c383) c384
  by_cases c385 : g < 27491
  · exact blk b10_391 (Nat.le_of_not_lt c384) c385
  by_cases c386 : g < 27989
  · exact blk b10_392 (Nat.le_of_not_lt c385) c386
  by_cases c387 : g < 28135
  · exact blk b10_393 (Nat.le_of_not_lt c386) c387
  by_cases c388 : g < 28289
  · exact blk b10_394 (Nat.le_of_not_lt c387) c388
  by_cases c389 : g < 28410
  · exact blk b10_395 (Nat.le_of_not_lt c388) c389
  by_cases c390 : g < 28498
  · exact blk b10_396 (Nat.le_of_not_lt c389) c390
  by_cases c391 : g < 28627
  · exact blk b10_397 (Nat.le_of_not_lt c390) c391
  by_cases c392 : g < 28746
  · exact blk b10_398 (Nat.le_of_not_lt c391) c392
  by_cases c393 : g < 28900
  · exact blk b10_399 (Nat.le_of_not_lt c392) c393
  by_cases c394 : g < 29046
  · exact blk b10_400 (Nat.le_of_not_lt c393) c394
  by_cases c395 : g < 29152
  · exact blk b10_401 (Nat.le_of_not_lt c394) c395
  by_cases c396 : g < 29194
  · exact blk b10_402 (Nat.le_of_not_lt c395) c396
  by_cases c397 : g < 29833
  · exact blk b10_403 (Nat.le_of_not_lt c396) c397
  by_cases c398 : g < 30181
  · exact blk b10_404 (Nat.le_of_not_lt c397) c398
  by_cases c399 : g < 30481
  · exact blk b10_405 (Nat.le_of_not_lt c398) c399
  by_cases c400 : g < 30877
  · exact blk b10_406 (Nat.le_of_not_lt c399) c400
  by_cases c401 : g < 31344
  · exact blk b10_407 (Nat.le_of_not_lt c400) c401
  by_cases c402 : g < 31500
  · exact blk b10_408 (Nat.le_of_not_lt c401) c402
  by_cases c403 : g < 31656
  · exact blk b10_409 (Nat.le_of_not_lt c402) c403
  by_cases c404 : g < 31776
  · exact blk b10_410 (Nat.le_of_not_lt c403) c404
  by_cases c405 : g < 31884
  · exact blk b10_411 (Nat.le_of_not_lt c404) c405
  by_cases c406 : g < 31992
  · exact blk b10_412 (Nat.le_of_not_lt c405) c406
  by_cases c407 : g < 32064
  · exact blk b10_413 (Nat.le_of_not_lt c406) c407
  by_cases c408 : g < 32172
  · exact blk b10_414 (Nat.le_of_not_lt c407) c408
  by_cases c409 : g < 32304
  · exact blk b10_415 (Nat.le_of_not_lt c408) c409
  by_cases c410 : g < 32448
  · exact blk b10_416 (Nat.le_of_not_lt c409) c410
  by_cases c411 : g < 32580
  · exact blk b10_417 (Nat.le_of_not_lt c410) c411
  by_cases c412 : g < 32616
  · exact blk b10_418 (Nat.le_of_not_lt c411) c412
  by_cases c413 : g < 32664
  · exact blk b10_419 (Nat.le_of_not_lt c412) c413
  by_cases c414 : g < 36453
  · exact blk b10_420 (Nat.le_of_not_lt c413) c414
  by_cases c415 : g < 36595
  · exact blk b10_421 (Nat.le_of_not_lt c414) c415
  by_cases c416 : g < 36737
  · exact blk b10_422 (Nat.le_of_not_lt c415) c416
  by_cases c417 : g < 36878
  · exact blk b10_423 (Nat.le_of_not_lt c416) c417
  by_cases c418 : g < 36883
  · exact blk b10_424 (Nat.le_of_not_lt c417) c418
  by_cases c419 : g < 36886
  · exact blk b10_425 (Nat.le_of_not_lt c418) c419
  by_cases c420 : g < 37025
  · exact blk b10_426 (Nat.le_of_not_lt c419) c420
  by_cases c421 : g < 37030
  · exact blk b10_427 (Nat.le_of_not_lt c420) c421
  by_cases c422 : g < 37168
  · exact blk b10_428 (Nat.le_of_not_lt c421) c422
  by_cases c423 : g < 37173
  · exact blk b10_429 (Nat.le_of_not_lt c422) c423
  by_cases c424 : g < 37311
  · exact blk b10_430 (Nat.le_of_not_lt c423) c424
  by_cases c425 : g < 37315
  · exact blk b10_431 (Nat.le_of_not_lt c424) c425
  by_cases c426 : g < 37455
  · exact blk b10_432 (Nat.le_of_not_lt c425) c426
  by_cases c427 : g < 37462
  · exact blk b10_433 (Nat.le_of_not_lt c426) c427
  by_cases c428 : g < 37602
  · exact blk b10_434 (Nat.le_of_not_lt c427) c428
  by_cases c429 : g < 37743
  · exact blk b10_435 (Nat.le_of_not_lt c428) c429
  by_cases c430 : g < 37746
  · exact blk b10_436 (Nat.le_of_not_lt c429) c430
  by_cases c431 : g < 37749
  · exact blk b10_437 (Nat.le_of_not_lt c430) c431
  by_cases c432 : g < 38759
  · exact blk b10_438 (Nat.le_of_not_lt c431) c432
  by_cases c433 : g < 40049
  · exact blk b10_439 (Nat.le_of_not_lt c432) c433
  by_cases c434 : g < 40481
  · exact blk b10_440 (Nat.le_of_not_lt c433) c434
  by_cases c435 : g < 40773
  · exact blk b10_441 (Nat.le_of_not_lt c434) c435
  by_cases c436 : g < 41203
  · exact blk b10_442 (Nat.le_of_not_lt c435) c436
  by_cases c437 : g < 42349
  · exact blk b10_443 (Nat.le_of_not_lt c436) c437
  by_cases c438 : g < 43500
  · exact blk b10_444 (Nat.le_of_not_lt c437) c438
  by_cases c439 : g < 43788
  · exact blk b10_445 (Nat.le_of_not_lt c438) c439
  by_cases c440 : g < 43932
  · exact blk b10_446 (Nat.le_of_not_lt c439) c440
  by_cases c441 : g < 44076
  · exact blk b10_447 (Nat.le_of_not_lt c440) c441
  by_cases c442 : g < 44220
  · exact blk b10_448 (Nat.le_of_not_lt c441) c442
  by_cases c443 : g < 44508
  · exact blk b10_449 (Nat.le_of_not_lt c442) c443
  by_cases c444 : g < 54508
  · exact blk b10_450 (Nat.le_of_not_lt c443) c444
  by_cases c445 : g < 57312
  · exact blk b10_451 (Nat.le_of_not_lt c444) c445
  by_cases c446 : g < 57456
  · exact blk b10_452 (Nat.le_of_not_lt c445) c446
  by_cases c447 : g < 57600
  · exact blk b10_453 (Nat.le_of_not_lt c446) c447
  by_cases c448 : g < 57601
  · exact blk (one_b (all_cat (a := 0) (k := 1) (l := 6) b10_454 b10_455)) (Nat.le_of_not_lt c447) c448
  by_cases c449 : g < 57744
  · exact blk b10_456 (Nat.le_of_not_lt c448) c449
  by_cases c450 : g < 57745
  · exact blk (one_b (all_cat (a := 0) (k := 1) (l := 6) b10_457 b10_458)) (Nat.le_of_not_lt c449) c450
  by_cases c451 : g < 57888
  · exact blk b10_459 (Nat.le_of_not_lt c450) c451
  by_cases c452 : g < 57889
  · exact blk (one_b (all_cat (a := 0) (k := 1) (l := 6) b10_460 b10_461)) (Nat.le_of_not_lt c451) c452
  by_cases c453 : g < 58032
  · exact blk b10_462 (Nat.le_of_not_lt c452) c453
  by_cases c454 : g < 58033
  · exact blk (one_b (all_cat (a := 0) (k := 1) (l := 6) b10_463 b10_464)) (Nat.le_of_not_lt c453) c454
  by_cases c455 : g < 58320
  · exact blk b10_465 (Nat.le_of_not_lt c454) c455
  by_cases c456 : g < 58464
  · exact blk b10_466 (Nat.le_of_not_lt c455) c456
  by_cases c457 : g < 58465
  · exact blk (one_b (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) b10_467 b10_468) b10_469)) (Nat.le_of_not_lt c456) c457
  by_cases c458 : g < 59040
  · exact blk b10_470 (Nat.le_of_not_lt c457) c458
  by_cases c459 : g < 59184
  · exact blk b10_471 (Nat.le_of_not_lt c458) c459
  by_cases c460 : g < 59328
  · exact blk b10_472 (Nat.le_of_not_lt c459) c460
  by_cases c461 : g < 59329
  · exact blk (one_b (all_cat (a := 0) (k := 1) (l := 6) b10_473 b10_474)) (Nat.le_of_not_lt c460) c461
  by_cases c462 : g < 59472
  · exact blk b10_475 (Nat.le_of_not_lt c461) c462
  by_cases c463 : g < 59473
  · exact blk (one_b (all_cat (a := 0) (k := 1) (l := 6) b10_476 b10_477)) (Nat.le_of_not_lt c462) c463
  by_cases c464 : g < 59616
  · exact blk b10_478 (Nat.le_of_not_lt c463) c464
  by_cases c465 : g < 59617
  · exact blk (one_b (all_cat (a := 0) (k := 1) (l := 6) b10_479 b10_480)) (Nat.le_of_not_lt c464) c465
  by_cases c466 : g < 59760
  · exact blk b10_481 (Nat.le_of_not_lt c465) c466
  by_cases c467 : g < 59761
  · exact blk (one_b (all_cat (a := 0) (k := 1) (l := 6) b10_482 b10_483)) (Nat.le_of_not_lt c466) c467
  by_cases c468 : g < 60048
  · exact blk b10_484 (Nat.le_of_not_lt c467) c468
  by_cases c469 : g < 60192
  · exact blk b10_485 (Nat.le_of_not_lt c468) c469
  by_cases c470 : g < 60193
  · exact blk (one_b (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) b10_486 b10_487) b10_488)) (Nat.le_of_not_lt c469) c470
  by_cases c471 : g < 70193
  · exact blk b10_489 (Nat.le_of_not_lt c470) c471
  by_cases c472 : g < 80193
  · exact blk b10_490 (Nat.le_of_not_lt c471) c472
  by_cases c473 : g < 86285
  · exact blk b10_491 (Nat.le_of_not_lt c472) c473
  by_cases c474 : g < 86297
  · exact blk b10_492 (Nat.le_of_not_lt c473) c474
  by_cases c475 : g < 86309
  · exact blk b10_493 (Nat.le_of_not_lt c474) c475
  by_cases c476 : g < 86314
  · exact blk b10_494 (Nat.le_of_not_lt c475) c476
  by_cases c477 : g < 86323
  · exact blk b10_495 (Nat.le_of_not_lt c476) c477
  by_cases c478 : g < 86331
  · exact blk b10_496 (Nat.le_of_not_lt c477) c478
  by_cases c479 : g < 86338
  · exact blk b10_497 (Nat.le_of_not_lt c478) c479
  by_cases c480 : g < 86346
  · exact blk b10_498 (Nat.le_of_not_lt c479) c480
  by_cases c481 : g < 86356
  · exact blk b10_499 (Nat.le_of_not_lt c480) c481
  by_cases c482 : g < 86368
  · exact blk b10_500 (Nat.le_of_not_lt c481) c482
  by_cases c483 : g < 86379
  · exact blk b10_501 (Nat.le_of_not_lt c482) c483
  by_cases c484 : g < 86383
  · exact blk b10_502 (Nat.le_of_not_lt c483) c484
  by_cases c485 : g < 88031
  · exact blk b10_503 (Nat.le_of_not_lt c484) c485
  by_cases c486 : g < 89745
  · exact blk b10_504 (Nat.le_of_not_lt c485) c486
  by_cases c487 : g < 89791
  · exact blk b10_505 (Nat.le_of_not_lt c486) c487
  by_cases c488 : g < 89838
  · exact blk b10_506 (Nat.le_of_not_lt c487) c488
  by_cases c489 : g < 91549
  · exact blk b10_507 (Nat.le_of_not_lt c488) c489
  by_cases c490 : g < 93216
  · exact blk b10_508 (Nat.le_of_not_lt c489) c490
  by_cases c491 : g < 93240
  · exact blk b10_509 (Nat.le_of_not_lt c490) c491
  by_cases c492 : g < 93264
  · exact blk b10_510 (Nat.le_of_not_lt c491) c492
  by_cases c493 : g < 98485
  · exact blk b10_511 (Nat.le_of_not_lt c492) c493
  by_cases c494 : g < 98494
  · exact blk b10_512 (Nat.le_of_not_lt c493) c494
  by_cases c495 : g < 108494
  · exact blk b10_513 (Nat.le_of_not_lt c494) c495
  by_cases c496 : g < 110504
  · exact blk b10_514 (Nat.le_of_not_lt c495) c496
  by_cases c497 : g < 110526
  · exact blk b10_515 (Nat.le_of_not_lt c496) c497
  by_cases c498 : g < 110550
  · exact blk b10_516 (Nat.le_of_not_lt c497) c498
  by_cases c499 : g < 112247
  · exact blk b10_517 (Nat.le_of_not_lt c498) c499
  by_cases c500 : g < 113998
  · exact blk b10_518 (Nat.le_of_not_lt c499) c500
  by_cases c501 : g < 117420
  · exact blk b10_519 (Nat.le_of_not_lt c500) c501
  by_cases c502 : g < 122560
  · exact blk b10_520 (Nat.le_of_not_lt c501) c502
  by_cases c503 : g < 126018
  · exact blk b10_521 (Nat.le_of_not_lt c502) c503
  by_cases c504 : g < 136018
  · exact blk b10_522 (Nat.le_of_not_lt c503) c504
  by_cases c505 : g < 145008
  · exact blk b10_523 (Nat.le_of_not_lt c504) c505
  by_cases c506 : g < 155008
  · exact blk b10_524 (Nat.le_of_not_lt c505) c506
  by_cases c507 : g < 165008
  · exact blk b10_525 (Nat.le_of_not_lt c506) c507
  by_cases c508 : g < 169688
  · exact blk b10_526 (Nat.le_of_not_lt c507) c508
  by_cases c509 : g < 169717
  · exact blk b10_527 (Nat.le_of_not_lt c508) c509
  by_cases c510 : g < 169750
  · exact blk b10_528 (Nat.le_of_not_lt c509) c510
  by_cases c511 : g < 169818
  · exact blk b10_529 (Nat.le_of_not_lt c510) c511
  by_cases c512 : g < 169857
  · exact blk b10_530 (Nat.le_of_not_lt c511) c512
  by_cases c513 : g < 169892
  · exact blk b10_531 (Nat.le_of_not_lt c512) c513
  by_cases c514 : g < 169957
  · exact blk b10_532 (Nat.le_of_not_lt c513) c514
  by_cases c515 : g < 169988
  · exact blk b10_533 (Nat.le_of_not_lt c514) c515
  by_cases c516 : g < 170012
  · exact blk b10_534 (Nat.le_of_not_lt c515) c516
  by_cases c517 : g < 170037
  · exact blk b10_535 (Nat.le_of_not_lt c516) c517
  by_cases c518 : g < 170089
  · exact blk b10_536 (Nat.le_of_not_lt c517) c518
  by_cases c519 : g < 170121
  · exact blk b10_537 (Nat.le_of_not_lt c518) c519
  by_cases c520 : g < 170146
  · exact blk b10_538 (Nat.le_of_not_lt c519) c520
  by_cases c521 : g < 170174
  · exact blk b10_539 (Nat.le_of_not_lt c520) c521
  by_cases c522 : g < 170222
  · exact blk b10_540 (Nat.le_of_not_lt c521) c522
  by_cases c523 : g < 170252
  · exact blk b10_541 (Nat.le_of_not_lt c522) c523
  by_cases c524 : g < 170278
  · exact blk b10_542 (Nat.le_of_not_lt c523) c524
  by_cases c525 : g < 170302
  · exact blk b10_543 (Nat.le_of_not_lt c524) c525
  by_cases c526 : g < 170334
  · exact blk b10_544 (Nat.le_of_not_lt c525) c526
  by_cases c527 : g < 170386
  · exact blk b10_545 (Nat.le_of_not_lt c526) c527
  by_cases c528 : g < 170410
  · exact blk b10_546 (Nat.le_of_not_lt c527) c528
  by_cases c529 : g < 170434
  · exact blk b10_547 (Nat.le_of_not_lt c528) c529
  by_cases c530 : g < 170467
  · exact blk b10_548 (Nat.le_of_not_lt c529) c530
  by_cases c531 : g < 170526
  · exact blk b10_549 (Nat.le_of_not_lt c530) c531
  by_cases c532 : g < 170562
  · exact blk b10_550 (Nat.le_of_not_lt c531) c532
  by_cases c533 : g < 170602
  · exact blk b10_551 (Nat.le_of_not_lt c532) c533
  by_cases c534 : g < 170669
  · exact blk b10_552 (Nat.le_of_not_lt c533) c534
  by_cases c535 : g < 170703
  · exact blk b10_553 (Nat.le_of_not_lt c534) c535
  by_cases c536 : g < 170732
  · exact blk b10_554 (Nat.le_of_not_lt c535) c536
  by_cases c537 : g < 170770
  · exact blk b10_555 (Nat.le_of_not_lt c536) c537
  by_cases c538 : g < 170836
  · exact blk b10_556 (Nat.le_of_not_lt c537) c538
  by_cases c539 : g < 170860
  · exact blk b10_557 (Nat.le_of_not_lt c538) c539
  by_cases c540 : g < 170887
  · exact blk b10_558 (Nat.le_of_not_lt c539) c540
  by_cases c541 : g < 171479
  · exact blk b10_559 (Nat.le_of_not_lt c540) c541
  by_cases c542 : g < 171983
  · exact blk b10_560 (Nat.le_of_not_lt c541) c542
  by_cases c543 : g < 172487
  · exact blk b10_561 (Nat.le_of_not_lt c542) c543
  by_cases c544 : g < 173253
  · exact blk b10_562 (Nat.le_of_not_lt c543) c544
  by_cases c545 : g < 173457
  · exact blk b10_563 (Nat.le_of_not_lt c544) c545
  by_cases c546 : g < 173620
  · exact blk b10_564 (Nat.le_of_not_lt c545) c546
  by_cases c547 : g < 173786
  · exact blk b10_565 (Nat.le_of_not_lt c546) c547
  by_cases c548 : g < 173984
  · exact blk b10_566 (Nat.le_of_not_lt c547) c548
  by_cases c549 : g < 174187
  · exact blk b10_567 (Nat.le_of_not_lt c548) c549
  by_cases c550 : g < 174841
  · exact blk b10_568 (Nat.le_of_not_lt c549) c550
  by_cases c551 : g < 175273
  · exact blk b10_569 (Nat.le_of_not_lt c550) c551
  by_cases c552 : g < 175597
  · exact blk b10_570 (Nat.le_of_not_lt c551) c552
  by_cases c553 : g < 176053
  · exact blk b10_571 (Nat.le_of_not_lt c552) c553
  by_cases c554 : g < 176664
  · exact blk b10_572 (Nat.le_of_not_lt c553) c554
  by_cases c555 : g < 176844
  · exact blk b10_573 (Nat.le_of_not_lt c554) c555
  by_cases c556 : g < 176940
  · exact blk b10_574 (Nat.le_of_not_lt c555) c556
  by_cases c557 : g < 177048
  · exact blk b10_575 (Nat.le_of_not_lt c556) c557
  by_cases c558 : g < 177156
  · exact blk b10_576 (Nat.le_of_not_lt c557) c558
  by_cases c559 : g < 177240
  · exact blk b10_577 (Nat.le_of_not_lt c558) c559
  by_cases c560 : g < 177336
  · exact blk b10_578 (Nat.le_of_not_lt c559) c560
  by_cases c561 : g < 177468
  · exact blk b10_579 (Nat.le_of_not_lt c560) c561
  by_cases c562 : g < 177624
  · exact blk b10_580 (Nat.le_of_not_lt c561) c562
  by_cases c563 : g < 177768
  · exact blk b10_581 (Nat.le_of_not_lt c562) c563
  by_cases c564 : g < 182014
  · exact blk b10_582 (Nat.le_of_not_lt c563) c564
  by_cases c565 : g < 182442
  · exact blk b10_583 (Nat.le_of_not_lt c564) c565
  by_cases c566 : g < 182875
  · exact blk b10_584 (Nat.le_of_not_lt c565) c566
  by_cases c567 : g < 185894
  · exact blk b10_585 (Nat.le_of_not_lt c566) c567
  by_cases c568 : g < 189204
  · exact blk b10_586 (Nat.le_of_not_lt c567) c568
  by_cases c569 : g < 193889
  · exact blk b10_587 (Nat.le_of_not_lt c568) c569
  by_cases c570 : g < 194018
  · exact blk b10_588 (Nat.le_of_not_lt c569) c570
  by_cases c571 : g < 194161
  · exact blk b10_589 (Nat.le_of_not_lt c570) c571
  by_cases c572 : g < 194229
  · exact blk b10_590 (Nat.le_of_not_lt c571) c572
  by_cases c573 : g < 194342
  · exact blk b10_591 (Nat.le_of_not_lt c572) c573
  by_cases c574 : g < 194452
  · exact blk b10_592 (Nat.le_of_not_lt c573) c574
  by_cases c575 : g < 194527
  · exact blk b10_593 (Nat.le_of_not_lt c574) c575
  by_cases c576 : g < 194632
  · exact blk b10_594 (Nat.le_of_not_lt c575) c576
  by_cases c577 : g < 194758
  · exact blk b10_595 (Nat.le_of_not_lt c576) c577
  by_cases c578 : g < 194898
  · exact blk b10_596 (Nat.le_of_not_lt c577) c578
  by_cases c579 : g < 195030
  · exact blk b10_597 (Nat.le_of_not_lt c578) c579
  by_cases c580 : g < 195599
  · exact blk b10_598 (Nat.le_of_not_lt c579) c580
  by_cases c581 : g < 196763
  · exact blk b10_599 (Nat.le_of_not_lt c580) c581
  by_cases c582 : g < 197674
  · exact blk b10_600 (Nat.le_of_not_lt c581) c582
  by_cases c583 : g < 198054
  · exact blk b10_601 (Nat.le_of_not_lt c582) c583
  by_cases c584 : g < 198490
  · exact blk b10_602 (Nat.le_of_not_lt c583) c584
  by_cases c585 : g < 199825
  · exact blk b10_603 (Nat.le_of_not_lt c584) c585
  by_cases c586 : g < 201072
  · exact blk b10_604 (Nat.le_of_not_lt c585) c586
  by_cases c587 : g < 201372
  · exact blk b10_605 (Nat.le_of_not_lt c586) c587
  by_cases c588 : g < 201720
  · exact blk b10_606 (Nat.le_of_not_lt c587) c588
  by_cases c589 : g < 206078
  · exact blk b10_607 (Nat.le_of_not_lt c588) c589
  by_cases c590 : g < 206371
  · exact blk b10_608 (Nat.le_of_not_lt c589) c590
  by_cases c591 : g < 206659
  · exact blk b10_609 (Nat.le_of_not_lt c590) c591
  by_cases c592 : g < 207091
  · exact blk b10_610 (Nat.le_of_not_lt c591) c592
  by_cases c593 : g < 210405
  · exact blk b10_611 (Nat.le_of_not_lt c592) c593
  by_cases c594 : g < 213564
  · exact blk b10_612 (Nat.le_of_not_lt c593) c594
  by_cases c595 : g < 223564
  · exact blk b10_613 (Nat.le_of_not_lt c594) c595
  by_cases c596 : g < 227088
  · exact blk b10_614 (Nat.le_of_not_lt c595) c596
  by_cases c597 : g < 227376
  · exact blk b10_615 (Nat.le_of_not_lt c596) c597
  by_cases c598 : g < 228384
  · exact blk b10_616 (Nat.le_of_not_lt c597) c598
  by_cases c599 : g < 228816
  · exact blk b10_617 (Nat.le_of_not_lt c598) c599
  by_cases c600 : g < 229104
  · exact blk b10_618 (Nat.le_of_not_lt c599) c600
  by_cases c601 : g < 239104
  · exact blk b10_619 (Nat.le_of_not_lt c600) c601
  by_cases c602 : g < 249104
  · exact blk b10_620 (Nat.le_of_not_lt c601) c602
  by_cases c603 : g < 254182
  · exact blk b10_621 (Nat.le_of_not_lt c602) c603
  by_cases c604 : g < 254191
  · exact blk b10_622 (Nat.le_of_not_lt c603) c604
  by_cases c605 : g < 254201
  · exact blk b10_623 (Nat.le_of_not_lt c604) c605
  by_cases c606 : g < 254210
  · exact blk b10_624 (Nat.le_of_not_lt c605) c606
  by_cases c607 : g < 254215
  · exact blk b10_625 (Nat.le_of_not_lt c606) c607
  by_cases c608 : g < 254218
  · exact blk b10_626 (Nat.le_of_not_lt c607) c608
  by_cases c609 : g < 254225
  · exact blk b10_627 (Nat.le_of_not_lt c608) c609
  by_cases c610 : g < 254230
  · exact blk b10_628 (Nat.le_of_not_lt c609) c610
  by_cases c611 : g < 254236
  · exact blk b10_629 (Nat.le_of_not_lt c610) c611
  by_cases c612 : g < 254241
  · exact blk b10_630 (Nat.le_of_not_lt c611) c612
  by_cases c613 : g < 254247
  · exact blk b10_631 (Nat.le_of_not_lt c612) c613
  by_cases c614 : g < 254251
  · exact blk b10_632 (Nat.le_of_not_lt c613) c614
  by_cases c615 : g < 254259
  · exact blk b10_633 (Nat.le_of_not_lt c614) c615
  by_cases c616 : g < 254266
  · exact blk b10_634 (Nat.le_of_not_lt c615) c616
  by_cases c617 : g < 254274
  · exact blk b10_635 (Nat.le_of_not_lt c616) c617
  by_cases c618 : g < 254284
  · exact blk b10_636 (Nat.le_of_not_lt c617) c618
  by_cases c619 : g < 254290
  · exact blk b10_637 (Nat.le_of_not_lt c618) c619
  by_cases c620 : g < 255983
  · exact blk b10_638 (Nat.le_of_not_lt c619) c620
  by_cases c621 : g < 257659
  · exact blk b10_639 (Nat.le_of_not_lt c620) c621
  by_cases c622 : g < 257692
  · exact blk b10_640 (Nat.le_of_not_lt c621) c622
  by_cases c623 : g < 257728
  · exact blk b10_641 (Nat.le_of_not_lt c622) c623
  by_cases c624 : g < 259405
  · exact blk b10_642 (Nat.le_of_not_lt c623) c624
  by_cases c625 : g < 261084
  · exact blk b10_643 (Nat.le_of_not_lt c624) c625
  by_cases c626 : g < 261120
  · exact blk b10_644 (Nat.le_of_not_lt c625) c626
  by_cases c627 : g < 261132
  · exact blk b10_645 (Nat.le_of_not_lt c626) c627
  by_cases c628 : g < 261144
  · exact blk b10_646 (Nat.le_of_not_lt c627) c628
  by_cases c629 : g < 261156
  · exact blk b10_647 (Nat.le_of_not_lt c628) c629
  by_cases c630 : g < 261180
  · exact blk b10_648 (Nat.le_of_not_lt c629) c630
  by_cases c631 : g < 266393
  · exact blk b10_649 (Nat.le_of_not_lt c630) c631
  by_cases c632 : g < 273300
  · exact blk b10_650 (Nat.le_of_not_lt c631) c632
  by_cases c633 : g < 278404
  · exact blk b10_651 (Nat.le_of_not_lt c632) c633
  by_cases c634 : g < 278426
  · exact blk b10_652 (Nat.le_of_not_lt c633) c634
  by_cases c635 : g < 278446
  · exact blk b10_653 (Nat.le_of_not_lt c634) c635
  by_cases c636 : g < 278478
  · exact blk b10_654 (Nat.le_of_not_lt c635) c636
  by_cases c637 : g < 281877
  · exact blk b10_655 (Nat.le_of_not_lt c636) c637
  by_cases c638 : g < 285288
  · exact blk b10_656 (Nat.le_of_not_lt c637) c638
  by_cases c639 : g < 285384
  · exact blk b10_657 (Nat.le_of_not_lt c638) c639
  by_cases c640 : g < 290467
  · exact blk b10_658 (Nat.le_of_not_lt c639) c640
  by_cases c641 : g < 295645
  · exact blk b10_659 (Nat.le_of_not_lt c640) c641
  by_cases c642 : g < 305645
  · exact blk b10_660 (Nat.le_of_not_lt c641) c642
  by_cases c643 : g < 312912
  · exact blk b10_661 (Nat.le_of_not_lt c642) c643
  by_cases c644 : g < 322912
  · exact blk b10_662 (Nat.le_of_not_lt c643) c644
  by_cases c645 : g < 332912
  · exact blk b10_663 (Nat.le_of_not_lt c644) c645
  by_cases c646 : g < 342912
  · exact blk b10_664 (Nat.le_of_not_lt c645) c646
  by_cases c647 : g < 352912
  · exact blk b10_665 (Nat.le_of_not_lt c646) c647
  by_cases c648 : g < 362912
  · exact blk b10_666 (Nat.le_of_not_lt c647) c648
  by_cases c649 : g < 372912
  · exact blk b10_667 (Nat.le_of_not_lt c648) c649
  by_cases c650 : g < 382912
  · exact blk b10_668 (Nat.le_of_not_lt c649) c650
  by_cases c651 : g < 392912
  · exact blk b10_669 (Nat.le_of_not_lt c650) c651
  by_cases c652 : g < 402912
  · exact blk b10_670 (Nat.le_of_not_lt c651) c652
  by_cases c653 : g < 407808
  · exact blk b10_671 (Nat.le_of_not_lt c652) c653
  by_cases c654 : g < 407809
  · exact blk (one_b (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) (all_cat (a := 0) (k := 3) (l := 1) b10_672 b10_673) b10_674) b10_675)) (Nat.le_of_not_lt c653) c654
  by_cases c655 : g < 411266
  · exact blk b10_676 (Nat.le_of_not_lt c654) c655
  by_cases c656 : g < 411267
  · exact blk b10_677 (Nat.le_of_not_lt c655) c656
  by_cases c657 : g < 411268
  · exact blk b10_678 (Nat.le_of_not_lt c656) c657
  by_cases c658 : g < 411269
  · exact blk (one_b (all_cat (a := 0) (k := 5) (l := 2) b10_679 b10_680)) (Nat.le_of_not_lt c657) c658
  by_cases c659 : g < 411270
  · exact blk (one_b (all_cat (a := 0) (k := 5) (l := 2) b10_681 b10_682)) (Nat.le_of_not_lt c658) c659
  by_cases c660 : g < 411271
  · exact blk (one_b (all_cat (a := 0) (k := 5) (l := 2) b10_683 b10_684)) (Nat.le_of_not_lt c659) c660
  by_cases c661 : g < 411272
  · exact blk (one_b (all_cat (a := 0) (k := 5) (l := 2) b10_685 b10_686)) (Nat.le_of_not_lt c660) c661
  by_cases c662 : g < 411273
  · exact blk b10_687 (Nat.le_of_not_lt c661) c662
  by_cases c663 : g < 411274
  · exact blk b10_688 (Nat.le_of_not_lt c662) c663
  by_cases c664 : g < 411275
  · exact blk (one_b (all_cat (a := 0) (k := 5) (l := 2) (all_cat (a := 0) (k := 3) (l := 2) b10_689 b10_690) b10_691)) (Nat.le_of_not_lt c663) c664
  by_cases c665 : g < 414723
  · exact blk b10_692 (Nat.le_of_not_lt c664) c665
  by_cases c666 : g < 414726
  · exact blk b10_693 (Nat.le_of_not_lt c665) c666
  by_cases c667 : g < 414729
  · exact blk b10_694 (Nat.le_of_not_lt c666) c667
  by_cases c668 : g < 416449
  · exact blk b10_695 (Nat.le_of_not_lt c667) c668
  by_cases c669 : g < 418176
  · exact blk b10_696 (Nat.le_of_not_lt c668) c669
  by_cases c670 : g < 418177
  · exact blk (one_b (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) (all_cat (a := 0) (k := 3) (l := 1) b10_697 b10_698) b10_699) b10_700)) (Nat.le_of_not_lt c669) c670
  by_cases c671 : g < 428177
  · exact blk b10_701 (Nat.le_of_not_lt c670) c671
  by_cases c672 : g < 438177
  · exact blk b10_702 (Nat.le_of_not_lt c671) c672
  by_cases c673 : g < 448177
  · exact blk b10_703 (Nat.le_of_not_lt c672) c673
  by_cases c674 : g < 458177
  · exact blk b10_704 (Nat.le_of_not_lt c673) c674
  by_cases c675 : g < 468177
  · exact blk b10_705 (Nat.le_of_not_lt c674) c675
  by_cases c676 : g < 478177
  · exact blk b10_706 (Nat.le_of_not_lt c675) c676
  by_cases c677 : g < 488177
  · exact blk b10_707 (Nat.le_of_not_lt c676) c677
  by_cases c678 : g < 492480
  · exact blk b10_708 (Nat.le_of_not_lt c677) c678
  by_cases c679 : g < 492481
  · exact blk (one_b (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) (all_cat (a := 0) (k := 3) (l := 1) b10_709 b10_710) b10_711) b10_712)) (Nat.le_of_not_lt c678) c679
  by_cases c680 : g < 494208
  · exact blk b10_713 (Nat.le_of_not_lt c679) c680
  by_cases c681 : g < 494209
  · exact blk (one_b (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) (all_cat (a := 0) (k := 3) (l := 1) b10_714 b10_715) b10_716) b10_717)) (Nat.le_of_not_lt c680) c681
  by_cases c682 : g < 495938
  · exact blk b10_718 (Nat.le_of_not_lt c681) c682
  by_cases c683 : g < 495939
  · exact blk b10_719 (Nat.le_of_not_lt c682) c683
  by_cases c684 : g < 495940
  · exact blk b10_720 (Nat.le_of_not_lt c683) c684
  by_cases c685 : g < 495941
  · exact blk (one_b (all_cat (a := 0) (k := 5) (l := 2) b10_721 b10_722)) (Nat.le_of_not_lt c684) c685
  by_cases c686 : g < 495942
  · exact blk (one_b (all_cat (a := 0) (k := 5) (l := 2) b10_723 b10_724)) (Nat.le_of_not_lt c685) c686
  by_cases c687 : g < 495943
  · exact blk (one_b (all_cat (a := 0) (k := 5) (l := 2) b10_725 b10_726)) (Nat.le_of_not_lt c686) c687
  by_cases c688 : g < 495944
  · exact blk (one_b (all_cat (a := 0) (k := 5) (l := 2) b10_727 b10_728)) (Nat.le_of_not_lt c687) c688
  by_cases c689 : g < 495945
  · exact blk b10_729 (Nat.le_of_not_lt c688) c689
  by_cases c690 : g < 495946
  · exact blk b10_730 (Nat.le_of_not_lt c689) c690
  by_cases c691 : g < 495947
  · exact blk (one_b (all_cat (a := 0) (k := 5) (l := 2) (all_cat (a := 0) (k := 3) (l := 2) b10_731 b10_732) b10_733)) (Nat.le_of_not_lt c690) c691
  by_cases c692 : g < 499395
  · exact blk b10_734 (Nat.le_of_not_lt c691) c692
  by_cases c693 : g < 499398
  · exact blk b10_735 (Nat.le_of_not_lt c692) c693
  by_cases c694 : g < 499401
  · exact blk b10_736 (Nat.le_of_not_lt c693) c694
  by_cases c695 : g < 501121
  · exact blk b10_737 (Nat.le_of_not_lt c694) c695
  by_cases c696 : g < 502848
  · exact blk b10_738 (Nat.le_of_not_lt c695) c696
  by_cases c697 : g < 502849
  · exact blk (one_b (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) (all_cat (a := 0) (k := 3) (l := 1) b10_739 b10_740) b10_741) b10_742)) (Nat.le_of_not_lt c696) c697
  by_cases c698 : g < 508049
  · exact blk b10_743 (Nat.le_of_not_lt c697) c698
  by_cases c699 : g < 508051
  · exact blk b10_744 (Nat.le_of_not_lt c698) c699
  by_cases c700 : g < 508054
  · exact blk b10_745 (Nat.le_of_not_lt c699) c700
  by_cases c701 : g < 508059
  · exact blk b10_746 (Nat.le_of_not_lt c700) c701
  by_cases c702 : g < 508061
  · exact blk b10_747 (Nat.le_of_not_lt c701) c702
  by_cases c703 : g < 508062
  · exact blk b10_748 (Nat.le_of_not_lt c702) c703
  by_cases c704 : g < 508063
  · exact blk b10_749 (Nat.le_of_not_lt c703) c704
  by_cases c705 : g < 508065
  · exact blk b10_750 (Nat.le_of_not_lt c704) c705
  by_cases c706 : g < 508069
  · exact blk b10_751 (Nat.le_of_not_lt c705) c706
  by_cases c707 : g < 508072
  · exact blk b10_752 (Nat.le_of_not_lt c706) c707
  by_cases c708 : g < 508074
  · exact blk b10_753 (Nat.le_of_not_lt c707) c708
  by_cases c709 : g < 508075
  · exact blk b10_754 (Nat.le_of_not_lt c708) c709
  by_cases c710 : g < 508077
  · exact blk b10_755 (Nat.le_of_not_lt c709) c710
  by_cases c711 : g < 508081
  · exact blk b10_756 (Nat.le_of_not_lt c710) c711
  by_cases c712 : g < 508084
  · exact blk b10_757 (Nat.le_of_not_lt c711) c712
  by_cases c713 : g < 508085
  · exact blk b10_758 (Nat.le_of_not_lt c712) c713
  by_cases c714 : g < 508086
  · exact blk b10_759 (Nat.le_of_not_lt c713) c714
  by_cases c715 : g < 508087
  · exact blk b10_760 (Nat.le_of_not_lt c714) c715
  by_cases c716 : g < 508088
  · exact blk b10_761 (Nat.le_of_not_lt c715) c716
  by_cases c717 : g < 508089
  · exact blk b10_762 (Nat.le_of_not_lt c716) c717
  by_cases c718 : g < 508090
  · exact blk b10_763 (Nat.le_of_not_lt c717) c718
  by_cases c719 : g < 508091
  · exact blk (one_b (all_cat (a := 0) (k := 6) (l := 1) b10_764 b10_765)) (Nat.le_of_not_lt c718) c719
  by_cases c720 : g < 508095
  · exact blk b10_766 (Nat.le_of_not_lt c719) c720
  by_cases c721 : g < 508097
  · exact blk b10_767 (Nat.le_of_not_lt c720) c721
  by_cases c722 : g < 508098
  · exact blk b10_768 (Nat.le_of_not_lt c721) c722
  by_cases c723 : g < 508099
  · exact blk b10_769 (Nat.le_of_not_lt c722) c723
  by_cases c724 : g < 508100
  · exact blk b10_770 (Nat.le_of_not_lt c723) c724
  by_cases c725 : g < 508101
  · exact blk b10_771 (Nat.le_of_not_lt c724) c725
  by_cases c726 : g < 508102
  · exact blk b10_772 (Nat.le_of_not_lt c725) c726
  by_cases c727 : g < 508103
  · exact blk (one_b (all_cat (a := 0) (k := 6) (l := 1) b10_773 b10_774)) (Nat.le_of_not_lt c726) c727
  by_cases c728 : g < 508107
  · exact blk b10_775 (Nat.le_of_not_lt c727) c728
  by_cases c729 : g < 508108
  · exact blk b10_776 (Nat.le_of_not_lt c728) c729
  by_cases c730 : g < 508109
  · exact blk b10_777 (Nat.le_of_not_lt c729) c730
  by_cases c731 : g < 508110
  · exact blk b10_778 (Nat.le_of_not_lt c730) c731
  by_cases c732 : g < 508111
  · exact blk b10_779 (Nat.le_of_not_lt c731) c732
  by_cases c733 : g < 508113
  · exact blk b10_780 (Nat.le_of_not_lt c732) c733
  by_cases c734 : g < 508114
  · exact blk b10_781 (Nat.le_of_not_lt c733) c734
  by_cases c735 : g < 508115
  · exact blk (one_b (all_cat (a := 0) (k := 6) (l := 1) b10_782 b10_783)) (Nat.le_of_not_lt c734) c735
  by_cases c736 : g < 508119
  · exact blk b10_784 (Nat.le_of_not_lt c735) c736
  by_cases c737 : g < 508120
  · exact blk b10_785 (Nat.le_of_not_lt c736) c737
  by_cases c738 : g < 508121
  · exact blk b10_786 (Nat.le_of_not_lt c737) c738
  by_cases c739 : g < 508122
  · exact blk b10_787 (Nat.le_of_not_lt c738) c739
  by_cases c740 : g < 508123
  · exact blk b10_788 (Nat.le_of_not_lt c739) c740
  by_cases c741 : g < 508125
  · exact blk b10_789 (Nat.le_of_not_lt c740) c741
  by_cases c742 : g < 508126
  · exact blk b10_790 (Nat.le_of_not_lt c741) c742
  by_cases c743 : g < 508127
  · exact blk (one_b (all_cat (a := 0) (k := 6) (l := 1) b10_791 b10_792)) (Nat.le_of_not_lt c742) c743
  by_cases c744 : g < 508132
  · exact blk b10_793 (Nat.le_of_not_lt c743) c744
  by_cases c745 : g < 508133
  · exact blk b10_794 (Nat.le_of_not_lt c744) c745
  by_cases c746 : g < 508135
  · exact blk b10_795 (Nat.le_of_not_lt c745) c746
  by_cases c747 : g < 508138
  · exact blk b10_796 (Nat.le_of_not_lt c746) c747
  by_cases c748 : g < 508142
  · exact blk b10_797 (Nat.le_of_not_lt c747) c748
  by_cases c749 : g < 508144
  · exact blk b10_798 (Nat.le_of_not_lt c748) c749
  by_cases c750 : g < 508145
  · exact blk b10_799 (Nat.le_of_not_lt c749) c750
  by_cases c751 : g < 508146
  · exact blk b10_800 (Nat.le_of_not_lt c750) c751
  by_cases c752 : g < 508148
  · exact blk b10_801 (Nat.le_of_not_lt c751) c752
  by_cases c753 : g < 508150
  · exact blk b10_802 (Nat.le_of_not_lt c752) c753
  by_cases c754 : g < 508154
  · exact blk b10_803 (Nat.le_of_not_lt c753) c754
  by_cases c755 : g < 508156
  · exact blk b10_804 (Nat.le_of_not_lt c754) c755
  by_cases c756 : g < 508157
  · exact blk b10_805 (Nat.le_of_not_lt c755) c756
  by_cases c757 : g < 508158
  · exact blk b10_806 (Nat.le_of_not_lt c756) c757
  by_cases c758 : g < 508159
  · exact blk b10_807 (Nat.le_of_not_lt c757) c758
  by_cases c759 : g < 508160
  · exact blk b10_808 (Nat.le_of_not_lt c758) c759
  by_cases c760 : g < 508162
  · exact blk b10_809 (Nat.le_of_not_lt c759) c760
  by_cases c761 : g < 508163
  · exact blk (one_b (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) b10_810 b10_811) b10_812)) (Nat.le_of_not_lt c760) c761
  by_cases c762 : g < 509831
  · exact blk b10_813 (Nat.le_of_not_lt c761) c762
  by_cases c763 : g < 509855
  · exact blk b10_814 (Nat.le_of_not_lt c762) c763
  by_cases c764 : g < 509891
  · exact blk b10_815 (Nat.le_of_not_lt c763) c764
  by_cases c765 : g < 511508
  · exact blk b10_816 (Nat.le_of_not_lt c764) c765
  by_cases c766 : g < 511526
  · exact blk b10_817 (Nat.le_of_not_lt c765) c766
  by_cases c767 : g < 511540
  · exact blk b10_818 (Nat.le_of_not_lt c766) c767
  by_cases c768 : g < 511546
  · exact blk b10_819 (Nat.le_of_not_lt c767) c768
  by_cases c769 : g < 511556
  · exact blk b10_820 (Nat.le_of_not_lt c768) c769
  by_cases c770 : g < 511566
  · exact blk b10_821 (Nat.le_of_not_lt c769) c770
  by_cases c771 : g < 511576
  · exact blk b10_822 (Nat.le_of_not_lt c770) c771
  by_cases c772 : g < 511587
  · exact blk b10_823 (Nat.le_of_not_lt c771) c772
  by_cases c773 : g < 511601
  · exact blk b10_824 (Nat.le_of_not_lt c772) c773
  by_cases c774 : g < 511612
  · exact blk b10_825 (Nat.le_of_not_lt c773) c774
  by_cases c775 : g < 511616
  · exact blk b10_826 (Nat.le_of_not_lt c774) c775
  by_cases c776 : g < 513253
  · exact blk b10_827 (Nat.le_of_not_lt c775) c776
  by_cases c777 : g < 513277
  · exact blk b10_828 (Nat.le_of_not_lt c776) c777
  by_cases c778 : g < 513289
  · exact blk b10_829 (Nat.le_of_not_lt c777) c778
  by_cases c779 : g < 513301
  · exact blk b10_830 (Nat.le_of_not_lt c778) c779
  by_cases c780 : g < 513325
  · exact blk b10_831 (Nat.le_of_not_lt c779) c780
  by_cases c781 : g < 514956
  · exact blk b10_832 (Nat.le_of_not_lt c780) c781
  by_cases c782 : g < 514968
  · exact blk b10_833 (Nat.le_of_not_lt c781) c782
  by_cases c783 : g < 514980
  · exact blk b10_834 (Nat.le_of_not_lt c782) c783
  by_cases c784 : g < 514992
  · exact blk b10_835 (Nat.le_of_not_lt c783) c784
  by_cases c785 : g < 514993
  · exact blk (one_b (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 3) (l := 3) b10_836 b10_837) b10_838)) (Nat.le_of_not_lt c784) c785
  by_cases c786 : g < 515004
  · exact blk b10_839 (Nat.le_of_not_lt c785) c786
  by_cases c787 : g < 515005
  · exact blk (one_b (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 3) (l := 3) b10_840 b10_841) b10_842)) (Nat.le_of_not_lt c786) c787
  by_cases c788 : g < 515016
  · exact blk b10_843 (Nat.le_of_not_lt c787) c788
  by_cases c789 : g < 515017
  · exact blk (one_b (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 3) (l := 3) b10_844 b10_845) b10_846)) (Nat.le_of_not_lt c788) c789
  by_cases c790 : g < 515028
  · exact blk b10_847 (Nat.le_of_not_lt c789) c790
  by_cases c791 : g < 515029
  · exact blk (one_b (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 3) (l := 3) b10_848 b10_849) b10_850)) (Nat.le_of_not_lt c790) c791
  by_cases c792 : g < 515052
  · exact blk b10_851 (Nat.le_of_not_lt c791) c792
  by_cases c793 : g < 515064
  · exact blk b10_852 (Nat.le_of_not_lt c792) c793
  by_cases c794 : g < 515065
  · exact blk (one_b (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) b10_853 b10_854) b10_855)) (Nat.le_of_not_lt c793) c794
  by_cases c795 : g < 520265
  · exact blk b10_856 (Nat.le_of_not_lt c794) c795
  by_cases c796 : g < 520267
  · exact blk b10_857 (Nat.le_of_not_lt c795) c796
  by_cases c797 : g < 520270
  · exact blk b10_858 (Nat.le_of_not_lt c796) c797
  by_cases c798 : g < 523719
  · exact blk b10_859 (Nat.le_of_not_lt c797) c798
  by_cases c799 : g < 525445
  · exact blk b10_860 (Nat.le_of_not_lt c798) c799
  by_cases c800 : g < 527172
  · exact blk b10_861 (Nat.le_of_not_lt c799) c800
  by_cases c801 : g < 532251
  · exact blk b10_862 (Nat.le_of_not_lt c800) c801
  by_cases c802 : g < 532262
  · exact blk b10_863 (Nat.le_of_not_lt c801) c802
  by_cases c803 : g < 532273
  · exact blk b10_864 (Nat.le_of_not_lt c802) c803
  by_cases c804 : g < 532280
  · exact blk b10_865 (Nat.le_of_not_lt c803) c804
  by_cases c805 : g < 532288
  · exact blk b10_866 (Nat.le_of_not_lt c804) c805
  by_cases c806 : g < 532294
  · exact blk b10_867 (Nat.le_of_not_lt c805) c806
  by_cases c807 : g < 532301
  · exact blk b10_868 (Nat.le_of_not_lt c806) c807
  by_cases c808 : g < 532306
  · exact blk b10_869 (Nat.le_of_not_lt c807) c808
  by_cases c809 : g < 532313
  · exact blk b10_870 (Nat.le_of_not_lt c808) c809
  by_cases c810 : g < 532322
  · exact blk b10_871 (Nat.le_of_not_lt c809) c810
  by_cases c811 : g < 532334
  · exact blk b10_872 (Nat.le_of_not_lt c810) c811
  by_cases c812 : g < 532342
  · exact blk b10_873 (Nat.le_of_not_lt c811) c812
  by_cases c813 : g < 532352
  · exact blk b10_874 (Nat.le_of_not_lt c812) c813
  by_cases c814 : g < 534047
  · exact blk b10_875 (Nat.le_of_not_lt c813) c814
  by_cases c815 : g < 535730
  · exact blk b10_876 (Nat.le_of_not_lt c814) c815
  by_cases c816 : g < 535756
  · exact blk b10_877 (Nat.le_of_not_lt c815) c816
  by_cases c817 : g < 535784
  · exact blk b10_878 (Nat.le_of_not_lt c816) c817
  by_cases c818 : g < 537457
  · exact blk b10_879 (Nat.le_of_not_lt c817) c818
  by_cases c819 : g < 539160
  · exact blk b10_880 (Nat.le_of_not_lt c818) c819
  by_cases c820 : g < 539196
  · exact blk b10_881 (Nat.le_of_not_lt c819) c820
  by_cases c821 : g < 539220
  · exact blk b10_882 (Nat.le_of_not_lt c820) c821
  by_cases c822 : g < 539256
  · exact blk b10_883 (Nat.le_of_not_lt c821) c822
  by_cases c823 : g < 544335
  · exact blk b10_884 (Nat.le_of_not_lt c822) c823
  by_cases c824 : g < 544337
  · exact blk b10_885 (Nat.le_of_not_lt c823) c824
  by_cases c825 : g < 544338
  · exact blk b10_886 (Nat.le_of_not_lt c824) c825
  by_cases c826 : g < 544339
  · exact blk b10_887 (Nat.le_of_not_lt c825) c826
  by_cases c827 : g < 544341
  · exact blk b10_888 (Nat.le_of_not_lt c826) c827
  by_cases c828 : g < 546071
  · exact blk b10_889 (Nat.le_of_not_lt c827) c828
  by_cases c829 : g < 547797
  · exact blk b10_890 (Nat.le_of_not_lt c828) c829
  by_cases c830 : g < 551244
  · exact blk b10_891 (Nat.le_of_not_lt c829) c830
  by_cases c831 : g < 561244
  · exact blk b10_892 (Nat.le_of_not_lt c830) c831
  by_cases c832 : g < 565056
  · exact blk b10_893 (Nat.le_of_not_lt c831) c832
  by_cases c833 : g < 565057
  · exact blk (one_b (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) (all_cat (a := 0) (k := 3) (l := 1) b10_894 b10_895) b10_896) b10_897)) (Nat.le_of_not_lt c832) c833
  by_cases c834 : g < 566784
  · exact blk b10_898 (Nat.le_of_not_lt c833) c834
  by_cases c835 : g < 566785
  · exact blk (one_b (all_cat (a := 0) (k := 6) (l := 1) (all_cat (a := 0) (k := 4) (l := 2) (all_cat (a := 0) (k := 3) (l := 1) b10_899 b10_900) b10_901) b10_902)) (Nat.le_of_not_lt c834) c835
  by_cases c836 : g < 576785
  · exact blk b10_903 (Nat.le_of_not_lt c835) c836
  by_cases c837 : g < 586785
  · exact blk b10_904 (Nat.le_of_not_lt c836) c837
  exact blk b10_905 (Nat.le_of_not_lt c837) hN

/-- **Proposition 6** for the certificate of AMR-2026-037: `f ≥ 0` for every step that obeys the rules, for every
`m = M + 1 ≥ 5`. -/
theorem prop6_cert : ∀ M (e : Step), 4 ≤ M → e.ok M → ∃ v, e.fv Ft Pt 20000 2 M = some v ∧ 0 ≤ v := by
  intro M e hM h
  refine prop6 Ft Pt 20000 2 (by decide) 5 (by decide) ?_ (okIdxB_sound allB) M e (by omega) h
  intro M e h5 h9 h
  rcases (by omega : M = 4 ∨ M = 5 ∨ M = 6 ∨ M = 7 ∨ M = 8 ∨ M = 9) with rfl | rfl | rfl | rfl | rfl | rfl
  · exact okIdx_sound (by decide) allA4 e h
  · exact okIdx_sound (by decide) allA5 e h
  · exact okIdx_sound (by decide) allA6 e h
  · exact okIdx_sound (by decide) allA7 e h
  · exact okIdx_sound (by decide) allA8 e h
  · exact okIdx_sound (by decide) allA9 e h

#print axioms prop6_cert

end Bars037B
