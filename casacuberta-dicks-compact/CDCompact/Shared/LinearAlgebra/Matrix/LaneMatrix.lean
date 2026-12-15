/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
import TauCeti.Data.Nat.BitField

/-!
# Lane-packed square matrices over `ZMod p`

A square matrix of size `n` over `ZMod p` is stored in one natural number, entry `(i, j)` (a
number below `p`) in the *lane* `n * i + j`, a bit field of width `LaneMatrix.width p n`. The
lanes are wide enough (`dataBits p n` data bits plus one guard bit) for a sum of `n` products of
two entries, so that the matrix product is computed by `n` multiplications of natural numbers
without carries between lanes, as for TauCeti's `BitMatrix`: column `j` of the left factor, with
its entry of row `i` in lane `n * i`, times row `j` of the right factor. The `n` partial products
are added up as natural numbers, and the lanes are reduced modulo `p` by a SWAR loop of
conditional subtractions of `p * 2 ^ t` (the guard bit of each lane records the comparison).
Everything uses only `+`, `-`, `*`, `/`, `%`, `^`, `&&&`, `>>>` and `log2` of natural numbers,
which the kernel evaluates on GMP numbers, so that equations between words in packed matrices are
checked by `decide +kernel`.

## Main definitions

* `Nat.lanes w L f`: the natural number `∑ i < L, f i * 2 ^ (w * i)`, with lane `i` equal to
  `f i` (`Nat.bitField_lanes`).
* `LaneMatrix p n`: the packed matrices, a monoid with decidable equality.
* `LaneMatrix.ofNat`: the packed matrix with lanes the lanes of a natural number reduced mod `p`.
* `LaneMatrix.toMatrix`, `LaneMatrix.toMatrixHom`, `LaneMatrix.toGL`.

## Main results

* `LaneMatrix.toMatrix_mul`, `LaneMatrix.toMatrix_one`, `LaneMatrix.toMatrix_injective`.
-/

open Finset

namespace Nat

/-! ### Natural numbers given by their lanes -/

/-- The natural number with lane `i` (bit field of width `w`) equal to `f i` for `i < L`. -/
def lanes (w L : ℕ) (f : ℕ → ℕ) : ℕ :=
  ∑ i ∈ range L, f i * 2 ^ (w * i)

theorem lanes_zero (w : ℕ) (f : ℕ → ℕ) : lanes w 0 f = 0 := by simp [lanes]

theorem lanes_succ (w L : ℕ) (f : ℕ → ℕ) :
    lanes w (L + 1) f = lanes w L f + f L * 2 ^ (w * L) :=
  sum_range_succ _ _

theorem lanes_congr {w L : ℕ} {f g : ℕ → ℕ} (h : ∀ i < L, f i = g i) :
    lanes w L f = lanes w L g :=
  sum_congr rfl fun i hi ↦ by rw [h i (mem_range.mp hi)]

theorem lanes_add (w L : ℕ) (f g : ℕ → ℕ) :
    lanes w L (fun i ↦ f i + g i) = lanes w L f + lanes w L g := by
  simp only [lanes, add_mul, sum_add_distrib]

theorem lanes_sum {ι : Type*} (s : Finset ι) (w L : ℕ) (f : ι → ℕ → ℕ) :
    lanes w L (fun i ↦ ∑ j ∈ s, f j i) = ∑ j ∈ s, lanes w L (f j) := by
  simp only [lanes, sum_mul]
  exact sum_comm

theorem mul_lanes (c w L : ℕ) (f : ℕ → ℕ) : c * lanes w L f = lanes w L (fun i ↦ c * f i) := by
  simp only [lanes, mul_sum, mul_assoc]

theorem lanes_tsub {w L : ℕ} {f g : ℕ → ℕ} (h : ∀ i < L, g i ≤ f i) :
    lanes w L (fun i ↦ f i - g i) = lanes w L f - lanes w L g := by
  simp only [lanes, tsub_mul]
  exact sum_tsub_distrib _ fun i hi ↦ Nat.mul_le_mul_right _ (h i (mem_range.mp hi))

theorem lanes_lt {w L : ℕ} {f : ℕ → ℕ} (hf : ∀ i < L, f i < 2 ^ w) :
    lanes w L f < 2 ^ (w * L) := by
  induction L with
  | zero => simp [lanes]
  | succ L ih =>
    rw [lanes_succ]
    have h1 := ih fun i hi ↦ hf i (by omega)
    have h2 : f L + 1 ≤ 2 ^ w := hf L (by omega)
    have h3 : 2 ^ (w * (L + 1)) = 2 ^ w * 2 ^ (w * L) := by
      rw [Nat.mul_succ, pow_add, Nat.mul_comm]
    calc lanes w L f + f L * 2 ^ (w * L) < 2 ^ (w * L) + f L * 2 ^ (w * L) := by omega
      _ = (f L + 1) * 2 ^ (w * L) := by ring
      _ ≤ 2 ^ w * 2 ^ (w * L) := Nat.mul_le_mul_right _ h2
      _ = 2 ^ (w * (L + 1)) := h3.symm

/-- A number below `2 ^ w` has a single lane. -/
theorem bitField_of_lt {w v : ℕ} (hv : v < 2 ^ w) (k : ℕ) :
    bitField w v k = if k = 0 then v else 0 := by
  unfold bitField
  split_ifs with hk
  · subst hk; simp [Nat.mod_eq_of_lt hv]
  · have : 2 ^ w ≤ 2 ^ (w * k) := Nat.pow_le_pow_right two_pos (Nat.le_mul_of_pos_right w (by omega))
    rw [Nat.div_eq_of_lt (lt_of_lt_of_le hv this), Nat.zero_mod]

