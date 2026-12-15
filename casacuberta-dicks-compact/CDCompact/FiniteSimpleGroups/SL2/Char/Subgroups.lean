/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.EvenChar.Main
import CDCompact.FiniteSimpleGroups.SL2.Data.Main

/-!
# Two subgroups of `SL₂(F)`, `F` finite of odd order `q ≡ 1 mod 4`, and their linear characters

Notation: `G = SL₂(F)`, `q = |F|`, `ν ∈ F` a non-square, `ι ∈ F` with `ι² = −1` (exists since
`q ≡ 1 mod 4`), `M = !![0, ν; 1, 0]`, `T' = nonsplitSL ν = {a + cM : a² − νc² = 1}` (vendored, cyclic
of order `q + 1`).

* `zuSL F = {±1}·U = {A : A₁₀ = 0, A₁₁ = A₀₀}` (order `2q`, `zuEquiv : zuSL F ≃ F ⊕ F`,
  `t ↦ unip t`, `t ↦ −unip t`) with the linear character
  `zuChar ψ (±unip t) = ±ψ(t)` (`ψ` an additive character of `F`); it is `−1` on `−1`.
* `nN ν = T' ∪ T'·w = {A₁₁ = A₀₀, A₀₁ = νA₁₀} ∪ {A₁₁ = −A₀₀, A₀₁ = −νA₁₀}`, the normalizer of `T'`
  (`w = diag ι` inverts `T'`, `w² = −1`), of order `2(q + 1)` (`card_nN`; `T'` has index `2`).
  Elements of `nN ν ∖ T'` ("type 2") have square `−1`.
* `lam1`: a linear character of `nN ν` with `lam1 (−1) = −1`: on `T'`, `ε(t) = ±1` according as
  `t^{(q+1)/2} = ±1` (a homomorphism since `T'` is commutative and `t^{q+1} = 1`); on `T'·w`,
  `lam1 (w t) = i·ε(t)`. Since `(q + 1)/2` is odd, `ε(−1) = −1`, which makes this multiplicative
  (`(wt)(wt') = −t⁻¹t'`).
-/

open Matrix CFSG CFSG.PSL2Table
open scoped MatrixGroups

namespace CDCompact.SL2Char

variable {F : Type} [Field F]

/-! ### `Z·U` -/

/-- `{±1}·U`, the matrices `!![a, b; 0, a]` of determinant `1`. -/
def zuSL (F : Type) [Field F] : Subgroup SL(2, F) where
  carrier := {A | (A : Matrix (Fin 2) (Fin 2) F) 1 0 = 0 ∧
    (A : Matrix (Fin 2) (Fin 2) F) 1 1 = (A : Matrix (Fin 2) (Fin 2) F) 0 0}
  mul_mem' := by
    rintro A B ⟨h1, h2⟩ ⟨h3, h4⟩
    refine ⟨?_, ?_⟩
    · simp only [mul_apply_SL, h1, h3]; ring
    · simp only [mul_apply_SL, h1, h2, h3, h4]; ring
  one_mem' := ⟨by simp, by simp⟩
  inv_mem' := by
    rintro A ⟨h1, h2⟩
    refine ⟨?_, ?_⟩
    · simp [Matrix.adjugate_fin_two, h1]
    · simp [Matrix.adjugate_fin_two, h2]

theorem mem_zuSL_iff (A : SL(2, F)) :
    A ∈ zuSL F ↔ (A : Matrix (Fin 2) (Fin 2) F) 1 0 = 0 ∧
      (A : Matrix (Fin 2) (Fin 2) F) 1 1 = (A : Matrix (Fin 2) (Fin 2) F) 0 0 := Iff.rfl

theorem unip_mem_zuSL (t : F) : unip t ∈ zuSL F := ⟨by simp, by simp⟩

theorem neg_mem_zuSL {A : SL(2, F)} (h : A ∈ zuSL F) : -A ∈ zuSL F := by
  obtain ⟨h1, h2⟩ := h
  exact ⟨by simp [neg_apply_SL, h1], by simp [neg_apply_SL, h2]⟩

theorem neg_one_mem_zuSL : (-1 : SL(2, F)) ∈ zuSL F := neg_mem_zuSL (zuSL F).one_mem

