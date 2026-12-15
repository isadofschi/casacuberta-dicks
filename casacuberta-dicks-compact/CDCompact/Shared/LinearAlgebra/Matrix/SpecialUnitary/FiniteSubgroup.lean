/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.GroupTheory.Commutator.Basic
import Mathlib.RepresentationTheory.Irreducible
import TauCeti.RepresentationTheory.CharacterTable.Degree.Basic

/-!
# Finite simple subgroups of `SU(2)` are abelian

A finite subgroup `H` of `SU(2) = Matrix.specialUnitaryGroup (Fin 2) ℂ` that is a simple group is
commutative (`Matrix.specialUnitaryGroup.commute_of_finite_of_isSimpleGroup`). The proof avoids
both the classification of finite subgroups of `SU(2)` and the Feit–Thompson theorem.

Let `ρ` be the representation of `H` on `ℂ²` by matrix multiplication.

* **`ρ` irreducible.** The degree `2` of an irreducible complex representation divides `|H|`
  (`Representation.finrank_dvd_card`, TauCeti). By Cauchy there is `x ∈ H` of order `2`. A
  `2 × 2` complex matrix `A` with `det A = 1` and `A² = 1` is `±1`
  (`Matrix.eq_one_or_eq_neg_one_of_det_eq_one_of_mul_self_eq_one`), so `x = -1` is central. The
  center of `H` is a nontrivial normal subgroup, hence everything, and `H` is commutative.
* **`ρ` reducible.** There is an `H`-stable line `ℂ v`. Every commutator of `H` fixes `v`, so the
  commutator subgroup lies in the stabilizer of `v`. By simplicity the commutator subgroup is `⊥`
  (and `H` is commutative) or `⊤`. In the second case every `x ∈ H` fixes `v ≠ 0`; as
  `det x = 1`, `x - 1` is nilpotent, and since `x` has finite order this forces `x = 1`
  (`Matrix.eq_one_of_det_eq_one_of_mulVec_eq_self_of_pow_eq_one`). Then `H` is trivial.

Unitarity is not used: the argument works for finite simple subgroups of `SL(2, ℂ)`.
-/

open scoped commutatorElement

namespace Matrix

/-- A `2 × 2` complex matrix with determinant `1` and square `1` is `±1`. -/
theorem eq_one_or_eq_neg_one_of_det_eq_one_of_mul_self_eq_one
    {A : Matrix (Fin 2) (Fin 2) ℂ} (hdet : A.det = 1) (hsq : A * A = 1) : A = 1 ∨ A = -1 := by
  rw [det_fin_two] at hdet
  have e00 := congrFun (congrFun hsq 0) 0
  have e01 := congrFun (congrFun hsq 0) 1
  have e10 := congrFun (congrFun hsq 1) 0
  rw [Matrix.mul_apply, Fin.sum_univ_two] at e00 e01 e10
  have o00 : (1 : Matrix (Fin 2) (Fin 2) ℂ) 0 0 = 1 := by simp
  have o01 : (1 : Matrix (Fin 2) (Fin 2) ℂ) 0 1 = 0 := by simp
  have o10 : (1 : Matrix (Fin 2) (Fin 2) ℂ) 1 0 = 0 := by simp
  rw [o00] at e00
  rw [o01] at e01
  rw [o10] at e10
  have htr : A 0 0 + A 1 1 ≠ 0 := by
    intro h
    have h1 : A 0 0 * (A 0 0 + A 1 1) = 2 := by linear_combination hdet + e00
    rw [h, mul_zero] at h1
    exact two_ne_zero h1.symm
  have hb : A 0 1 = 0 := by
    have : A 0 1 * (A 0 0 + A 1 1) = 0 := by linear_combination e01
    simpa [htr] using this
  have hc : A 1 0 = 0 := by
    have : A 1 0 * (A 0 0 + A 1 1) = 0 := by linear_combination e10
    simpa [htr] using this
  have ha : A 0 0 * A 0 0 = 1 := by simpa [hb] using e00
  have hd : A 1 1 = A 0 0 := by
    linear_combination (-(A 1 1)) * ha + A 0 0 * hdet + A 0 0 * A 0 1 * hc
  rcases mul_self_eq_one_iff.mp ha with h | h
  · left
    ext i j
    fin_cases i <;> fin_cases j <;> simp [hb, hc, hd, h]
  · right
    ext i j
    fin_cases i <;> fin_cases j <;> simp [hb, hc, hd, h]