theorem bitField_add_mul_two_pow {w L x : ℕ} (y k : ℕ) (hx : x < 2 ^ (w * L)) :
    bitField w (x + y * 2 ^ (w * L)) k =
      if k < L then bitField w x k else bitField w y (k - L) := by
  unfold bitField
  split_ifs with hk
  · obtain ⟨d, rfl⟩ : ∃ d, L = k + d + 1 := ⟨L - k - 1, by omega⟩
    have e : y * 2 ^ (w * (k + d + 1)) = (y * 2 ^ (w * d) * 2 ^ w) * 2 ^ (w * k) := by
      rw [show w * (k + d + 1) = w * d + w + w * k by ring, pow_add, pow_add]; ring
    rw [e, Nat.add_mul_div_right _ _ (Nat.two_pow_pos _), Nat.add_mul_mod_self_right]
  · have e : 2 ^ (w * k) = 2 ^ (w * L) * 2 ^ (w * (k - L)) := by
      rw [← pow_add, show w * L + w * (k - L) = w * k by
        rw [← Nat.mul_add, Nat.add_sub_cancel' (by omega)]]
    rw [e, ← Nat.div_div_eq_div_mul, Nat.add_mul_div_right _ _ (Nat.two_pow_pos _),
      Nat.div_eq_of_lt hx, Nat.zero_add]

/-- **The lanes of `lanes w L f`** are the values of `f`, when they fit in `w` bits. -/
theorem bitField_lanes {w L : ℕ} {f : ℕ → ℕ} (hf : ∀ i < L, f i < 2 ^ w) (k : ℕ) :
    bitField w (lanes w L f) k = if k < L then f k else 0 := by
  induction L with
  | zero => simp [lanes]
  | succ L ih =>
    rw [lanes_succ, bitField_add_mul_two_pow _ _ (lanes_lt fun i hi ↦ hf i (by omega)),
      bitField_of_lt (hf L (by omega))]
    by_cases hk : k < L
    · rw [ite_eq_left hk, ih (fun i hi ↦ hf i (by omega)), ite_eq_left hk, ite_eq_left (by omega)]
    · rw [ite_eq_right hk]
      by_cases hk' : k = L
      · subst hk'; simp
      · rw [ite_eq_right (by omega), ite_eq_right (by omega)]

theorem eq_of_bitField_eq {w M N : ℕ} (hw : 0 < w) (h : ∀ i, bitField w M i = bitField w N i) :
    M = N := by
  refine eq_of_testBit_eq fun b ↦ ?_
  have hb : b = w * (b / w) + b % w := (Nat.div_add_mod b w).symm
  have hM := testBit_bitField w M (b / w) (b % w)
  have hN := testBit_bitField w N (b / w) (b % w)
  rw [← hb, h, decide_eq_true (Nat.mod_lt b hw), Bool.true_and] at hM
  rw [← hb, decide_eq_true (Nat.mod_lt b hw), Bool.true_and] at hN
  rw [← hM, hN]

theorem bitField_eq_zero_of_lt {w L M k : ℕ} (hM : M < 2 ^ (w * L)) (hk : L ≤ k) :
    bitField w M k = 0 := by
  unfold bitField
  rw [Nat.div_eq_of_lt (lt_of_lt_of_le hM (Nat.pow_le_pow_right two_pos
    (Nat.mul_le_mul_left w hk))), Nat.zero_mod]

/-- A number below `2 ^ (w * L)` is the number with its own lanes. -/
theorem eq_lanes_bitField {w L M : ℕ} (hM : M < 2 ^ (w * L)) :
    M = lanes w L (bitField w M) := by
  rcases Nat.eq_zero_or_pos w with rfl | hw
  · have : M = 0 := by simpa using hM
    subst this; simp [lanes, bitField]
  refine eq_of_bitField_eq hw fun k ↦ ?_
  rw [bitField_lanes (fun i _ ↦ bitField_lt w M i)]
  split_ifs with hk
  · rfl
  · exact bitField_eq_zero_of_lt hM (by omega)

theorem bitField_and (w M N i : ℕ) :
    bitField w (M &&& N) i = bitField w M i &&& bitField w N i := by
  refine eq_of_testBit_eq fun k ↦ ?_
  simp only [testBit_bitField, testBit_and]
  cases decide (k < w) <;> simp

theorem bitField_shiftRight (w M j i : ℕ) :
    bitField w (M >>> (w * j)) i = bitField w M (i + j) := by
  unfold bitField
  rw [shiftRight_eq_div_pow, Nat.div_div_eq_div_mul, ← pow_add, ← Nat.mul_add, Nat.add_comm j]

/-- Lane `k` of a lane of width `w * m` is lane `m * i + k` of width `w`. -/
theorem bitField_bitField {w m k : ℕ} (M i : ℕ) (hk : k < m) :
    bitField w (bitField (w * m) M i) k = bitField w M (m * i + k) := by
  refine eq_of_testBit_eq fun b ↦ ?_
  simp only [testBit_bitField]
  by_cases hb : b < w
  · have h1 : w * k + b < w * m := by
      have : w * (k + 1) ≤ w * m := Nat.mul_le_mul_left w hk
      rw [Nat.mul_succ] at this; omega
    have h2 : w * m * i + (w * k + b) = w * (m * i + k) + b := by ring
    simp [hb, h1, h2]
  · simp [hb]

/-- `2 ^ (w * i)` as lanes. -/
theorem two_pow_eq_lanes {w L i : ℕ} (hi : i < L) :
    2 ^ (w * i) = lanes w L (fun k ↦ if k = i then 1 else 0) := by
  simp only [lanes, ite_mul, one_mul, zero_mul, sum_ite_eq', mem_range, hi, ite_true]

/-- The number with all lanes `1`, computed by a division. -/
def ones (w L : ℕ) : ℕ := (2 ^ (w * L) - 1) / (2 ^ w - 1)

theorem ones_eq_lanes {w : ℕ} (hw : 0 < w) (L : ℕ) : ones w L = lanes w L (fun _ ↦ 1) := by
  have h2 : 2 ≤ 2 ^ w := by
    calc 2 = 2 ^ 1 := rfl
      _ ≤ 2 ^ w := Nat.pow_le_pow_right two_pos hw
  simp only [ones, lanes, one_mul, pow_mul]
  exact (Nat.geomSum_eq h2 L).symm

end Nat

namespace Nat

theorem foldl_range_add_eq_sum (f : ℕ → ℕ) (n : ℕ) :
    (List.range n).foldl (fun acc j ↦ acc + f j) 0 = ∑ j ∈ range n, f j := by
  induction n with
  | zero => simp
  | succ n ih => rw [List.range_succ, List.foldl_append, ih, sum_range_succ]; rfl

/-- The bits of a number given by its lanes. -/
theorem testBit_lanes {w L : ℕ} {f : ℕ → ℕ} (hw : 0 < w) (hf : ∀ i < L, f i < 2 ^ w) (b : ℕ) :
    (lanes w L f).testBit b = (decide (b / w < L) && (f (b / w)).testBit (b % w)) := by
  have h := testBit_bitField w (lanes w L f) (b / w) (b % w)
  rw [Nat.div_add_mod, decide_eq_true (Nat.mod_lt b hw), Bool.true_and,
    bitField_lanes hf] at h
  rw [← h]
  split_ifs with hb <;> simp [hb]

theorem testBit_of_lt_two_pow_succ {x w : ℕ} (hx : x < 2 ^ (w + 1)) :
    x.testBit w = decide (2 ^ w ≤ x) := by
  rw [testBit_eq_decide_div_mod_eq]
  have h2 : x / 2 ^ w < 2 := by
    rw [Nat.div_lt_iff_lt_mul (Nat.two_pow_pos w)]; rw [pow_succ] at hx; omega
  by_cases h : 2 ^ w ≤ x
  · have : 1 ≤ x / 2 ^ w := (Nat.le_div_iff_mul_le (Nat.two_pow_pos w)).mpr (by simpa using h)
    simp [h, show x / 2 ^ w = 1 by omega]
  · simp [h, Nat.div_eq_of_lt (by omega : x < 2 ^ w)]

end Nat

open Nat

namespace LaneMatrix

/-- The data bits of a lane: a sum of `n` products of two numbers below `p` is below
`2 ^ dataBits p n`. -/
def dataBits (p n : ℕ) : ℕ := Nat.log2 (n * (p - 1) ^ 2) + 1

/-- The width of a lane: the data bits and one guard bit. -/
def width (p n : ℕ) : ℕ := dataBits p n + 1

theorem lt_two_pow_dataBits (p n : ℕ) : n * (p - 1) ^ 2 < 2 ^ dataBits p n := Nat.lt_log2_self

theorem width_eq (p n : ℕ) : width p n = dataBits p n + 1 := rfl

theorem le_two_pow_dataBits {p n : ℕ} (hn : 0 < n) : p ≤ 2 ^ dataBits p n := by
  have h := lt_two_pow_dataBits p n
  have : p - 1 ≤ n * (p - 1) ^ 2 :=
    le_trans (Nat.le_self_pow two_ne_zero _) (Nat.le_mul_of_pos_left _ hn)
  omega

theorem two_pow_dataBits_lt (p n : ℕ) : 2 ^ dataBits p n < 2 ^ width p n :=
  Nat.pow_lt_pow_right one_lt_two (by simp [width])

/-! ### Reduction of the lanes modulo `p` -/

/-- **One conditional subtraction.** For lanes of width `w + 1` holding values below `2 ^ w`,
subtract `c ≤ 2 ^ w` from each lane whose value is at least `c`: the guard bit `w` of
`value + 2 ^ w - c` records the comparison. -/
def condSub (w L c M : ℕ) : ℕ :=
  M - c * ((M + (2 ^ w - c) * Nat.ones (w + 1) L) >>> w &&& Nat.ones (w + 1) L)

/-- The conditional subtraction of `p * 2 ^ t`, when it fits in the data bits. -/
def stepAt (p w L t M : ℕ) : ℕ :=
  if p * 2 ^ t ≤ 2 ^ w then condSub w L (p * 2 ^ t) M else M

/-- The conditional subtractions of `p * 2 ^ t` for `t` from the given value down to `0`. -/
def reduceAux (p w L : ℕ) : ℕ → ℕ → ℕ
  | 0, M => stepAt p w L 0 M
  | t + 1, M => reduceAux p w L t (stepAt p w L (t + 1) M)

/-- **The canonical form**: the `n * n` lanes of `M`, cut to their data bits and reduced modulo
`p`. -/
def canon (p n M : ℕ) : ℕ :=
  reduceAux p (dataBits p n) (n * n) (dataBits p n)
    (M &&& (2 ^ dataBits p n - 1) * Nat.ones (width p n) (n * n))

theorem condSub_lanes {w L c : ℕ} {g : ℕ → ℕ} (hc : c ≤ 2 ^ w) (hg : ∀ i < L, g i < 2 ^ w) :
    condSub w L c (lanes (w + 1) L g) =
      lanes (w + 1) L (fun i ↦ if c ≤ g i then g i - c else g i) := by
  have hW : 0 < w + 1 := Nat.succ_pos w
  have hpow : 2 ^ w < 2 ^ (w + 1) := Nat.pow_lt_pow_right one_lt_two (by omega)
  have h1 : (1 : ℕ) < 2 ^ (w + 1) := Nat.one_lt_two_pow (by omega)
  have hX : lanes (w + 1) L g + (2 ^ w - c) * Nat.ones (w + 1) L =
      lanes (w + 1) L (fun i ↦ g i + (2 ^ w - c)) := by
    rw [ones_eq_lanes hW, mul_lanes, lanes_add]; simp
  have hXlt : ∀ i < L, g i + (2 ^ w - c) < 2 ^ (w + 1) := fun i hi ↦ by
    have := hg i hi; rw [pow_succ]; omega
  have hG : (lanes (w + 1) L (fun i ↦ g i + (2 ^ w - c)) >>> w &&& Nat.ones (w + 1) L) =
      lanes (w + 1) L (fun i ↦ if c ≤ g i then 1 else 0) := by
    rw [ones_eq_lanes hW]
    refine eq_of_testBit_eq fun b ↦ ?_
    rw [testBit_and, testBit_shiftRight, testBit_lanes (f := fun _ ↦ 1) hW (fun _ _ ↦ h1),
      testBit_lanes (f := fun i ↦ g i + (2 ^ w - c)) hW hXlt,
      testBit_lanes (f := fun i ↦ if c ≤ g i then 1 else 0) hW (fun i _ ↦ by split_ifs <;> omega)]
    obtain ⟨q, r, hr, rfl⟩ : ∃ q r, r < w + 1 ∧ b = (w + 1) * q + r :=
      ⟨b / (w + 1), b % (w + 1), Nat.mod_lt _ hW, (Nat.div_add_mod b (w + 1)).symm⟩
    have hq : ((w + 1) * q + r) / (w + 1) = q := by
      rw [Nat.mul_add_div hW, Nat.div_eq_of_lt hr, Nat.add_zero]
    have hrm : ((w + 1) * q + r) % (w + 1) = r := by
      rw [Nat.mul_add_mod, Nat.mod_eq_of_lt hr]
    rw [hq, hrm]
    rcases Nat.eq_zero_or_pos r with rfl | hr0
    · have hq' : (w + ((w + 1) * q + 0)) / (w + 1) = q := by
        rw [Nat.add_zero, Nat.add_comm, Nat.mul_add_div hW, Nat.div_eq_of_lt (by omega),
          Nat.add_zero]
      have hr' : (w + ((w + 1) * q + 0)) % (w + 1) = w := by
        rw [Nat.add_zero, Nat.add_comm, Nat.mul_add_mod, Nat.mod_eq_of_lt (by omega)]
      rw [hq', hr']
      by_cases hqL : q < L
      · rw [testBit_of_lt_two_pow_succ (hXlt q hqL)]
        have := hg q hqL
        by_cases hcg : c ≤ g q
        · simp [hqL, hcg, show 2 ^ w ≤ g q + (2 ^ w - c) by omega]
        · simp [hqL, hcg, show ¬ 2 ^ w ≤ g q + (2 ^ w - c) by omega]
      · simp [hqL]
    · have h1r : (1 : ℕ).testBit r = false := testBit_lt_two_pow (Nat.one_lt_two_pow (by omega))
      have hv : ∀ v : ℕ, v ≤ 1 → v.testBit r = false := fun v hv ↦
        testBit_lt_two_pow (lt_of_le_of_lt hv (Nat.one_lt_two_pow (by omega)))
      rw [h1r, hv _ (by split_ifs <;> omega)]
      simp
  have hle : ∀ i < L, c * (if c ≤ g i then 1 else 0) ≤ g i := fun i _ ↦ by
    split_ifs with h <;> simp [h]
  rw [condSub, hX, hG, mul_lanes, ← lanes_tsub hle]
  exact lanes_congr fun i _ ↦ by split_ifs <;> simp

theorem stepAt_lanes {p w L t : ℕ} {g : ℕ → ℕ}
    (hg : ∀ i < L, g i < 2 ^ w ∧ g i < p * 2 ^ (t + 1)) :
    ∃ g' : ℕ → ℕ, stepAt p w L t (lanes (w + 1) L g) = lanes (w + 1) L g' ∧
      ∀ i < L, g' i < 2 ^ w ∧ g' i < p * 2 ^ t ∧ g' i % p = g i % p := by
  unfold stepAt
  split_ifs with hc
  · refine ⟨_, condSub_lanes hc fun i hi ↦ (hg i hi).1, fun i hi ↦ ?_⟩
    obtain ⟨h1, h2⟩ := hg i hi
    rw [pow_succ, ← Nat.mul_assoc] at h2
    split_ifs with hcg
    · refine ⟨by omega, by omega, ?_⟩
      exact Nat.sub_mul_mod hcg
    · exact ⟨h1, by omega, rfl⟩
  · exact ⟨g, rfl, fun i hi ↦ ⟨(hg i hi).1, by have := (hg i hi).1; omega, rfl⟩⟩

theorem reduceAux_lanes {p w L : ℕ} (t : ℕ) {g : ℕ → ℕ}
    (hg : ∀ i < L, g i < 2 ^ w ∧ g i < p * 2 ^ (t + 1)) :
    reduceAux p w L t (lanes (w + 1) L g) = lanes (w + 1) L (fun i ↦ g i % p) := by
  induction t generalizing g with
  | zero =>
    obtain ⟨g', hg', h'⟩ := stepAt_lanes hg
    rw [reduceAux, hg']
    refine lanes_congr fun i hi ↦ ?_
    obtain ⟨_, h2, h3⟩ := h' i hi
    rw [← h3, Nat.mod_eq_of_lt (by simpa using h2)]
  | succ t ih =>
    obtain ⟨g', hg', h'⟩ := stepAt_lanes hg
    rw [reduceAux, hg', ih fun i hi ↦ ⟨(h' i hi).1, (h' i hi).2.1⟩]
    exact lanes_congr fun i hi ↦ (h' i hi).2.2

/-- **The lanes of the canonical form**: the lanes of `M` cut to their data bits and reduced
modulo `p`. -/
theorem canon_eq (p n M : ℕ) (hp : 0 < p) :
    canon p n M = lanes (width p n) (n * n)
      (fun i ↦ bitField (width p n) M i % 2 ^ dataBits p n % p) := by
  set w := dataBits p n
  have hW : width p n = w + 1 := rfl
  have hmask : (2 ^ w - 1) * Nat.ones (width p n) (n * n) =
      lanes (width p n) (n * n) (fun _ ↦ 2 ^ w - 1) := by
    rw [ones_eq_lanes (by rw [hW]; omega), mul_lanes]; simp
  have hlt : 2 ^ w - 1 < 2 ^ width p n := by
    have : 2 ^ w < 2 ^ width p n := two_pow_dataBits_lt p n
    have := Nat.two_pow_pos w
    omega
  have hand : (M &&& (2 ^ w - 1) * Nat.ones (width p n) (n * n)) =
      lanes (width p n) (n * n) (fun i ↦ bitField (width p n) M i % 2 ^ w) := by
    rw [hmask]
    have hb : (M &&& lanes (width p n) (n * n) (fun _ ↦ 2 ^ w - 1)) < 2 ^ (width p n * (n * n)) :=
      lt_of_le_of_lt Nat.and_le_right (lanes_lt fun _ _ ↦ hlt)
    rw [eq_lanes_bitField hb]
    refine lanes_congr fun i hi ↦ ?_
    rw [bitField_and, bitField_lanes (fun _ _ ↦ hlt), ite_eq_left hi, and_two_pow_sub_one_eq_mod]
  rw [canon, hand, hW, reduceAux_lanes]
  intro i _
  have h1 := Nat.mod_lt (bitField (w + 1) M i) (Nat.two_pow_pos w)
  refine ⟨h1, lt_of_lt_of_le h1 ?_⟩
  calc 2 ^ w ≤ 1 * 2 ^ (w + 1) := by rw [one_mul]; exact Nat.pow_le_pow_right two_pos (by omega)
    _ ≤ p * 2 ^ (w + 1) := Nat.mul_le_mul_right _ hp

/-! ### The packed product -/

/-- The mask of column `0`: the lanes `n * i`, for `i < n`, full. -/
def colMask (p n : ℕ) : ℕ := (2 ^ width p n - 1) * Nat.ones (width p n * n) n

/-- **The unreduced packed product**: the sum over `j` of the natural-number products of column
`j` of `A` (with its entry of row `i` in lane `n * i`) and row `j` of `B`. Lane `n * i + k` of
the result is `∑ j, A i j * B j k`, without carries. -/
def mulRaw (p n A B : ℕ) : ℕ :=
  (List.range n).foldl (fun acc j ↦ acc +
    (A >>> (width p n * j) &&& colMask p n) * (B >>> (width p n * n * j) % 2 ^ (width p n * n))) 0

/-- The natural numbers that are packed matrices: `n * n` lanes holding numbers below `p`. -/
def IsCanon (p n M : ℕ) : Prop :=
  M < 2 ^ (width p n * (n * n)) ∧ ∀ i < n * n, bitField (width p n) M i < p

theorem lt_mul_self_of_lt {n i k : ℕ} (hi : i < n) (hk : k < n) : n * i + k < n * n := by
  have : n * (i + 1) ≤ n * n := Nat.mul_le_mul_left n hi
  rw [Nat.mul_succ] at this; omega

theorem canon_isCanon (p n M : ℕ) (hp : 0 < p) : IsCanon p n (canon p n M) := by
  rw [canon_eq p n M hp]
  have hlt : ∀ i < n * n, bitField (width p n) M i % 2 ^ dataBits p n % p < 2 ^ width p n :=
    fun i hi ↦ by
      have hn : 0 < n := Nat.pos_of_ne_zero fun h ↦ by simp [h] at hi
      have := le_two_pow_dataBits (p := p) hn
      have := two_pow_dataBits_lt p n
      have := Nat.mod_lt (bitField (width p n) M i % 2 ^ dataBits p n) hp
      omega
  refine ⟨lanes_lt hlt, fun i hi ↦ ?_⟩
  rw [bitField_lanes hlt, ite_eq_left hi]
  exact Nat.mod_lt _ hp

theorem bitField_canon (p n M : ℕ) (hp : 0 < p) {i k : ℕ} (hi : i < n) (hk : k < n) :
    bitField (width p n) (canon p n M) (n * i + k) =
      bitField (width p n) M (n * i + k) % 2 ^ dataBits p n % p := by
  have hn : 0 < n := by omega
  rw [canon_eq p n M hp, bitField_lanes, ite_eq_left (lt_mul_self_of_lt hi hk)]
  intro j _
  have := le_two_pow_dataBits (p := p) hn
  have := two_pow_dataBits_lt p n
  have := Nat.mod_lt (bitField (width p n) M j % 2 ^ dataBits p n) hp
  omega

section mulRaw

variable {p n A B : ℕ}

theorem lt_two_pow_width_of_isCanon (hA : IsCanon p n A) {i : ℕ} (hi : i < n * n) :
    bitField (width p n) A i < 2 ^ width p n := by
  have hn : 0 < n := Nat.pos_of_ne_zero fun h ↦ by simp [h] at hi
  have := le_two_pow_dataBits (p := p) hn
  have := two_pow_dataBits_lt p n
  have := hA.2 i hi
  omega

/-- Column `j` of a packed matrix, with its entry of row `i` in lane `n * i`. -/
theorem column_eq (A : ℕ) {j : ℕ} (hj : j < n) :
    (A >>> (width p n * j) &&& colMask p n) =
      lanes (width p n * n) n (fun i ↦ bitField (width p n) A (n * i + j)) := by
  set W := width p n
  have hW : 0 < W := Nat.succ_pos _
  have hWn : 0 < W * n := Nat.mul_pos hW (by omega)
  have hlt : 2 ^ W - 1 < 2 ^ (W * n) := by
    have : 2 ^ W ≤ 2 ^ (W * n) := Nat.pow_le_pow_right two_pos (Nat.le_mul_of_pos_right W (by omega))
    have := Nat.two_pow_pos W
    omega
  have hcm : colMask p n = lanes (W * n) n (fun _ ↦ 2 ^ W - 1) := by
    rw [colMask, ones_eq_lanes hWn, mul_lanes]; simp only [mul_one]; rfl
  have hb : (A >>> (W * j) &&& colMask p n) < 2 ^ (W * n * n) := by
    rw [hcm]; exact lt_of_le_of_lt Nat.and_le_right (lanes_lt fun _ _ ↦ hlt)
  rw [eq_lanes_bitField hb]
  refine lanes_congr fun i hi ↦ ?_
  rw [bitField_and, hcm, bitField_lanes (fun _ _ ↦ hlt), ite_eq_left hi,
    and_two_pow_sub_one_eq_mod]
  have h0 : ∀ x, x % 2 ^ W = bitField W x 0 := fun x ↦ by simp [bitField]
  rw [h0, bitField_bitField _ _ (by omega : 0 < n), Nat.add_zero, bitField_shiftRight]

/-- Row `j` of a packed matrix. -/
theorem row_eq (B j : ℕ) :
    B >>> (width p n * n * j) % 2 ^ (width p n * n) =
      lanes (width p n) n (fun k ↦ bitField (width p n) B (n * j + k)) := by
  have h : B >>> (width p n * n * j) % 2 ^ (width p n * n) = bitField (width p n * n) B j := by
    rw [shiftRight_eq_div_pow]; rfl
  rw [h, eq_lanes_bitField (bitField_lt _ B j)]
  exact lanes_congr fun k hk ↦ bitField_bitField B j hk

theorem lanes_mul_lanes (w n : ℕ) (a b : ℕ → ℕ) :
    lanes (w * n) n a * lanes w n b = lanes (w * n) n (fun i ↦ lanes w n (fun k ↦ a i * b k)) := by
  unfold lanes
  rw [sum_mul]
  refine sum_congr rfl fun i _ ↦ ?_
  rw [mul_sum, sum_mul]
  refine sum_congr rfl fun k _ ↦ ?_
  ring

/-- **The unreduced product as lanes**: row-lane `i` holds the lanes `∑ j, A i j * B j k`. -/
theorem mulRaw_eq :
    mulRaw p n A B = lanes (width p n * n) n (fun i ↦ lanes (width p n) n (fun k ↦
      ∑ j ∈ range n, bitField (width p n) A (n * i + j) * bitField (width p n) B (n * j + k))) := by
  rw [mulRaw, foldl_range_add_eq_sum (fun j ↦ (A >>> (width p n * j) &&& colMask p n) *
    (B >>> (width p n * n * j) % 2 ^ (width p n * n)))]
  rw [sum_congr rfl fun j hj ↦ by rw [column_eq A (mem_range.mp hj), row_eq, lanes_mul_lanes]]
  simp only [lanes_sum]

theorem bitField_mulRaw (hA : IsCanon p n A) (hB : IsCanon p n B) {i k : ℕ} (hi : i < n)
    (hk : k < n) :
    bitField (width p n) (mulRaw p n A B) (n * i + k) =
      ∑ j ∈ range n, bitField (width p n) A (n * i + j) * bitField (width p n) B (n * j + k) := by
  have hn : 0 < n := by omega
  -- every lane sum is at most `n * (p - 1) ^ 2`
  have hc : ∀ i < n, ∀ k < n, ∑ j ∈ range n, bitField (width p n) A (n * i + j) *
      bitField (width p n) B (n * j + k) < 2 ^ width p n := by
    intro i hi k hk
    have hle : ∑ j ∈ range n, bitField (width p n) A (n * i + j) *
        bitField (width p n) B (n * j + k) ≤ n * (p - 1) ^ 2 := by
      have := Finset.sum_le_card_nsmul (range n) (fun j ↦ bitField (width p n) A (n * i + j) *
        bitField (width p n) B (n * j + k)) ((p - 1) ^ 2) fun j hj ↦ by
          have ha := hA.2 _ (lt_mul_self_of_lt hi (mem_range.mp hj))
          have hb := hB.2 _ (lt_mul_self_of_lt (mem_range.mp hj) hk)
          rw [sq]; exact Nat.mul_le_mul (by omega) (by omega)
      simpa using this
    have := lt_two_pow_dataBits p n
    have := two_pow_dataBits_lt p n
    omega
  rw [mulRaw_eq, ← bitField_bitField _ _ hk, bitField_lanes, ite_eq_left hi,
    bitField_lanes (hc i hi), ite_eq_left hk]
  exact fun i hi ↦ lanes_lt (hc i hi)

theorem mulRaw_lt_dataBits (hA : IsCanon p n A) (hB : IsCanon p n B) {i k : ℕ} (hi : i < n)
    (hk : k < n) : bitField (width p n) (mulRaw p n A B) (n * i + k) < 2 ^ dataBits p n := by
  rw [bitField_mulRaw hA hB hi hk]
  have hle := Finset.sum_le_card_nsmul (range n) (fun j ↦ bitField (width p n) A (n * i + j) *
    bitField (width p n) B (n * j + k)) ((p - 1) ^ 2) fun j hj ↦ by
      have ha := hA.2 _ (lt_mul_self_of_lt hi (mem_range.mp hj))
      have hb := hB.2 _ (lt_mul_self_of_lt (mem_range.mp hj) hk)
      rw [sq]; exact Nat.mul_le_mul (by omega) (by omega)
  have := lt_two_pow_dataBits p n
  simp only [card_range, smul_eq_mul] at hle
  omega

end mulRaw

end LaneMatrix

/-- **Lane-packed square matrices over `ZMod p`**: entry `(i, j)`, a number below `p`, is lane
`n * i + j` (of width `LaneMatrix.width p n`) of `toNat`. -/
@[ext]
structure LaneMatrix (p n : ℕ) where
  /-- The packed entries. -/
  toNat : ℕ
  /-- The packed number is canonical. -/
  isCanon : LaneMatrix.IsCanon p n toNat

namespace LaneMatrix

variable {p n : ℕ}

/-- Equality of packed matrices is decided by one comparison of natural numbers. -/
instance : DecidableEq (LaneMatrix p n) := fun A B ↦
  decidable_of_iff (A.toNat = B.toNat) LaneMatrix.ext_iff.symm

variable [NeZero p]

/-- The packed matrix with lanes those of `M`, cut to their data bits and reduced modulo `p`. -/
def ofNat (p n M : ℕ) [NeZero p] : LaneMatrix p n :=
  ⟨canon p n M, canon_isCanon p n M (Nat.pos_of_ne_zero (NeZero.ne p))⟩

instance : Mul (LaneMatrix p n) where
  mul A B := ofNat p n (mulRaw p n A.toNat B.toNat)

/-- The identity: the lanes `n * i + i`, i.e. the row-lanes `2 ^ (width * i)`. -/
instance : One (LaneMatrix p n) where
  one := ofNat p n (Nat.ones (width p n * (n + 1)) n)

protected theorem mul_def (A B : LaneMatrix p n) :
    A * B = ofNat p n (mulRaw p n A.toNat B.toNat) := rfl

protected theorem one_def : (1 : LaneMatrix p n) = ofNat p n (Nat.ones (width p n * (n + 1)) n) :=
  rfl

/-- **The matrix of a packed matrix.** -/
def toMatrix (A : LaneMatrix p n) : Matrix (Fin n) (Fin n) (ZMod p) :=
  Matrix.of fun i j ↦ (bitField (width p n) A.toNat (n * i + j) : ZMod p)

omit [NeZero p] in
theorem toMatrix_apply (A : LaneMatrix p n) (i j : Fin n) :
    toMatrix A i j = (bitField (width p n) A.toNat (n * i + j) : ZMod p) := rfl

theorem toMatrix_ofNat_apply (M : ℕ) (i j : Fin n) :
    toMatrix (ofNat p n M) i j = ((bitField (width p n) M (n * i + j) % 2 ^ dataBits p n : ℕ) :
      ZMod p) := by
  rw [toMatrix_apply, ofNat, bitField_canon p n M (Nat.pos_of_ne_zero (NeZero.ne p)) i.isLt j.isLt,
    ZMod.natCast_mod]

/-- **The packed product is the matrix product.** -/
theorem toMatrix_mul (A B : LaneMatrix p n) : toMatrix (A * B) = toMatrix A * toMatrix B := by
  ext i k
  rw [LaneMatrix.mul_def, toMatrix_ofNat_apply,
    Nat.mod_eq_of_lt (mulRaw_lt_dataBits A.isCanon B.isCanon i.isLt k.isLt),
    bitField_mulRaw A.isCanon B.isCanon i.isLt k.isLt, Matrix.mul_apply, Nat.cast_sum,
    ← Fin.sum_univ_eq_sum_range (fun j ↦ ((bitField (width p n) A.toNat (n * i + j) *
      bitField (width p n) B.toNat (n * j + k) : ℕ) : ZMod p))]
  simp [toMatrix_apply]

/-- **The packed unit is the identity matrix.** -/
theorem toMatrix_one : toMatrix (1 : LaneMatrix p n) = 1 := by
  ext i k
  have hn : 0 < n := Fin.pos i
  set W := width p n
  have hW : 0 < W := Nat.succ_pos _
  have hones : Nat.ones (W * (n + 1)) n = lanes (W * n) n (fun i ↦ 2 ^ (W * i)) := by
    rw [ones_eq_lanes (Nat.mul_pos hW (Nat.succ_pos n))]
    refine sum_congr rfl fun i _ ↦ ?_
    rw [one_mul, ← pow_add]; congr 1; simp only [Nat.succ_eq_add_one]; ring
  have hlt : ∀ i < n, 2 ^ (W * i) < 2 ^ (W * n) := fun i hi ↦
    Nat.pow_lt_pow_right one_lt_two (Nat.mul_lt_mul_of_pos_left hi hW)
  have h1 : (1 : ℕ) < 2 ^ W := Nat.one_lt_two_pow (by omega)
  have h1' : (1 : ℕ) < 2 ^ width p n := h1
  rw [LaneMatrix.one_def, toMatrix_ofNat_apply, hones, ← bitField_bitField _ _ k.isLt,
    bitField_lanes hlt, ite_eq_left i.isLt, two_pow_eq_lanes i.isLt,
    bitField_lanes (fun _ _ ↦ by split_ifs <;> omega), ite_eq_left k.isLt, Matrix.one_apply]
  have h2 : 1 < 2 ^ dataBits p n := Nat.one_lt_two_pow (Nat.succ_ne_zero _)
  by_cases hik : i = k
  · subst hik; simp [Nat.mod_eq_of_lt h2]
  · have : (k : ℕ) ≠ i := fun h ↦ hik (Fin.ext h.symm)
    simp [hik, this]

omit [NeZero p] in
/-- A packed matrix is determined by its matrix. -/
theorem toMatrix_injective : Function.Injective (toMatrix : LaneMatrix p n → _) := by
  intro A B h
  ext
  rw [eq_lanes_bitField A.isCanon.1, eq_lanes_bitField B.isCanon.1]
  refine lanes_congr fun m hm ↦ ?_
  have hn : 0 < n := Nat.pos_of_ne_zero fun h ↦ by simp [h] at hm
  have hq : m / n < n := Nat.div_lt_of_lt_mul hm
  have hm' : n * (m / n) + m % n = m := Nat.div_add_mod m n
  have he := congrFun (congrFun h ⟨m / n, hq⟩) ⟨m % n, Nat.mod_lt m hn⟩
  simp only [toMatrix_apply, hm'] at he
  rw [ZMod.natCast_eq_natCast_iff', Nat.mod_eq_of_lt (A.isCanon.2 m hm),
    Nat.mod_eq_of_lt (B.isCanon.2 m hm)] at he
  exact he

omit [NeZero p] in
theorem toMatrix_inj {A B : LaneMatrix p n} : toMatrix A = toMatrix B ↔ A = B :=
  toMatrix_injective.eq_iff

/-- **Packed matrices form a monoid**, with the laws of the matrices over `ZMod p`. -/
instance : Monoid (LaneMatrix p n) where
  mul_assoc A B C := toMatrix_injective (by simp only [toMatrix_mul, mul_assoc])
  one_mul A := toMatrix_injective (by simp only [toMatrix_mul, toMatrix_one, one_mul])
  mul_one A := toMatrix_injective (by simp only [toMatrix_mul, toMatrix_one, mul_one])

/-- The matrix of a packed matrix as a monoid homomorphism. -/
def toMatrixHom : LaneMatrix p n →* Matrix (Fin n) (Fin n) (ZMod p) where
  toFun := toMatrix
  map_one' := toMatrix_one
  map_mul' := toMatrix_mul

@[simp]
theorem coe_toMatrixHom : ⇑(toMatrixHom : LaneMatrix p n →* _) = toMatrix := rfl

/-- **The invertible matrix of an invertible packed matrix.** -/
def toGL : (LaneMatrix p n)ˣ →* GL (Fin n) (ZMod p) :=
  Units.map toMatrixHom

theorem toGL_injective : Function.Injective (toGL : (LaneMatrix p n)ˣ → GL (Fin n) (ZMod p)) :=
  Units.map_injective toMatrix_injective

end LaneMatrix

namespace LaneMatrix

/-- The natural number with digits `l` (least significant first) in base `2 ^ k`. Literals of
large packed matrices are written as such digit lists, because the elaborator reads a numeral in
time quadratic in its length; the kernel evaluates the shifts and sums on GMP numbers. -/
def ofDigits (k : ℕ) (l : List ℕ) : ℕ :=
  l.foldr (fun c acc ↦ c + acc <<< k) 0

end LaneMatrix