theorem zuSL_entry {A : SL(2, F)} (h : A ∈ zuSL F) :
    (A : Matrix (Fin 2) (Fin 2) F) 0 0 = 1 ∨ (A : Matrix (Fin 2) (Fin 2) F) 0 0 = -1 := by
  obtain ⟨h1, h2⟩ := h
  have hd := det_entries A
  rw [h1, h2] at hd
  exact mul_self_eq_one_iff.mp (by linear_combination hd)

open scoped Classical in
/-- The sign `±1 ∈ ℂ` of `a = ±1 ∈ F`. -/
noncomputable def sgn (a : F) : ℂ := if a = 1 then 1 else -1

theorem sgn_one : sgn (1 : F) = 1 := by simp [sgn]

theorem sgn_neg_one (h2 : (2 : F) ≠ 0) : sgn (-1 : F) = -1 := by
  have : (-1 : F) ≠ 1 := fun h => h2 (by linear_combination -h)
  simp [sgn, this]

theorem sgn_mul (h2 : (2 : F) ≠ 0) {a b : F} (ha : a = 1 ∨ a = -1) (hb : b = 1 ∨ b = -1) :
    sgn (a * b) = sgn a * sgn b := by
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;>
    simp [sgn_one, sgn_neg_one h2]

theorem sgn_neg (h2 : (2 : F) ≠ 0) {a : F} (ha : a = 1 ∨ a = -1) : sgn (-a) = -sgn a := by
  rcases ha with rfl | rfl <;> simp [sgn_one, sgn_neg_one h2]