/-- A `2 × 2` complex matrix with determinant `1` and finite order that fixes a nonzero vector is
the identity: `A - 1` is nilpotent, and `(1 + N)ⁿ = 1 + n N` for `N² = 0`. -/
theorem eq_one_of_det_eq_one_of_mulVec_eq_self_of_pow_eq_one
    {A : Matrix (Fin 2) (Fin 2) ℂ} (hdet : A.det = 1) {v : Fin 2 → ℂ} (hv0 : v ≠ 0)
    (hv : A *ᵥ v = v) {n : ℕ} (hn : n ≠ 0) (hpow : A ^ n = 1) : A = 1 := by
  set N := A - 1 with hNdef
  have hNv : N *ᵥ v = 0 := by rw [hNdef, sub_mulVec, one_mulVec, hv, sub_self]
  have hNdet : N.det = 0 := exists_mulVec_eq_zero_iff.mp ⟨v, hv0, hNv⟩
  rw [det_fin_two] at hdet hNdet
  have hN00 : N 0 0 = A 0 0 - 1 := by simp [hNdef]
  have hN11 : N 1 1 = A 1 1 - 1 := by simp [hNdef]
  have hN01 : N 0 1 = A 0 1 := by simp [hNdef]
  have hN10 : N 1 0 = A 1 0 := by simp [hNdef]
  rw [hN00, hN11, hN01, hN10] at hNdet
  have htr : N 0 0 + N 1 1 = 0 := by
    rw [hN00, hN11]; linear_combination hdet - hNdet
  have hdetN : N 0 0 * N 1 1 - N 0 1 * N 1 0 = 0 := by
    rw [hN00, hN11, hN01, hN10]; exact hNdet
  have hNN : N * N = 0 := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
    · linear_combination N 0 0 * htr - hdetN
    · linear_combination N 0 1 * htr
    · linear_combination N 1 0 * htr
    · linear_combination N 1 1 * htr - hdetN
  have hA : A = 1 + N := by rw [hNdef]; abel
  have hpowN : ∀ k : ℕ, A ^ k = 1 + (k : ℂ) • N := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      rw [pow_succ, ih, hA, mul_add, add_mul, add_mul, one_mul, mul_one, smul_mul_assoc, hNN,
        smul_zero, add_zero, Nat.cast_succ, add_smul, one_smul]
      simp only [one_mul]
      abel
  have h0 : (n : ℂ) • N = 0 := by
    have := hpowN n
    rw [hpow] at this
    exact (add_eq_left.mp this.symm)
  have : N = 0 := (smul_eq_zero.mp h0).resolve_left (by exact_mod_cast hn)
  rw [hA, this, add_zero]

namespace specialUnitaryGroup

variable {H : Subgroup (specialUnitaryGroup (Fin 2) ℂ)}

variable (H) in
/-- The matrices underlying the elements of a subgroup `H ≤ SU(2)`. -/
def toMatrix : H →* Matrix (Fin 2) (Fin 2) ℂ :=
  (specialUnitaryGroup (Fin 2) ℂ).subtype.comp H.subtype

@[simp]
theorem toMatrix_apply (x : H) : toMatrix H x = ((x : specialUnitaryGroup (Fin 2) ℂ) :
    Matrix (Fin 2) (Fin 2) ℂ) := rfl

theorem det_toMatrix (x : H) : (toMatrix H x).det = 1 :=
  (mem_specialUnitaryGroup_iff.mp (x : specialUnitaryGroup (Fin 2) ℂ).2).2

theorem toMatrix_injective : Function.Injective (toMatrix H) := fun _ _ h =>
  Subtype.ext (Subtype.ext h)

theorem toMatrix_inv_mul (x : H) : toMatrix H x⁻¹ * toMatrix H x = 1 := by
  rw [← map_mul, inv_mul_cancel, map_one]

variable (H) in
/-- The representation of a subgroup `H ≤ SU(2)` on `ℂ²` by matrix multiplication. -/
noncomputable def rep : Representation ℂ H (Fin 2 → ℂ) where
  toFun x := mulVecLin (toMatrix H x)
  map_one' := by rw [map_one, mulVecLin_one]; rfl
  map_mul' x y := by rw [map_mul, mulVecLin_mul]; rfl

