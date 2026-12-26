/-! The checker: core Lean only, so that it can be compiled to native code. See `KravitzSound.lean` for the theorems about it. -/

namespace KravitzCheck

/-- `2^21 - 1`. -/
def mask : Nat := 2097151

/-- `2^42`; a constant, so that the compiled code does not read the numeral every time. -/
@[noinline] def top : Nat := 4398046511104

/-- `2^63 - 1`. -/
@[noinline] def low63 : Nat := 9223372036854775807

/-- Number of ones of a number, by recursion. -/
def popSpec : Nat → Nat → Nat
  | 0, _ => 0
  | k + 1, x => popSpec k x + (x.testBit k).toNat

/-- Table of the numbers of ones of the numbers below `2^11`. -/
def popTable : Array Nat := Array.ofFn (n := 2048) fun i => popSpec 11 i.val

/-- Number of ones of a number below `2^22`. -/
@[inline] def pop (x : Nat) : Nat := popTable[x &&& 2047]! + popTable[x >>> 11]!

/-- Upper bound for the number of elements in the next `m` places: words of 21 places, greedy choice of the free places.
The forbidden places are in `G` (the next `j` words) and `F` (the places after these words); `p1`, `p2` are the choices in
the last two words. `true` means: fewer than `need` elements. The first argument bounds the recursion. -/
def cut (f : Array Nat) : Nat → Nat → Nat → Nat → Nat → Nat → Nat → Nat → Bool
  | 0, _, _, _, _, _, _, _ => false
  | k + 1, 0, _, F, p1, p2, m, need => cut f k 3 (F &&& low63) (F >>> 63) p1 p2 m need
  | k + 1, j + 1, G, F, p1, p2, m, need =>
    let c := mask ^^^ ((G &&& mask) ||| p1 ||| p2)
    let s := pop c
    if need ≤ s then false
    else if f[m - 21]! < need - s then true
    else cut f k j (G >>> 21) F c p1 (m - 21) (need - s)

/-- `true` means: fewer than `need` elements in the next `m` places. Bits of `R`: distances to the chosen elements;
bits of `Q`: the forbidden places `42 - 2d`; bits of `F`: places that are forbidden. -/
def go (f : Array Nat) : Nat → Nat → Nat → Nat → Nat → Bool
  | 0, need, _, _, _ => 0 < need
  | m + 1, need, R, Q, F =>
    if f[m + 1]! < need then true
    else if F % 2 = 1 then go f m need (R <<< 1) (Q >>> 2) (F >>> 1)
    else if cut f 31 0 0 F 0 0 (m + 1) need then true
    else if need = 0 then false
    else
      let R1 := R ||| 1
      let Q1 := Q ||| top
      let F1 := F ||| (R1 <<< 42) ||| (Q1 ||| 2097152)
      (F1.testBit m || go f m (need - 1) (R1 <<< 1) (Q1 >>> 2) (F1 >>> 1)) &&
        go f m need (R <<< 1) (Q >>> 2) (F >>> 1)

/-- The step for one length `n`: the value does not fall, and it grows by one or the search finds that it does not grow.
The search starts after the choice of the first place; the 21 places after the window are forbidden. -/
def step (f : Array Nat) (n : Nat) : Bool :=
  f[n - 1]! ≤ f[n]! &&
    (f[n - 1]! + 1 ≤ f[n]! ||
      (let F1 := (mask <<< n) ||| (1 <<< 42) ||| (top ||| 2097152)
       F1.testBit (n - 1) || go f (n - 1) f[n]! 2 (top >>> 2) (F1 >>> 1)))

/-- All lengths `a ≤ n < a + k`. -/
def steps (f : Array Nat) (a : Nat) : Nat → Bool
  | 0 => true
  | k + 1 => steps f a k && step f (a + k)

/-- The values for the lengths 0, 1, …, 462. Nothing about them is assumed. -/
def table : Array Nat :=
  #[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 21, 21, 21, 21, 21, 21, 21,
   21, 21, 21, 21, 21, 21, 21, 21, 21, 21, 21, 21, 21, 21, 21, 21, 21, 21, 21, 21, 21, 21, 21, 21, 21, 21, 21,
   21, 21, 21, 21, 21, 21, 21, 21, 22, 23, 23, 24, 24, 25, 25, 26, 26, 27, 27, 28, 28, 28, 29, 29, 30, 30, 31,
   31, 32, 32, 33, 33, 34, 34, 35, 35, 36, 36, 37, 37, 38, 38, 39, 39, 40, 40, 41, 41, 42, 42, 42, 42, 42, 42,
   42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42, 42,
   42, 42, 42, 42, 42, 42, 42, 42, 42, 43, 43, 44, 44, 45, 45, 46, 46, 47, 47, 48, 48, 49, 49, 49, 50, 50, 51,
   51, 52, 52, 53, 53, 54, 54, 55, 55, 56, 56, 57, 57, 58, 58, 59, 59, 60, 60, 61, 61, 62, 62, 63, 63, 63, 63,
   63, 63, 63, 63, 63, 63, 63, 63, 63, 63, 63, 63, 63, 63, 63, 63, 63, 63, 63, 63, 63, 63, 63, 63, 63, 63, 63,
   63, 63, 63, 63, 63, 63, 63, 63, 63, 63, 63, 63, 64, 64, 65, 65, 66, 66, 67, 67, 68, 68, 69, 69, 70, 70, 71,
   71, 72, 72, 73, 73, 74, 74, 75, 75, 76, 76, 77, 77, 78, 78, 79, 79, 80, 80, 81, 81, 82, 82, 83, 83, 84, 84,
   84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 84,
   84, 84, 84, 84, 84, 84, 84, 84, 84, 84, 85, 85, 85, 86, 86, 86, 86, 87, 87, 87, 88, 88, 89, 89, 90, 90, 91,
   91, 92, 92, 93, 93, 94, 94, 95, 95, 96, 96, 97, 97, 98, 98, 99, 99, 100, 100, 101, 101, 102, 102, 103, 103,
   104, 104, 105, 105, 105, 105, 105, 105, 105, 105, 105, 105, 105, 105, 105, 105, 105, 105, 105, 105, 105,
   105, 105, 105, 105, 105, 105, 105, 105, 105, 105, 105, 105, 105, 105, 106, 106, 106, 107, 107, 107, 107,
   108, 108, 108, 108, 109, 109, 109, 110, 110, 110, 110, 111, 111, 111, 111, 112, 112, 113, 113, 114, 114,
   115, 115, 116, 116, 117, 117, 118, 118, 119, 119, 120, 120, 121, 121, 122, 122, 123, 123, 124, 124, 125,
   125, 126, 126, 126, 126, 126, 126, 126, 126, 126, 126, 126, 126, 126, 126, 126, 126, 126, 126, 126, 126,
   126, 126, 126, 126, 126, 126, 126]

end KravitzCheck
