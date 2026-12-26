import Mathlib.Tactic

/-!
For every `k ≥ 50` there is a 3-colouring of `{1, …, 10k-19}` with no solution of `x + y = t`
in red or in blue and no solution of `x + y + (k-2) z = t` in green.

Colour `n` by the position of `r = n a mod q`, where `q = 2 (k-2)` and `a` is a suitable odd number:
green if `r/q ∈ [-1/6, 1/6)`, red if `r/q ∈ [1/3, 2/3)`, blue otherwise.
-/

namespace SingleGreen

inductive Color | red | blue | green
deriving DecidableEq

/-- Colour of the residue `r` modulo `q`. -/
def arc (q r : ℕ) : Color :=
  if 6 * r < q ∨ 5 * q ≤ 6 * r then .green
  else if 2 * q ≤ 6 * r ∧ 6 * r < 4 * q then .red
  else .blue

def col (q a n : ℕ) : Color := arc q (n * a % q)

lemma arc_green {q r : ℕ} (h : arc q r = .green) : 6 * r < q ∨ 5 * q ≤ 6 * r := by
  unfold arc at h
  split_ifs at h with h1
  exact h1

lemma arc_red {q r : ℕ} (h : arc q r = .red) : 2 * q ≤ 6 * r ∧ 6 * r < 4 * q := by
  unfold arc at h
  split_ifs at h with h1 h2
  exact h2

lemma arc_blue {q r : ℕ} (h : arc q r = .blue) :
    (q ≤ 6 * r ∧ 6 * r < 2 * q) ∨ (4 * q ≤ 6 * r ∧ 6 * r < 5 * q) := by
  unfold arc at h
  split_ifs at h with h1 h2
  omega

lemma add_residue (q a x y : ℕ) (hq : 0 < q) :
    (x + y) * a % q = x * a % q + y * a % q ∨ (x + y) * a % q + q = x * a % q + y * a % q := by
  have h1 := Nat.mod_lt (x * a) hq
  have h2 := Nat.mod_lt (y * a) hq
  rw [add_mul, Nat.add_mod]
  rcases lt_or_ge (x * a % q + y * a % q) q with h | h
  · exact Or.inl (Nat.mod_eq_of_lt h)
  · right
    rw [Nat.mod_eq_sub_mod h, Nat.mod_eq_of_lt (by omega)]
    omega

/-- Red and blue are sum-free, whatever `a` and `q` are. -/
theorem red_sum_free (q a x y : ℕ) (hq : 0 < q)
    (hx : col q a x = .red) (hy : col q a y = .red) : col q a (x + y) ≠ .red := by
  intro ht
  have h1 := arc_red hx
  have h2 := arc_red hy
  have h3 := arc_red ht
  have h4 := Nat.mod_lt (x * a) hq
  have h5 := Nat.mod_lt (y * a) hq
  have h6 := add_residue q a x y hq
  omega

theorem blue_sum_free (q a x y : ℕ) (hq : 0 < q)
    (hx : col q a x = .blue) (hy : col q a y = .blue) : col q a (x + y) ≠ .blue := by
  intro ht
  have h1 := arc_blue hx
  have h2 := arc_blue hy
  have h3 := arc_blue ht
  have h4 := Nat.mod_lt (x * a) hq
  have h5 := Nat.mod_lt (y * a) hq
  have h6 := add_residue q a x y hq
  omega