/-- The linear character `±unip t ↦ ±ψ(t)` of `Z·U`. -/
noncomputable def zuChar (h2 : (2 : F) ≠ 0) (ψ : AddChar F ℂ) : zuSL F →* ℂ where
  toFun x := sgn (((x : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 0) *
    ψ (((x : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 0 *
      ((x : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 1)
  map_one' := by simp [sgn_one]
  map_mul' x y := by
    have hx := zuSL_entry x.2
    have hy := zuSL_entry y.2
    obtain ⟨hx1, hx2⟩ := x.2
    obtain ⟨hy1, hy2⟩ := y.2
    simp only [Subgroup.coe_mul, mul_apply_SL, hx1, hy1, hy2, mul_zero, add_zero]
    rw [sgn_mul h2 hx hy]
    have hsq : ∀ a : F, a = 1 ∨ a = -1 → a * a = 1 := by
      rintro a (rfl | rfl) <;> ring
    have : ((x : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 0 *
          ((y : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 0 *
        (((x : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 0 *
            ((y : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 1 +
          ((x : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 1 *
            ((y : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 0) =
        ((x : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 0 *
            ((x : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 1 +
          ((y : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 0 *
            ((y : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 1 := by
      linear_combination (((y : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 0 *
          ((y : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 1) * hsq _ hx +
        (((x : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 0 *
          ((x : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 1) * hsq _ hy
    rw [this, AddChar.map_add_eq_mul]
    ring

theorem zuChar_apply (h2 : (2 : F) ≠ 0) (ψ : AddChar F ℂ) (x : zuSL F) :
    zuChar h2 ψ x = sgn (((x : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 0) *
      ψ (((x : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 0 *
        ((x : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 1) := rfl

theorem zuChar_unip (h2 : (2 : F) ≠ 0) (ψ : AddChar F ℂ) (t : F) :
    zuChar h2 ψ ⟨unip t, unip_mem_zuSL t⟩ = ψ t := by
  simp [zuChar_apply, sgn_one]

theorem zuChar_neg_unip (h2 : (2 : F) ≠ 0) (ψ : AddChar F ℂ) (t : F) :
    zuChar h2 ψ ⟨-unip t, neg_mem_zuSL (unip_mem_zuSL t)⟩ = -ψ t := by
  simp [zuChar_apply, neg_apply_SL, sgn_neg_one h2]

theorem zuChar_neg (h2 : (2 : F) ≠ 0) (ψ : AddChar F ℂ) (x : SL(2, F)) (hx : x ∈ zuSL F)
    (hx' : -x ∈ zuSL F) : zuChar h2 ψ ⟨-x, hx'⟩ = -zuChar h2 ψ ⟨x, hx⟩ := by
  simp only [zuChar_apply, neg_apply_SL, neg_mul_neg]
  rw [sgn_neg h2 (zuSL_entry hx)]
  ring

/-- `Z·U ≃ F ⊕ F`: `unip t ↔ inl t`, `−unip t ↔ inr t`. -/
noncomputable def zuEquiv (h2 : (2 : F) ≠ 0) : zuSL F ≃ F ⊕ F where
  toFun x := by
    classical
    exact if ((x : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 0 = 1 then
      Sum.inl (((x : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 1)
    else Sum.inr (-((x : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 1)
  invFun s := match s with
    | Sum.inl t => ⟨unip t, unip_mem_zuSL t⟩
    | Sum.inr t => ⟨-unip t, neg_mem_zuSL (unip_mem_zuSL t)⟩
  left_inv x := by
    classical
    have hx := zuSL_entry x.2
    obtain ⟨h1, h2'⟩ := x.2
    by_cases h : ((x : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 0 = 1
    · simp only [h, ite_true]
      apply Subtype.ext
      apply SL_ext <;> simp [h, h1, h2']
    · have h' := hx.resolve_left h
      simp only [h, ite_false]
      apply Subtype.ext
      apply SL_ext <;> simp [neg_apply_SL, h', h1, h2']
  right_inv s := by
    classical
    have hne : (-1 : F) ≠ 1 := fun h => h2 (by linear_combination -h)
    rcases s with t | t
    · simp
    · simp [neg_apply_SL, hne]

theorem sum_zuSL (h2 : (2 : F) ≠ 0) [Fintype F] [Fintype (zuSL F)] (f : SL(2, F) → ℂ) :
    ∑ x : zuSL F, f x = ∑ t : F, f (unip t) + ∑ t : F, f (-unip t) := by
  rw [← Fintype.sum_equiv (zuEquiv h2).symm (fun s => f ((zuEquiv h2).symm s)) (fun x => f x)
    (fun _ => rfl), Fintype.sum_sum_type]
  rfl

theorem card_zuSL (h2 : (2 : F) ≠ 0) [Finite F] : Nat.card (zuSL F) = 2 * Nat.card F := by
  rw [Nat.card_congr (zuEquiv h2), Nat.card_sum]; ring

/-! ### The normalizer `N' = T' ∪ T'·w` of the nonsplit torus -/

/-- Type 1 (`T'`): `A₁₁ = A₀₀`, `A₀₁ = νA₁₀`; type 2 (`T'·w`): `A₁₁ = −A₀₀`, `A₀₁ = −νA₁₀`. -/
def nN (ν : F) : Subgroup SL(2, F) where
  carrier := {A | ((A : Matrix (Fin 2) (Fin 2) F) 1 1 = (A : Matrix (Fin 2) (Fin 2) F) 0 0 ∧
      (A : Matrix (Fin 2) (Fin 2) F) 0 1 = ν * (A : Matrix (Fin 2) (Fin 2) F) 1 0) ∨
    ((A : Matrix (Fin 2) (Fin 2) F) 1 1 = -(A : Matrix (Fin 2) (Fin 2) F) 0 0 ∧
      (A : Matrix (Fin 2) (Fin 2) F) 0 1 = -(ν * (A : Matrix (Fin 2) (Fin 2) F) 1 0))}
  mul_mem' := by
    rintro A B (⟨h1, h2⟩ | ⟨h1, h2⟩) (⟨h3, h4⟩ | ⟨h3, h4⟩)
    · left; constructor <;> simp only [mul_apply_SL, h1, h2, h3, h4] <;> ring
    · right; constructor <;> simp only [mul_apply_SL, h1, h2, h3, h4] <;> ring
    · right; constructor <;> simp only [mul_apply_SL, h1, h2, h3, h4] <;> ring
    · left; constructor <;> simp only [mul_apply_SL, h1, h2, h3, h4] <;> ring
  one_mem' := Or.inl ⟨by simp, by simp⟩
  inv_mem' := by
    rintro A (⟨h1, h2⟩ | ⟨h1, h2⟩)
    · left; constructor <;> simp [Matrix.adjugate_fin_two, h1, h2]
    · right; constructor <;> simp [Matrix.adjugate_fin_two, h1, h2]

theorem mem_nN_iff (ν : F) (A : SL(2, F)) :
    A ∈ nN ν ↔ ((A : Matrix (Fin 2) (Fin 2) F) 1 1 = (A : Matrix (Fin 2) (Fin 2) F) 0 0 ∧
      (A : Matrix (Fin 2) (Fin 2) F) 0 1 = ν * (A : Matrix (Fin 2) (Fin 2) F) 1 0) ∨
    ((A : Matrix (Fin 2) (Fin 2) F) 1 1 = -(A : Matrix (Fin 2) (Fin 2) F) 0 0 ∧
      (A : Matrix (Fin 2) (Fin 2) F) 0 1 = -(ν * (A : Matrix (Fin 2) (Fin 2) F) 1 0)) := Iff.rfl

theorem nonsplitSL_le_nN (ν : F) : nonsplitSL ν ≤ nN ν := fun _ h => Or.inl h

/-- An element of `N' ∖ T'` is of type 2. -/
theorem type2_of_mem_nN {ν : F} {A : SL(2, F)} (h : A ∈ nN ν) (hT : A ∉ nonsplitSL ν) :
    (A : Matrix (Fin 2) (Fin 2) F) 1 1 = -(A : Matrix (Fin 2) (Fin 2) F) 0 0 ∧
      (A : Matrix (Fin 2) (Fin 2) F) 0 1 = -(ν * (A : Matrix (Fin 2) (Fin 2) F) 1 0) :=
  h.resolve_left hT

/-- No element is of both types. -/
theorem not_type2_of_mem_nonsplitSL (h2 : (2 : F) ≠ 0) {ν : F} (hν0 : ν ≠ 0) {A : SL(2, F)}
    (h : A ∈ nonsplitSL ν)
    (h' : (A : Matrix (Fin 2) (Fin 2) F) 1 1 = -(A : Matrix (Fin 2) (Fin 2) F) 0 0 ∧
      (A : Matrix (Fin 2) (Fin 2) F) 0 1 = -(ν * (A : Matrix (Fin 2) (Fin 2) F) 1 0)) : False := by
  obtain ⟨h1, h2'⟩ := h
  obtain ⟨h3, h4⟩ := h'
  have ha : (A : Matrix (Fin 2) (Fin 2) F) 0 0 = 0 := by
    have : 2 * (A : Matrix (Fin 2) (Fin 2) F) 0 0 = 0 := by linear_combination h3 - h1
    simpa [h2] using this
  have hc : (A : Matrix (Fin 2) (Fin 2) F) 1 0 = 0 := by
    have : (2 * ν) * (A : Matrix (Fin 2) (Fin 2) F) 1 0 = 0 := by linear_combination h4 - h2'
    simpa [h2, hν0] using this
  have hd := det_entries A
  rw [ha, hc] at hd
  simp at hd

/-- A type-2 element squares to `−1`. -/
theorem type2_mul_self {ν : F} {A : SL(2, F)}
    (h : (A : Matrix (Fin 2) (Fin 2) F) 1 1 = -(A : Matrix (Fin 2) (Fin 2) F) 0 0 ∧
      (A : Matrix (Fin 2) (Fin 2) F) 0 1 = -(ν * (A : Matrix (Fin 2) (Fin 2) F) 1 0)) :
    A * A = -1 := by
  obtain ⟨h1, h2⟩ := h
  have hd := det_entries A
  rw [h1, h2] at hd
  apply SL_ext <;> simp only [mul_apply_SL, h1, h2, neg_apply_SL] <;> simp <;>
    first | linear_combination -hd | linear_combination hd | linear_combination -2 * hd |
      linear_combination 2 * hd | ring

/-- A torus element whose square is `−1` would make `ν` a square (`−1` being a square). -/
theorem nonsplitSL_mul_self_ne (h2 : (2 : F) ≠ 0) {ν : F} (hν : ¬ IsSquare ν)
    (hm1 : IsSquare (-1 : F)) {A : SL(2, F)} (h : A ∈ nonsplitSL ν) : A * A ≠ -1 := by
  intro hA
  obtain ⟨h1, h2'⟩ := h
  have hν0 : ν ≠ 0 := ne_zero_of_not_isSquare hν
  have e01 := congrArg (fun B : SL(2, F) => (B : Matrix (Fin 2) (Fin 2) F) 0 1) hA
  have e00 := congrArg (fun B : SL(2, F) => (B : Matrix (Fin 2) (Fin 2) F) 0 0) hA
  simp only [mul_apply_SL, neg_apply_SL, h1, h2'] at e01 e00
  simp at e01 e00
  have hd := det_entries A
  rw [h1, h2'] at hd
  have hac : (A : Matrix (Fin 2) (Fin 2) F) 0 0 * (A : Matrix (Fin 2) (Fin 2) F) 1 0 = 0 := by
    have : (2 * ν) * ((A : Matrix (Fin 2) (Fin 2) F) 0 0 * (A : Matrix (Fin 2) (Fin 2) F) 1 0) = 0 := by
      linear_combination e01
    simpa [h2, hν0] using this
  rcases mul_eq_zero.mp hac with ha | hc
  · rw [ha] at hd
    obtain ⟨i, hi⟩ := hm1
    have hc0 : (A : Matrix (Fin 2) (Fin 2) F) 1 0 ≠ 0 := by
      intro hc; rw [hc] at hd; simp at hd
    apply hν
    refine ⟨i / (A : Matrix (Fin 2) (Fin 2) F) 1 0, ?_⟩
    rw [div_mul_div_comm, eq_div_iff (mul_ne_zero hc0 hc0)]
    linear_combination -hd + hi
  · rw [hc] at hd e00
    apply h2
    linear_combination e00 - hd

/-- The product of two type-2 elements lies in `T'`. -/
theorem mul_mem_nonsplitSL_of_type2 {ν : F} {A B : SL(2, F)}
    (hA : (A : Matrix (Fin 2) (Fin 2) F) 1 1 = -(A : Matrix (Fin 2) (Fin 2) F) 0 0 ∧
      (A : Matrix (Fin 2) (Fin 2) F) 0 1 = -(ν * (A : Matrix (Fin 2) (Fin 2) F) 1 0))
    (hB : (B : Matrix (Fin 2) (Fin 2) F) 1 1 = -(B : Matrix (Fin 2) (Fin 2) F) 0 0 ∧
      (B : Matrix (Fin 2) (Fin 2) F) 0 1 = -(ν * (B : Matrix (Fin 2) (Fin 2) F) 1 0)) :
    A * B ∈ nonsplitSL ν := by
  obtain ⟨h1, h2⟩ := hA
  obtain ⟨h3, h4⟩ := hB
  constructor <;> simp only [mul_apply_SL, h1, h2, h3, h4] <;> ring

/-- A torus element times a type-2 element is of type 2. -/
theorem type2_mul_of_mem {ν : F} {A B : SL(2, F)} (hA : A ∈ nonsplitSL ν)
    (hB : (B : Matrix (Fin 2) (Fin 2) F) 1 1 = -(B : Matrix (Fin 2) (Fin 2) F) 0 0 ∧
      (B : Matrix (Fin 2) (Fin 2) F) 0 1 = -(ν * (B : Matrix (Fin 2) (Fin 2) F) 1 0)) :
    ((A * B : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 1 1 =
        -((A * B : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 0 ∧
      ((A * B : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 1 =
        -(ν * ((A * B : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 1 0) := by
  obtain ⟨h1, h2⟩ := hA
  obtain ⟨h3, h4⟩ := hB
  constructor <;> simp only [mul_apply_SL, h1, h2, h3, h4] <;> ring

theorem nonsplitSL_comm {ν : F} {A B : SL(2, F)} (hA : A ∈ nonsplitSL ν)
    (hB : B ∈ nonsplitSL ν) : A * B = B * A := by
  obtain ⟨h1, h2⟩ := hA
  obtain ⟨h3, h4⟩ := hB
  apply SL_ext <;> simp only [mul_apply_SL, h1, h2, h3, h4] <;> ring

/-! ### The element `w = diag(ι, −ι)` -/

/-- `w = !![ι, 0; 0, −ι]`, `ι² = −1`. -/
def wEl {ι : F} (hι : ι * ι = -1) : SL(2, F) :=
  ⟨!![ι, 0; 0, -ι], by rw [Matrix.det_fin_two_of]; linear_combination -hι⟩

@[simp] theorem coe_wEl {ι : F} (hι : ι * ι = -1) :
    (wEl hι : Matrix (Fin 2) (Fin 2) F) = !![ι, 0; 0, -ι] := rfl

theorem wEl_type2 {ι : F} (hι : ι * ι = -1) (ν : F) :
    (wEl hι : Matrix (Fin 2) (Fin 2) F) 1 1 = -(wEl hι : Matrix (Fin 2) (Fin 2) F) 0 0 ∧
      (wEl hι : Matrix (Fin 2) (Fin 2) F) 0 1 = -(ν * (wEl hι : Matrix (Fin 2) (Fin 2) F) 1 0) := by
  simp

theorem wEl_inv_type2 {ι : F} (hι : ι * ι = -1) (ν : F) :
    ((wEl hι)⁻¹ : SL(2, F)) 1 1 = -((wEl hι)⁻¹ : SL(2, F)) 0 0 ∧
      ((wEl hι)⁻¹ : SL(2, F)) 0 1 = -(ν * ((wEl hι)⁻¹ : SL(2, F)) 1 0) := by
  simp [coe_inv_SL]

theorem wEl_mem_nN {ι : F} (hι : ι * ι = -1) (ν : F) : wEl hι ∈ nN ν := Or.inr (wEl_type2 hι ν)

theorem wEl_mul_self {ι : F} (hι : ι * ι = -1) : wEl hι * wEl hι = -1 :=
  type2_mul_self (ν := 0) (wEl_type2 hι 0)

/-- `w` inverts `T'`. -/
theorem wEl_conj {ι : F} (hι : ι * ι = -1) {ν : F} {t : SL(2, F)} (ht : t ∈ nonsplitSL ν) :
    (wEl hι)⁻¹ * t * wEl hι = t⁻¹ := by
  obtain ⟨h1, h2⟩ := ht
  have hι2 : ι ^ 2 = -1 := by linear_combination hι
  apply SL_ext <;> simp [mul_apply_SL, Matrix.adjugate_fin_two, h1, h2] <;> ring_nf <;> simp only [hι2] <;> ring

/-! ### `|N'| = 2(q + 1)` -/

theorem index_nonsplitSL_nN (h2 : (2 : F) ≠ 0) {ν : F} (hν0 : ν ≠ 0) {ι : F}
    (hι : ι * ι = -1) : ((nonsplitSL ν).subgroupOf (nN ν)).index = 2 := by
  rw [Subgroup.index_eq_two_iff]
  refine ⟨⟨wEl hι, wEl_mem_nN hι ν⟩, fun b => ?_⟩
  simp only [Subgroup.mem_subgroupOf, Subgroup.coe_mul]
  by_cases hb : (b : SL(2, F)) ∈ nonsplitSL ν
  · refine Or.inr ⟨hb, fun h => ?_⟩
    exact not_type2_of_mem_nonsplitSL h2 hν0 h (type2_mul_of_mem hb (wEl_type2 hι ν))
  · exact Or.inl ⟨mul_mem_nonsplitSL_of_type2 (type2_of_mem_nN b.2 hb) (wEl_type2 hι ν), hb⟩

theorem card_nN [Fintype F] (hF : ringChar F ≠ 2) {ν : F} (hν : ¬ IsSquare ν) {ι : F}
    (hι : ι * ι = -1) : Nat.card (nN ν) = 2 * (Fintype.card F + 1) := by
  have h2 : (2 : F) ≠ 0 := Ring.two_ne_zero hF
  have h := ((nonsplitSL ν).subgroupOf (nN ν)).card_mul_index
  rw [index_nonsplitSL_nN h2 (ne_zero_of_not_isSquare hν) hι,
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe (nonsplitSL_le_nN ν)).toEquiv,
    card_nonsplitSL hF hν] at h
  omega

/-! ### The character `ε` of `T'` and the linear character `lam1` of `N'` -/

section Lam1

variable [Fintype F]

open scoped Classical in
/-- `ε(t) = 1` if `t^{(q+1)/2} = 1`, else `−1`. -/
noncomputable def eps (t : SL(2, F)) : ℂ :=
  if t ^ ((Fintype.card F + 1) / 2) = 1 then 1 else -1

theorem pow_card_add_one_of_mem (hF : ringChar F ≠ 2) {ν : F} (hν : ¬ IsSquare ν) {t : SL(2, F)}
    (ht : t ∈ nonsplitSL ν) : t ^ (Fintype.card F + 1) = 1 := by
  have h := pow_card_eq_one' (x := (⟨t, ht⟩ : nonsplitSL ν))
  rw [card_nonsplitSL hF hν] at h
  simpa using congrArg Subtype.val h

theorem two_mul_half (hF : ringChar F ≠ 2) :
    2 * ((Fintype.card F + 1) / 2) = Fintype.card F + 1 := by
  have := FiniteField.odd_card_of_char_ne_two hF
  omega

theorem pow_half_of_mem (hF : ringChar F ≠ 2) {ν : F} (hν : ¬ IsSquare ν) {t : SL(2, F)}
    (ht : t ∈ nonsplitSL ν) :
    t ^ ((Fintype.card F + 1) / 2) = 1 ∨ t ^ ((Fintype.card F + 1) / 2) = -1 := by
  apply SL2DataProof.SL2_eq_one_or_neg_one_of_mul_self (Ring.two_ne_zero hF)
  rw [← pow_add, ← two_mul, two_mul_half hF, pow_card_add_one_of_mem hF hν ht]

theorem eps_eq_one_or (t : SL(2, F)) : eps t = 1 ∨ eps t = -1 := by
  unfold eps; split_ifs <;> simp

theorem eps_mul (hF : ringChar F ≠ 2) {ν : F} (hν : ¬ IsSquare ν) {s t : SL(2, F)}
    (hs : s ∈ nonsplitSL ν) (ht : t ∈ nonsplitSL ν) : eps (s * t) = eps s * eps t := by
  have h2 : (2 : F) ≠ 0 := Ring.two_ne_zero hF
  have hne := neg_one_ne_one_SL h2
  unfold eps
  rw [(Commute.mul_pow (nonsplitSL_comm hs ht) _)]
  rcases pow_half_of_mem hF hν hs with h | h <;> rcases pow_half_of_mem hF hν ht with h' | h' <;>
    simp [h, h', hne]

theorem eps_inv {t : SL(2, F)} (h2 : (2 : F) ≠ 0) (hF : ringChar F ≠ 2) {ν : F}
    (hν : ¬ IsSquare ν) (ht : t ∈ nonsplitSL ν) : eps t⁻¹ = eps t := by
  have hne := neg_one_ne_one_SL h2
  unfold eps
  rw [inv_pow]
  rcases pow_half_of_mem hF hν ht with h | h
  · simp [h]
  · have : (-1 : SL(2, F))⁻¹ = -1 := by
      rw [inv_eq_of_mul_eq_one_right]; simp
    simp [h, this, hne]

theorem eps_neg_one (hF : ringChar F ≠ 2) (h4 : Fintype.card F % 4 = 1) :
    eps (-1 : SL(2, F)) = -1 := by
  have hodd : Odd ((Fintype.card F + 1) / 2) := Nat.odd_iff.mpr (by omega)
  unfold eps
  rw [hodd.neg_one_pow, if_neg (neg_one_ne_one_SL (Ring.two_ne_zero hF))]

theorem neg_one_mem_nonsplitSL (ν : F) : (-1 : SL(2, F)) ∈ nonsplitSL ν :=
  neg_mem_nonsplitSL ν (nonsplitSL ν).one_mem

open scoped Classical in
/-- The linear character of `N'`: `ε` on `T'`, `w t ↦ i ε(t)` on `T'·w`. -/
noncomputable def lam1Fun {ι : F} (hι : ι * ι = -1) (ν : F) (n : SL(2, F)) : ℂ :=
  if n ∈ nonsplitSL ν then eps n else Complex.I * eps ((wEl hι)⁻¹ * n)

theorem lam1Fun_mul (hF : ringChar F ≠ 2) (h4 : Fintype.card F % 4 = 1) {ν : F}
    (hν : ¬ IsSquare ν) {ι : F} (hι : ι * ι = -1) {x y : SL(2, F)} (hx : x ∈ nN ν)
    (hy : y ∈ nN ν) : lam1Fun hι ν (x * y) = lam1Fun hι ν x * lam1Fun hι ν y := by
  have h2 : (2 : F) ≠ 0 := Ring.two_ne_zero hF
  have hν0 := ne_zero_of_not_isSquare hν
  set w := wEl hι with hw
  have hwinv : w⁻¹ ∈ nN ν := (nN ν).inv_mem (wEl_mem_nN hι ν)
  have hwT : w ∉ nonsplitSL ν := fun h => not_type2_of_mem_nonsplitSL h2 hν0 h (wEl_type2 hι ν)
  have hw1 : ∀ z ∈ nN ν, z ∉ nonsplitSL ν → w⁻¹ * z ∈ nonsplitSL ν := fun z hz hzT =>
    mul_mem_nonsplitSL_of_type2 (wEl_inv_type2 hι ν) (type2_of_mem_nN hz hzT)
  unfold lam1Fun
  by_cases hxT : x ∈ nonsplitSL ν <;> by_cases hyT : y ∈ nonsplitSL ν
  · rw [if_pos ((nonsplitSL ν).mul_mem hxT hyT), if_pos hxT, if_pos hyT, eps_mul hF hν hxT hyT]
  · have hxy : x * y ∉ nonsplitSL ν := fun h => hyT (by
      simpa using (nonsplitSL ν).mul_mem ((nonsplitSL ν).inv_mem hxT) h)
    rw [if_neg hxy, if_pos hxT, if_neg hyT]
    have : w⁻¹ * (x * y) = x⁻¹ * (w⁻¹ * y) := by
      rw [← wEl_conj hι hxT, ← hw]; group
    rw [this, eps_mul hF hν ((nonsplitSL ν).inv_mem hxT) (hw1 y hy hyT), eps_inv h2 hF hν hxT]
    ring
  · have hxy : x * y ∉ nonsplitSL ν := fun h => hxT (by
      simpa using (nonsplitSL ν).mul_mem h ((nonsplitSL ν).inv_mem hyT))
    rw [if_neg hxy, if_neg hxT, if_pos hyT, ← mul_assoc,
      eps_mul hF hν (hw1 x hx hxT) hyT]
    ring
  · have hs := hw1 x hx hxT
    have ht := hw1 y hy hyT
    have hxy : x * y = (-1) * (w⁻¹ * x)⁻¹ * (w⁻¹ * y) := by
      have hc := wEl_conj hι hs
      have hww := wEl_mul_self hι
      calc x * y = (w * w) * (w⁻¹ * (w⁻¹ * x) * w) * (w⁻¹ * y) := by group
        _ = _ := by rw [hww, hc]
    rw [if_pos (mul_mem_nonsplitSL_of_type2 (type2_of_mem_nN hx hxT) (type2_of_mem_nN hy hyT)),
      if_neg hxT, if_neg hyT, hxy,
      eps_mul hF hν ((nonsplitSL ν).mul_mem (neg_one_mem_nonsplitSL ν) ((nonsplitSL ν).inv_mem hs)) ht,
      eps_mul hF hν (neg_one_mem_nonsplitSL ν) ((nonsplitSL ν).inv_mem hs), eps_neg_one hF h4,
      eps_inv h2 hF hν hs]
    have : Complex.I * Complex.I = -1 := Complex.I_mul_I
    linear_combination (-(eps (w⁻¹ * x) * eps (w⁻¹ * y))) * this

/-- The linear character `lam1` of `N'`, with `lam1 (−1) = −1`. -/
noncomputable def lam1 (hF : ringChar F ≠ 2) (h4 : Fintype.card F % 4 = 1) {ν : F}
    (hν : ¬ IsSquare ν) {ι : F} (hι : ι * ι = -1) : nN ν →* ℂ where
  toFun n := lam1Fun hι ν n
  map_one' := by
    show lam1Fun hι ν 1 = 1
    unfold lam1Fun
    rw [if_pos (nonsplitSL ν).one_mem]
    simp [eps]
  map_mul' x y := lam1Fun_mul hF h4 hν hι x.2 y.2

theorem lam1_apply (hF : ringChar F ≠ 2) (h4 : Fintype.card F % 4 = 1) {ν : F}
    (hν : ¬ IsSquare ν) {ι : F} (hι : ι * ι = -1) (n : nN ν) :
    lam1 hF h4 hν hι n = lam1Fun hι ν n := rfl

theorem lam1_neg_one (hF : ringChar F ≠ 2) (h4 : Fintype.card F % 4 = 1) {ν : F}
    (hν : ¬ IsSquare ν) {ι : F} (hι : ι * ι = -1) :
    lam1 hF h4 hν hι ⟨-1, nonsplitSL_le_nN ν (neg_one_mem_nonsplitSL ν)⟩ = -1 := by
  rw [lam1_apply, lam1Fun, if_pos (neg_one_mem_nonsplitSL ν), eps_neg_one hF h4]

theorem lam1_of_mem (hF : ringChar F ≠ 2) (h4 : Fintype.card F % 4 = 1) {ν : F}
    (hν : ¬ IsSquare ν) {ι : F} (hι : ι * ι = -1) (n : nN ν) (hn : (n : SL(2, F)) ∈ nonsplitSL ν) :
    lam1 hF h4 hν hι n = 1 ∨ lam1 hF h4 hν hι n = -1 := by
  rw [lam1_apply, lam1Fun, if_pos hn]
  exact eps_eq_one_or _

end Lam1

end CDCompact.SL2Char