theorem rep_apply (x : H) (v : Fin 2 → ℂ) : rep H x v = toMatrix H x *ᵥ v := rfl

theorem mulVec_inv_of_mulVec {x : H} {v : Fin 2 → ℂ} (hv0 : v ≠ 0) {c : ℂ}
    (h : toMatrix H x *ᵥ v = c • v) : c ≠ 0 ∧ toMatrix H x⁻¹ *ᵥ v = c⁻¹ • v := by
  have key : v = c • (toMatrix H x⁻¹ *ᵥ v) := by
    rw [← mulVec_smul, ← h, mulVec_mulVec, toMatrix_inv_mul, one_mulVec]
  have hc : c ≠ 0 := by
    rintro rfl
    rw [zero_smul] at key
    exact hv0 key
  refine ⟨hc, ?_⟩
  rw [key, smul_smul, inv_mul_cancel₀ hc, one_smul, ← key]

/-- If every element of `H` maps the nonzero vector `v` to a multiple of itself, then every
commutator of `H` fixes `v`. -/
theorem commutator_mulVec_eq {v : Fin 2 → ℂ} (hv0 : v ≠ 0)
    (hv : ∀ x : H, ∃ c : ℂ, toMatrix H x *ᵥ v = c • v) (g h : H) :
    toMatrix H ⁅g, h⁆ *ᵥ v = v := by
  obtain ⟨a, ha⟩ := hv g
  obtain ⟨b, hb⟩ := hv h
  obtain ⟨ha0, ha'⟩ := mulVec_inv_of_mulVec hv0 ha
  obtain ⟨hb0, hb'⟩ := mulVec_inv_of_mulVec hv0 hb
  rw [commutatorElement_def, map_mul, map_mul, map_mul, ← mulVec_mulVec, ← mulVec_mulVec,
    ← mulVec_mulVec]
  simp only [hb', ha', hb, ha, mulVec_smul, smul_smul]
  convert one_smul ℂ v using 2
  field_simp

/-- The elements of `H` fixing a nonzero vector `v`. -/
def fixingSubgroup {v : Fin 2 → ℂ} (hv0 : v ≠ 0) : Subgroup H where
  carrier := {x | toMatrix H x *ᵥ v = v}
  one_mem' := by
    show toMatrix H 1 *ᵥ v = v
    rw [map_one, one_mulVec]
  mul_mem' {x y} hx hy := by
    change toMatrix H x *ᵥ v = v at hx
    change toMatrix H y *ᵥ v = v at hy
    show toMatrix H (x * y) *ᵥ v = v
    rw [map_mul, ← mulVec_mulVec, hy, hx]
  inv_mem' {x} hx := by
    change toMatrix H x *ᵥ v = v at hx
    show toMatrix H x⁻¹ *ᵥ v = v
    have := (mulVec_inv_of_mulVec (x := x) hv0 (c := 1) (by rw [one_smul]; exact hx)).2
    rwa [inv_one, one_smul] at this

theorem mem_fixingSubgroup {v : Fin 2 → ℂ} (hv0 : v ≠ 0) {x : H} :
    x ∈ fixingSubgroup hv0 ↔ toMatrix H x *ᵥ v = v := Iff.rfl