/-- No green solution of `x + y + m z = t` with `z ≤ 9`, where `m = k - 2`. -/
theorem green_free (m a x y z : ℕ) (hm : 48 ≤ m) (hodd : a % 2 = 1)
    (ha1 : m ≤ 6 * a) (ha2 : 24 * a < 5 * m) (hz1 : 1 ≤ z) (hz9 : z ≤ 9)
    (hx : col (2 * m) a x = .green) (hy : col (2 * m) a y = .green)
    (hz : col (2 * m) a z = .green) : col (2 * m) a (x + y + m * z) ≠ .green := by
  intro ht
  have hq : 0 < 2 * m := by omega
  -- an even `z ≤ 9` is not green, so `z` is odd
  have hzodd : z % 2 = 1 := by
    have h := arc_green hz
    have hlt : z * a < 2 * m := by
      have : z * a ≤ 9 * a := Nat.mul_le_mul_right a hz9
      omega
    rw [Nat.mod_eq_of_lt hlt] at h
    by_contra hc
    have : z = 2 ∨ z = 4 ∨ z = 6 ∨ z = 8 := by omega
    rcases this with rfl | rfl | rfl | rfl <;> omega
  have hmz : m * z * a % (2 * m) = m := by
    have hodd' : z * a % 2 = 1 := by rw [Nat.mul_mod, hzodd, hodd]
    rw [mul_assoc, mul_comm 2 m, Nat.mul_mod_mul_left, hodd', mul_one]
  have key : (x + y + m * z) * a % (2 * m) = (x * a % (2 * m) + y * a % (2 * m) + m) % (2 * m) := by
    rw [add_mul, add_mul, Nat.add_mod, Nat.add_mod (x * a), hmz, Nat.mod_add_mod]
  have h1 := arc_green hx
  have h2 := arc_green hy
  have h3 := arc_green ht
  rw [key] at h3
  have h4 := Nat.mod_lt (x * a) hq
  have h5 := Nat.mod_lt (y * a) hq
  generalize x * a % (2 * m) = rx at *
  generalize y * a % (2 * m) = ry at *
  have hw : (rx + ry + m) % (2 * m) = rx + ry + m ∨
      (rx + ry + m) % (2 * m) + 2 * m = rx + ry + m ∨
      (rx + ry + m) % (2 * m) + 4 * m = rx + ry + m := by
    have hd := Nat.mod_add_div (rx + ry + m) (2 * m)
    have hlt : (rx + ry + m) / (2 * m) < 3 := by
      rw [Nat.div_lt_iff_lt_mul hq]; omega
    generalize (rx + ry + m) / (2 * m) = s at hd hlt
    have : s = 0 ∨ s = 1 ∨ s = 2 := by omega
    rcases this with rfl | rfl | rfl <;> omega
  have h6 := Nat.mod_lt (rx + ry + m) hq
  generalize (rx + ry + m) % (2 * m) = w at *
  omega

/-- **Theorem.** For `k ≥ 50` there is a colouring of `{1, …, 10k-19}` that passes the single test. -/
theorem single_equation_fails (k : ℕ) (hk : 50 ≤ k) :
    ∃ c : ℕ → Color,
      (∀ x y, 1 ≤ x → 1 ≤ y → x + y ≤ 10 * k - 19 →
        ¬ (c x = .red ∧ c y = .red ∧ c (x + y) = .red)) ∧
      (∀ x y, 1 ≤ x → 1 ≤ y → x + y ≤ 10 * k - 19 →
        ¬ (c x = .blue ∧ c y = .blue ∧ c (x + y) = .blue)) ∧
      (∀ x y z, 1 ≤ x → 1 ≤ y → 1 ≤ z → x + y + (k - 2) * z ≤ 10 * k - 19 →
        ¬ (c x = .green ∧ c y = .green ∧ c z = .green ∧ c (x + y + (k - 2) * z) = .green)) := by
  obtain ⟨m, rfl⟩ : ∃ m, k = m + 2 := ⟨k - 2, by omega⟩
  have hm : 48 ≤ m := by omega
  set a := 2 * ((m + 5) / 12) + 1 with ha
  have hq : 0 < 2 * m := by omega
  refine ⟨col (2 * m) a, ?_, ?_, ?_⟩
  · rintro x y - - - ⟨hx, hy, ht⟩
    exact red_sum_free _ _ x y hq hx hy ht
  · rintro x y - - - ⟨hx, hy, ht⟩
    exact blue_sum_free _ _ x y hq hx hy ht
  · rintro x y z hx1 hy1 hz1 hle ⟨hx, hy, hz, ht⟩
    have e : m + 2 - 2 = m := by omega
    rw [e] at hle ht
    have hz9 : z ≤ 9 := by
      by_contra hc
      have : m * 10 ≤ m * z := Nat.mul_le_mul_left m (by omega)
      omega
    exact green_free m a x y z hm (by omega) (by omega) (by omega) hz1 hz9 hx hy hz ht

end SingleGreen


set_option maxRecDepth 100000

namespace SingleGreen

/-! ### The remaining `k`: explicit words, checked by the kernel on bit masks.
Bit `n` of `R`, `B`, `G` says that `n` is red, blue, green. -/

/-- Check the red and blue sum exclusions and the green `x + y + m z = t` exclusion on the supplied
masks. Coverage is checked separately by `greenOK`. -/
def check (m N R B G : ℕ) : Bool :=
  let green := (List.range (N + 1)).foldl (fun s x => if G.testBit x then s ||| (G <<< x) else s) 0
  (List.range (N + 1)).all fun x =>
    (!(R.testBit x) || (R <<< x) &&& R == 0) && (!(B.testBit x) || (B <<< x) &&& B == 0) &&
    (!(G.testBit x) || (green <<< (m * x)) &&& G == 0)

def wordCol (R B n : ℕ) : Color :=
  if R.testBit n then .red else if B.testBit n then .blue else .green

/-- Every position from `1` through `N` must occur in at least one mask. `wordCol` resolves
overlaps by priority. -/
def greenOK (N R B G : ℕ) : Bool :=
  (List.range (N + 1)).all fun n => n == 0 || R.testBit n || B.testBit n || G.testBit n

/-- A colouring of `{1, …, N}` passing the single test for `k`. -/
def Passes (k N : ℕ) : Prop :=
  ∃ c : ℕ → Color,
    (∀ x y, 1 ≤ x → 1 ≤ y → x + y ≤ N → ¬ (c x = .red ∧ c y = .red ∧ c (x + y) = .red)) ∧
    (∀ x y, 1 ≤ x → 1 ≤ y → x + y ≤ N → ¬ (c x = .blue ∧ c y = .blue ∧ c (x + y) = .blue)) ∧
    (∀ x y z, 1 ≤ x → 1 ≤ y → 1 ≤ z → x + y + (k - 2) * z ≤ N →
      ¬ (c x = .green ∧ c y = .green ∧ c z = .green ∧ c (x + y + (k - 2) * z) = .green))

lemma no_common {S T x y : ℕ} (h : (S <<< x) &&& T = 0) (hy : S.testBit y = true)
    (ht : T.testBit (y + x) = true) : False := by
  have := congrArg (fun n => n.testBit (y + x)) h
  simp [Nat.testBit_and, Nat.testBit_shiftLeft, hy, ht] at this

lemma foldl_or_mono (G : ℕ) (l : List ℕ) (s i : ℕ) (h : s.testBit i = true) :
    (l.foldl (fun s x => if G.testBit x then s ||| (G <<< x) else s) s).testBit i = true := by
  induction l generalizing s with
  | nil => simpa using h
  | cons a l ih =>
    apply ih
    dsimp only
    split_ifs <;> simp [Nat.testBit_or, h]

lemma foldl_or_mem (G x y : ℕ) (l : List ℕ) (s : ℕ) (hx : x ∈ l) (hgx : G.testBit x = true)
    (hgy : G.testBit y = true) :
    (l.foldl (fun s x => if G.testBit x then s ||| (G <<< x) else s) s).testBit (y + x) = true := by
  induction l generalizing s with
  | nil => simp at hx
  | cons a l ih =>
    rcases List.mem_cons.1 hx with rfl | h
    · rw [List.foldl_cons]
      apply foldl_or_mono
      rw [if_pos hgx]
      simp [Nat.testBit_or, Nat.testBit_shiftLeft, hgy]
    · exact ih _ h

theorem passes_of_check (k N R B G : ℕ) (hk : 3 ≤ k) (h : check (k - 2) N R B G = true)
    (hg : greenOK N R B G = true) : Passes k N := by
  unfold check at h
  simp only [List.all_eq_true, List.mem_range, Bool.and_eq_true, Bool.or_eq_true,
    Bool.not_eq_true', beq_iff_eq] at h
  unfold greenOK at hg
  simp only [List.all_eq_true, List.mem_range, Bool.or_eq_true, beq_iff_eq] at hg
  have isR : ∀ n, wordCol R B n = .red → R.testBit n = true := by
    intro n hn; unfold wordCol at hn; split_ifs at hn; assumption
  have isB : ∀ n, wordCol R B n = .blue → B.testBit n = true := by
    intro n hn; unfold wordCol at hn; split_ifs at hn; assumption
  have isG : ∀ n, 1 ≤ n → n ≤ N → wordCol R B n = .green → G.testBit n = true := by
    intro n h1 h2 hn
    unfold wordCol at hn
    split_ifs at hn with hr hb
    rcases hg n (by omega) with ((h0 | h0) | h0) | h0
    · omega
    · exact absurd h0 hr
    · exact absurd h0 hb
    · exact h0
  refine ⟨wordCol R B, ?_, ?_, ?_⟩
  · rintro x y hx hy hN ⟨h1, h2, h3⟩
    rcases (h x (by omega)).1.1 with hf | h0
    · rw [isR x h1] at hf; cases hf
    · exact no_common h0 (isR y h2) (by rw [Nat.add_comm]; exact isR _ h3)
  · rintro x y hx hy hN ⟨h1, h2, h3⟩
    rcases (h x (by omega)).1.2 with hf | h0
    · rw [isB x h1] at hf; cases hf
    · exact no_common h0 (isB y h2) (by rw [Nat.add_comm]; exact isB _ h3)
  · rintro x y z hx hy hz hN ⟨h1, h2, h3, h4⟩
    have hzN : z ≤ N := by
      have : z ≤ (k - 2) * z := Nat.le_mul_of_pos_left z (by omega)
      omega
    have gz := isG z hz hzN h3
    rcases (h z (by omega)).2 with hf | h0
    · rw [gz] at hf; cases hf
    · have gx := isG x hx (by omega) h1
      have gy := isG y hy (by omega) h2
      have hs := foldl_or_mem G x y (List.range (N + 1)) 0 (List.mem_range.2 (by omega)) gx gy
      exact no_common h0 hs (by
        rw [show y + x + (k - 2) * z = x + y + (k - 2) * z by omega]
        exact isG _ (by omega) hN h4)

/-- Negative control: with every number green the check fails. -/
example : check 10 30 0 0 (2 ^ 31 - 2) = false := by decide

theorem word_6 : Passes 6 49 :=
  passes_of_check _ _ 217809654670092 326714479907986 581375772264544 (by omega) (by decide) (by decide)

theorem word_7 : Passes 7 59 :=
  passes_of_check _ _ 67615627250098288 218642495888822668 866663381467926018 (by omega) (by decide) (by decide)

theorem word_8 : Passes 8 68 :=
  passes_of_check _ _ 8651135471793438960 194073805750566147338 387570869136346065412 (by omega) (by decide) (by decide)

theorem word_9 : Passes 9 77 :=
  passes_of_check _ _ 57581957700257129718540 86372936550368514708626 158276560653031649249376 (by omega) (by decide) (by decide)

theorem word_13 : Passes 13 113 :=
  passes_of_check _ _ 15824143750155806351709767040287500 2967018287572605477890938076996754 1978025396410898684521280199596128 (by omega) (by decide) (by decide)

theorem word_14 : Passes 14 122 :=
  passes_of_check _ _ 364465730596679188235857005935464844 6154379065002442363105424768340666450 4114979170680205431889174707966625312 (by omega) (by decide) (by decide)

theorem word_15 : Passes 15 131 :=
  passes_of_check _ _ 521421840078283681299929436953658921356 3430245696206945428731857508393248172114 1492850334449786305382206773561384289824 (by omega) (by decide) (by decide)

theorem word_16 : Passes 16 139 :=
  passes_of_check _ _ 400563238536657084801812546573940289736996 806576317053404749472420492796456379959890 186657019318102112071749352670125924426888 (by omega) (by decide) (by decide)

theorem word_17 : Passes 17 149 :=
  passes_of_check _ _ 1118370932633297337184900191810923243198685796 118530585129459111019440129973060991569122570 190346174943203432853945647665510901614938256 (by omega) (by decide) (by decide)

theorem word_18 : Passes 18 158 :=
  passes_of_check _ _ 282733096425519079437429328766380711081181471500 424077343893079439495276140858872110359987393682 23940378346852940169136946732888688386797406304 (by omega) (by decide) (by decide)

theorem word_19 : Passes 19 167 :=
  passes_of_check _ _ 289518690739731534746631672565706016881211420992268 2741654268368669861212578056546384087430401065200 81884074148610942452299066553116052063276908944386 (by omega) (by decide) (by decide)

theorem word_20 : Passes 20 176 :=
  passes_of_check _ _ 5613536779810218328049548305491504193446468220027120 18243994534383209566161031992847388628701013125153548 167704411294042679400582798095449755130194908927769602 (by omega) (by decide) (by decide)

theorem word_21 : Passes 21 184 :=
  passes_of_check _ _ 9486877157741216742218338739501913993830289803993727756 36869709569256989090467484521330515450578309723450179824 2683270580710237634781281607977464431391052382431362050 (by omega) (by decide) (by decide)

theorem word_22 : Passes 22 194 :=
  passes_of_check _ _ 9518478107344396960378244192919883234091246029655423852940 26120842705295197171536826249818414903440908981186014038610 14577493070453851978771244942923033191286688544870838211616 (by omega) (by decide) (by decide)

theorem word_23 : Passes 23 203 :=
  passes_of_check _ _ 19904892093153627678766342199579643701878022820852581682917772 4121423504121432914047468604657690127701918371902703104836178 1684693110868783815857582673221267810775306707769400577068064 (by omega) (by decide) (by decide)

theorem word_24 : Passes 24 212 :=
  passes_of_check _ _ 10184928834548697452895833159197894659945651473703509598990508428 855927773767113020916918894066038947886877123303378564725951058 2123179850253837863427001407194870432029358328061750743072412704 (by omega) (by decide) (by decide)

theorem word_25 : Passes 25 221 :=
  passes_of_check _ _ 1290977946381531592859398289968791014484274183587409704953963483532 3492291478557216870359550098863026132922193770475410414593567705682 1956717241848911485447805382923090521002818151572323000728371373088 (by omega) (by decide) (by decide)

theorem word_26 : Passes 26 229 :=
  passes_of_check _ _ 1356061598126055241090823462735062077268381460726962785743758850036004 138304790744042392258930616927070022162626004294909223284214065613394 231070197827543313508934885907124263681769778020724629762658140300424 (by omega) (by decide) (by decide)

theorem word_27 : Passes 27 239 :=
  passes_of_check _ _ 683926993160747960111604436713585125891555566185826910059936705944494476 1025911090200750729300341537223716943211767789763288360322265874696325714 57008981416885640171351526805616446724160540926503687739403620651799584 (by omega) (by decide) (by decide)

theorem word_28 : Passes 28 248 :=
  passes_of_check _ _ 87501655124071074643789138952278508774072792967905544780233391379712598796 131252482686106611965683708428417763161109189684591044556001578750604252306 685871559356355090137175472999678008168489772547820317222027404931504474208 (by omega) (by decide) (by decide)

theorem word_29 : Passes 29 257 :=
  passes_of_check _ _ 233281180270978011688718486651236447740098165384080021987163777357068498305264 153861496202002956302937508169824674822127190176132063599083843918673039873290 76025680476283813702627945213690508850854583102350170571582714755910980381188 (by omega) (by decide) (by decide)

theorem word_30 : Passes 30 266 :=
  passes_of_check _ _ 111214709718401700214201900195797186042051071524088590625887881105883468164202736 2432821782146200024916470718082092445625721267741285254481934104114113163056394 123494667257475667988355006383913556795820135803401999272439316838208508175329796 (by omega) (by decide) (by decide)

theorem word_31 : Passes 31 274 :=
  passes_of_check _ _ 14232007384746022796556750302385050868124959518779367573010647851366068627042140400 46254024000424574088809438482751415321404724639458036448338259534547664923104690956 222371496883436580866995803098499643045529562141956017770230418427025362515934210 (by omega) (by decide) (by decide)

theorem word_32 : Passes 32 284 :=
  passes_of_check _ _ 14573574693327081088802410202104640002943770640237155046771783690223524385667249275120 47364117753313013538607833156840080009384566876104391037232836389136918875961568576268 227712104583235642012537659407885000228681333326918596053377032284493864937854090242 (by omega) (by decide) (by decide)

theorem word_33 : Passes 33 293 :=
  passes_of_check _ _ 24633543866497295654709136474338617973604367508057409182872083762823428561619065644388492 5133658235385314789479359532391406147576161957815371744861116358592756501558607695399506 2061485028343734653755967874666509645248664185157472988456494399746022745624462694327584 (by omega) (by decide) (by decide)

theorem word_34 : Passes 34 302 :=
  passes_of_check _ _ 8415094184494681425696659858070520350361488517331960823392214614540507510348499647082148236 4727073406718388153896444073650538593037096774115311807443812985992298750480386053665999442 3154120219462819110554461575553966345013161857880217374253095994302244137277807948719031328 (by omega) (by decide) (by decide)

theorem word_35 : Passes 35 311 :=
  passes_of_check _ _ 539354557361742186934662639578462187116379533276822363209228481846391616588152418268421951884 5381980471652938695081712081883640130818870398053434098969166227475572001778362532118932310610 2422364330051374127339178818262710629731564609125418420427236571233582185464112198139841389600 (by omega) (by decide) (by decide)

theorem word_36 : Passes 36 319 :=
  passes_of_check _ _ 935407813402699290589406420438924225865302259099174127701036487735443111332347480503260314460272 1171347728353261776701258816003246146882127051506238986101673938253367733904349202538976960975244 29231494164949015104356469727381741855275211751239656144331181833408880543943866980724811501058 (by omega) (by decide) (by decide)

theorem word_37 : Passes 37 329 :=
  passes_of_check _ _ 423338849958002307943064947183947802930966661933241679985499282262630096246694162049736702414958988 119732199988121864872786045668325732552615969844202201890165773563599962592805914860380138630135920 1644179674836887751556651234265347829869586799115768554550105550583722940359875846313396335977958914 (by omega) (by decide) (by decide)

theorem word_38 : Passes 38 338 :=
  passes_of_check _ _ 433490164950832972099422332021349011851157043475549141995415854474849317569246488992713774196328771980 36133734755790321991577854949381813526820465376577842175880119413042433614796716057503697848607787602 650248471382278811187720953313491313682845239765197783278698576594004184406037267640221274590866998304 (by omega) (by decide) (by decide)

theorem word_39 : Passes 39 347 :=
  passes_of_check _ _ 449288199810463447071782696148576875065668080437948573824510564042088904876614095100019636043845878358628 47617826663203731921572979018240663626300353983950860698136174831653123764508983336676871873638596891914 76468627523850698909349548658704196507172812870170846411750470972988690380998123580808130360046946388112 (by omega) (by decide) (by decide)

theorem word_40 : Passes 40 356 :=
  passes_of_check _ _ 227167284500124645391482298137128187475331869623142993148131868942504030461210110763987124968806895004967692 47312729182640827312945406650894772248669079110136358645604178120134052164168109780419832558671959228221522 19087809163963680781757369810644168697959369880260632044675324378888045513947834888555417270617233645802656 (by omega) (by decide) (by decide)

theorem word_41 : Passes 41 364 :=
  passes_of_check _ _ 4405668548046529647657551350845387211697230720633746535093862446222749266505417341994303166851007666113183984 47067225654965318879960258856461313519217582114843958730862123335462577561127258441025738950526211144274171146 23680468445750814764845568889952084145107028729588530596677325307345361976034794407818325830935379686634564100 (by omega) (by decide) (by decide)

theorem word_42 : Passes 42 374 :=
  passes_of_check _ _ 58634161464682326356455800259403793709429825930214951449202222578546077577453976539881596727214776349829019255564 18040919136427982680556239759083155547487009936050589170872169467435954995387758489837652608905637544791462314224 281962751222658174470460177106046456129529896362284903262118509185392762113754445699239442951686966329963723778 (by omega) (by decide) (by decide)

theorem word_43 : Passes 43 383 :=
  passes_of_check _ _ 36948403617230358492487225565625054075786387347232885937445888302870355923890883815857995620321358198821624526864624 1635534546335320123307444269054979202334867435705811457204602592752287539379714836108477501422133243890021687121162 818068032828800596484370265463580526958484487526749273297802508623078308226611959447793133141424198094981776321028 (by omega) (by decide) (by decide)

theorem word_44 : Passes 44 392 :=
  passes_of_check _ _ 650808338233793893037474782403798119161812506974407390437627043101608904904961550749866042510257131858645578190041484 11713795415110685346222659491387440800050590045873939836523803248987798516092942482932121779344767723307358804139657810 7809223419209494117426734257482291348988423953629961467028095930884402126008667799362116500646051952926989148707390496 (by omega) (by decide) (by decide)

theorem word_45 : Passes 45 401 :=
  passes_of_check _ _ 999084774259815823378778251072593879948993312701782906749957489137750568042230224112660404542910470496033965346598732556 9047333364066403172182735120955607537715617548868689707042218588026115203146917958473464397115208189627990417552868049136 282581374021415363062163315983846079654212309746421437530461348998724716878216595932456611462432665619588304991523191810 (by omega) (by decide) (by decide)

theorem word_46 : Passes 46 409 :=
  passes_of_check _ _ 682380395553295272615632488773297529037433527127276485484377034097590761182817492233893383898485918318793344170605773468044 1705950846530085376599856547997124407156939533367452076767751496549818880573944472314234774562681770021006725591918509640274 255892633077613746592172195360662223119245671362396314886466650450213523188483418752628683297693451050564778337569150108704 (by omega) (by decide) (by decide)

theorem word_47 : Passes 47 419 :=
  passes_of_check _ _ 1037218139419261092232824356818691927038549367368679931293029421244485007527261225115452351212724946984941249465103205947289996 1408433052471578705235074309280943610492139831415341228195239321260266489761991803341516427752111279194072509522212366781074002 262034056274018463839146435602594641606456382637674714701652722939214623614678244043006226996237580556719845467180102885868576 (by omega) (by decide) (by decide)

theorem word_48 : Passes 48 428 :=
  passes_of_check _ _ 796837624703342686916963607173085639110764907292756669693554275811621619512458076998880286385846801253246347555369077466873499940 218181730573534307132025749583106648638281598606612747969832102218131413100236348856431479593631424539084216365143653487020165714 371315491783530435740217735315349563969172031788538869921853412277557621290118385664675437072591563256365041560189054960593413256 (by omega) (by decide) (by decide)

theorem word_49 : Passes 49 437 :=
  passes_of_check _ _ 665744304788412415645765311833468696305869653024628211818418171295777219930669387168209267973455697275269977550704047795355831746672 34344634525174487575643105608410429141112637803422084463421753317598453394311812626742064264029974833133908225140212673904860995980 9714502381341700830665613698750302632745600468158746961802848023967381473258959703282115725174059884528264230275053918956691660290 (by omega) (by decide) (by decide)

/-- The value of `S(3;2,2,k)` given by Ahmed, Boza and Revuelta (not proved here). -/
def S (k : ℕ) : ℕ := if k % 5 = 1 then 9 * k - 5 else 9 * k - 4

lemma Passes.mono {k N M : ℕ} (h : Passes k N) (hM : M ≤ N) : Passes k M := by
  obtain ⟨c, h1, h2, h3⟩ := h
  exact ⟨c, fun x y a b d => h1 x y a b (by omega), fun x y a b d => h2 x y a b (by omega),
    fun x y z a b e d => h3 x y z a b e (by omega)⟩

/-- For every `k ≥ 6` other than 10, 11, 12 the single equation admits a colouring of `{1, …, S k}`. -/
theorem single_equation_fails_all (k : ℕ) (hk : 6 ≤ k) (h10 : k ≠ 10) (h11 : k ≠ 11)
    (h12 : k ≠ 12) : Passes k (S k) := by
  rcases Nat.lt_or_ge k 50 with h | h
  · interval_cases k
    · exact word_6
    · exact word_7
    · exact word_8
    · exact word_9
    · exact absurd rfl h10
    · exact absurd rfl h11
    · exact absurd rfl h12
    · exact word_13
    · exact word_14
    · exact word_15
    · exact word_16
    · exact word_17
    · exact word_18
    · exact word_19
    · exact word_20
    · exact word_21
    · exact word_22
    · exact word_23
    · exact word_24
    · exact word_25
    · exact word_26
    · exact word_27
    · exact word_28
    · exact word_29
    · exact word_30
    · exact word_31
    · exact word_32
    · exact word_33
    · exact word_34
    · exact word_35
    · exact word_36
    · exact word_37
    · exact word_38
    · exact word_39
    · exact word_40
    · exact word_41
    · exact word_42
    · exact word_43
    · exact word_44
    · exact word_45
    · exact word_46
    · exact word_47
    · exact word_48
    · exact word_49
  · have h50 : Passes k (10 * k - 19) := single_equation_fails k h
    exact h50.mono (by unfold S; split_ifs <;> omega)

end SingleGreen

#print axioms SingleGreen.single_equation_fails
#print axioms SingleGreen.single_equation_fails_all