/-- **Finite simple subgroups of `SU(2)` are commutative.** -/
theorem commute_of_finite_of_isSimpleGroup (H : Subgroup (specialUnitaryGroup (Fin 2) ℂ))
    [Finite H] [IsSimpleGroup H] (a b : H) : a * b = b * a := by
  classical
  by_cases hirr : (rep H).IsIrreducible
  · -- `2 ∣ |H|`: an involution of `H` is `-1`, hence central.
    have h2 : 2 ∣ Nat.card H := by
      have := Representation.finrank_dvd_card (rep H)
      rwa [Module.finrank_fin_fun] at this
    obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card' 2 h2
    have hx1 : x ≠ 1 := by
      intro h
      rw [h, orderOf_one] at hx
      exact absurd hx (by decide)
    have hsq : toMatrix H x * toMatrix H x = 1 := by
      have hx2 : x ^ 2 = 1 := by
        have := pow_orderOf_eq_one x
        rwa [hx] at this
      rw [← map_mul, ← sq, hx2, map_one]
    have hneg : toMatrix H x = -1 := by
      rcases eq_one_or_eq_neg_one_of_det_eq_one_of_mul_self_eq_one (det_toMatrix x) hsq with
        h | h
      · exact absurd (toMatrix_injective (h.trans (map_one _).symm)) hx1
      · exact h
    have hcen : x ∈ Subgroup.center H := by
      rw [Subgroup.mem_center_iff]
      intro g
      apply toMatrix_injective
      rw [map_mul, map_mul, hneg, mul_neg_one, neg_one_mul]
    rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal (Subgroup.center H) with h | h
    · rw [h, Subgroup.mem_bot] at hcen
      exact absurd hcen hx1
    · have ha : a ∈ Subgroup.center H := h ▸ Subgroup.mem_top a
      exact ((Subgroup.mem_center_iff.mp ha) b).symm
  · -- An `H`-stable line `ℂ v`.
    obtain ⟨W, hWbot, hWtop⟩ : ∃ W : Subrepresentation (rep H), W ≠ ⊥ ∧ W ≠ ⊤ := by
      by_contra hW
      simp only [not_exists, not_and, ne_eq, not_not] at hW
      apply hirr
      refine { exists_pair_ne := ⟨⊥, ⊤, fun h => ?_⟩, eq_bot_or_eq_top := fun W => ?_ }
      · have h' := congrArg Subrepresentation.toSubmodule h
        exact bot_ne_top (α := Submodule ℂ (Fin 2 → ℂ)) h'
      · by_cases hb : W = ⊥
        · exact Or.inl hb
        · exact Or.inr (hW W hb)
    have hWbot' : W.toSubmodule ≠ ⊥ := fun h => hWbot (Subrepresentation.ext h)
    have hWtop' : W.toSubmodule ≠ ⊤ := fun h => hWtop (Subrepresentation.ext h)
    have hrank : Module.finrank ℂ W.toSubmodule = 1 := by
      have h1 := Submodule.one_le_finrank_iff.mpr hWbot'
      have h2 := Submodule.finrank_lt hWtop'
      rw [Module.finrank_fin_fun] at h2
      omega
    obtain ⟨v, hvW, hv0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hWbot'
    have hline := (finrank_eq_one_iff_of_ne_zero' (⟨v, hvW⟩ : W.toSubmodule)
      (by simpa using hv0)).mp hrank
    have hv : ∀ x : H, ∃ c : ℂ, toMatrix H x *ᵥ v = c • v := by
      intro x
      obtain ⟨c, hc⟩ := hline ⟨rep H x v, W.apply_mem_toSubmodule x hvW⟩
      refine ⟨c, ?_⟩
      rw [← rep_apply]
      exact (congrArg Subtype.val hc).symm
    have hle : ⁅(⊤ : Subgroup H), (⊤ : Subgroup H)⁆ ≤ fixingSubgroup hv0 := by
      rw [Subgroup.commutator_le]
      intro g _ h _
      exact commutator_mulVec_eq hv0 hv g h
    rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal ⁅(⊤ : Subgroup H), (⊤ : Subgroup H)⁆
      with h | h
    · have : ⁅a, b⁆ ∈ ⁅(⊤ : Subgroup H), (⊤ : Subgroup H)⁆ :=
        Subgroup.commutator_mem_commutator (Subgroup.mem_top a) (Subgroup.mem_top b)
      rw [h, Subgroup.mem_bot, commutatorElement_eq_one_iff_mul_comm] at this
      exact this
    · have htriv : ∀ x : H, x = 1 := by
        intro x
        have hx : x ∈ fixingSubgroup hv0 := hle (by rw [h]; exact Subgroup.mem_top x)
        have hpow : toMatrix H x ^ Nat.card H = 1 := by
          rw [← map_pow, pow_card_eq_one', map_one]
        apply toMatrix_injective
        rw [map_one]
        exact eq_one_of_det_eq_one_of_mulVec_eq_self_of_pow_eq_one (det_toMatrix x) hv0
          ((mem_fixingSubgroup hv0).mp hx) Nat.card_pos.ne' hpow
      rw [htriv a, htriv b]

end specialUnitaryGroup

end Matrix
