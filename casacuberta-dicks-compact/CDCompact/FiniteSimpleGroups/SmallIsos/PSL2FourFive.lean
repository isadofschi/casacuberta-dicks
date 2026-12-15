/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import TauCeti.GroupTheory.TriangleGroup.Polyhedral
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Card

/-!
# `PSL₂(4) ≅ PSL₂(5)`

`psl2FourFiveIso` (needed because the case `q = 5` of Oliver–Segev's list is handled as `PSL₂(4)`
in Theorem B). Both groups receive an isomorphism from
the triangle group `T =⟨x, y, z | x² = y³ = z⁵ = zyx = 1⟩ ≅ A₅` (TauCeti `TriangleGroup.equivIcosahedral`):

* explicit matrices satisfying the relations give a homomorphism `T → PSL₂(q)` (`TriangleGroup.lift`);
* `T` is simple and the image of `y` is not central, so it is injective;
* `|PSL₂(q)| ≤ 60`: `|SL₂(4)| = 60`, and `|SL₂(5)| = 120` with `−1` central;
* hence it is bijective (`|T| = |A₅| = 60`).

Generators: over `𝔽₄ = {0, 1, ω, ω + 1}` (`ω² = ω + 1`), `x ↦ [[1,0],[ω,1]]`,
`y ↦ [[0,1],[1,1]]`, `z ↦ [[1,1],[ω+1,ω]]`; over `𝔽₅`, `x ↦ S`, `y ↦ (ST)⁻¹`, `z ↦ T` with
`S = [[0,-1],[1,0]]`, `T = [[1,1],[0,1]]`. Matrix identities are checked entrywise by `grind`.
-/

open Matrix MatrixGroups

namespace CDCompact.PSL2Iso

open TauCeti

/-! ### The triangle group `(2, 3, 5)` -/

lemma card_T : Nat.card (TriangleGroup 2 3 5) = 60 := by
  rw [Nat.card_congr TriangleGroup.equivIcosahedral.toEquiv, nat_card_alternatingGroup]
  simp [Nat.factorial]

instance : IsSimpleGroup (TriangleGroup 2 3 5) :=
  haveI : IsSimpleGroup (alternatingGroup (Fin 5)) := alternatingGroup.isSimpleGroup (by simp)
  TriangleGroup.equivIcosahedral.isSimpleGroup

instance : Finite (TriangleGroup 2 3 5) := Nat.finite_of_card_ne_zero (by rw [card_T]; norm_num)

/-- A homomorphism from `T(2,3,5)` not killing `y`, into a group of order `≤ 60`, is bijective. -/
lemma bijective_of {G : Type} [Group G] [Finite G] (f : TriangleGroup 2 3 5 →* G)
    (hf : f (TriangleGroup.y 2 3 5) ≠ 1) (hc : Nat.card G ≤ 60) : Function.Bijective f := by
  have hinj : Function.Injective f := by
    rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal f.ker with h | h
    · exact (MonoidHom.ker_eq_bot_iff f).mp h
    · exact absurd (by rw [← MonoidHom.mem_ker, h]; trivial) hf
  exact hinj.bijective_of_nat_card_le (by rw [card_T]; exact hc)

/-! ### `PSL₂` generalities -/

variable {F : Type} [Field F]

/-- The projection `SL₂ → PSL₂`. -/
abbrev π : SL(2, F) →* PSL(2, F) := QuotientGroup.mk' _

lemma π_eq_one_iff (A : SL(2, F)) :
    π A = 1 ↔ ∃ r : F, r ^ 2 = 1 ∧ scalar (Fin 2) r = (A : Matrix (Fin 2) (Fin 2) F) := by
  rw [QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff]
  exact (Matrix.SpecialLinearGroup.mem_center_iff (A := A)).trans Iff.rfl

lemma π_ne_one (A : SL(2, F)) (h : (A : Matrix (Fin 2) (Fin 2) F) 0 1 ≠ 0) : π A ≠ 1 := by
  rw [Ne, π_eq_one_iff]
  rintro ⟨r, -, hr⟩
  apply h
  rw [← hr]
  simp

lemma π_eq_one_of (A : SL(2, F)) (r : F) (hr : r ^ 2 = 1)
    (h : (A : Matrix (Fin 2) (Fin 2) F) = scalar (Fin 2) r) : π A = 1 :=
  (π_eq_one_iff A).mpr ⟨r, hr, h.symm⟩

/-! ### `q = 4` -/

section Four

variable [CharP F 2] (ω : F) (hω : ω * ω = ω + 1)

include hω

lemma det_x4 : det !![(1 : F), 0; ω, 1] = 1 := by simp [det_fin_two]
lemma det_y4 : det !![(0 : F), 1; 1, 1] = 1 := by
  simp [det_fin_two]; grind
lemma det_z4 : det !![(1 : F), 1; 1 + ω, ω] = 1 := by
  simp [det_fin_two]; grind

/-- The generators in `SL₂(𝔽₄)`. -/
def x4 : SL(2, F) := ⟨!![1, 0; ω, 1], det_x4 ω hω⟩
def y4 : SL(2, F) := ⟨!![0, 1; 1, 1], det_y4 ω hω⟩
def z4 : SL(2, F) := ⟨!![1, 1; 1 + ω, ω], det_z4 ω hω⟩

lemma x4_sq : x4 ω hω ^ 2 = 1 := by
  apply Subtype.ext
  show !![(1 : F), 0; ω, 1] ^ 2 = 1
  rw [pow_two]
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;> grind

lemma y4_cube : y4 ω hω ^ 3 = 1 := by
  apply Subtype.ext
  show !![(0 : F), 1; 1, 1] ^ 3 = 1
  simp only [pow_succ, pow_zero, one_mul]
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;> grind

lemma z4_five : z4 ω hω ^ 5 = 1 := by
  apply Subtype.ext
  show !![(1 : F), 1; 1 + ω, ω] ^ 5 = 1
  simp only [pow_succ, pow_zero, one_mul]
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;> grind

lemma zyx4 : z4 ω hω * y4 ω hω * x4 ω hω = 1 := by
  apply Subtype.ext
  show !![(1 : F), 1; 1 + ω, ω] * !![(0 : F), 1; 1, 1] * !![(1 : F), 0; ω, 1] = 1
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;> grind

/-- `T(2,3,5) → PSL₂(𝔽₄)`. -/
noncomputable def f4 : TriangleGroup 2 3 5 →* PSL(2, F) :=
  TriangleGroup.lift (π (x4 ω hω)) (π (y4 ω hω)) (π (z4 ω hω))
    (by rw [← map_pow, x4_sq, map_one]) (by rw [← map_pow, y4_cube, map_one])
    (by rw [← map_pow, z4_five, map_one]) (by rw [← map_mul, ← map_mul, zyx4, map_one])

lemma f4_y : f4 ω hω (TriangleGroup.y 2 3 5) ≠ 1 := by
  rw [f4, TriangleGroup.lift_y]
  exact π_ne_one _ (by simp [y4])

end Four

/-! ### `q = 5` -/

section Five

instance fact_prime_five : Fact (Nat.Prime 5) := ⟨Nat.prime_five⟩

lemma det5 (a b c d : ZMod 5) (h : a * d - b * c = 1) : det !![a, b; c, d] = 1 := by
  rw [det_fin_two_of]; exact h

def x5 : SL(2, ZMod 5) := ⟨!![0, 4; 1, 0], det5 _ _ _ _ (by decide)⟩
def y5 : SL(2, ZMod 5) := ⟨!![1, 1; 4, 0], det5 _ _ _ _ (by decide)⟩
def z5 : SL(2, ZMod 5) := ⟨!![1, 1; 0, 1], det5 _ _ _ _ (by decide)⟩

lemma π_x5_sq : π x5 ^ 2 = 1 := by
  rw [← map_pow]
  refine π_eq_one_of _ 4 (by decide) ?_
  show !![(0 : ZMod 5), 4; 1, 0] ^ 2 = scalar (Fin 2) 4
  rw [pow_two]
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;> decide

lemma π_y5_cube : π y5 ^ 3 = 1 := by
  rw [← map_pow]
  refine π_eq_one_of _ 4 (by decide) ?_
  show !![(1 : ZMod 5), 1; 4, 0] ^ 3 = scalar (Fin 2) 4
  simp only [pow_succ, pow_zero, one_mul]
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;> decide

lemma π_z5_five : π z5 ^ 5 = 1 := by
  rw [← map_pow]
  refine π_eq_one_of _ 1 (by decide) ?_
  show !![(1 : ZMod 5), 1; 0, 1] ^ 5 = scalar (Fin 2) 1
  simp only [pow_succ, pow_zero, one_mul]
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;> decide

lemma π_zyx5 : π z5 * π y5 * π x5 = 1 := by
  rw [← map_mul, ← map_mul]
  refine π_eq_one_of _ 1 (by decide) ?_
  show !![(1 : ZMod 5), 1; 0, 1] * !![(1 : ZMod 5), 1; 4, 0] * !![(0 : ZMod 5), 4; 1, 0] =
    scalar (Fin 2) 1
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;> decide

/-- `T(2,3,5) → PSL₂(𝔽₅)`. -/
noncomputable def f5 : TriangleGroup 2 3 5 →* PSL(2, ZMod 5) :=
  TriangleGroup.lift (π x5) (π y5) (π z5) π_x5_sq π_y5_cube π_z5_five π_zyx5

lemma f5_y : f5 (TriangleGroup.y 2 3 5) ≠ 1 := by
  rw [f5, TriangleGroup.lift_y]
  exact π_ne_one _ (by simp [y5])

end Five

/-! ### Cardinalities and the isomorphism -/

section Final

variable {F : Type} [Field F] [Finite F]

lemma natCard_PSL_mul (F : Type) [Field F] [Finite F] :
    Nat.card (Subgroup.center SL(2, F)) * Nat.card PSL(2, F) = Nat.card SL(2, F) := by
  exact Subgroup.card_mul_index (Subgroup.center SL(2, F))

lemma natCard_SL_of (hq : Nat.card F = 4) : Nat.card SL(2, F) = 60 := by
  rw [Matrix.card_SL, TauCeti.natCard_GL_fin_two, Nat.card_units, hq]; norm_num

lemma natCard_SL_of'(hq : Nat.card F = 5) : Nat.card SL(2, F) = 120 := by
  rw [Matrix.card_SL, TauCeti.natCard_GL_fin_two, Nat.card_units, hq]; norm_num

lemma natCard_PSL_le_four (hq : Nat.card F = 4) : Nat.card PSL(2, F) ≤ 60 := by
  have h := natCard_PSL_mul F
  rw [natCard_SL_of hq] at h
  have : 0 < Nat.card (Subgroup.center SL(2, F)) := Nat.card_pos
  nlinarith

lemma natCard_PSL_le_five [CharP F 5] (hq : Nat.card F = 5) : Nat.card PSL(2, F) ≤ 60 := by
  have h := natCard_PSL_mul F
  rw [natCard_SL_of' hq] at h
  have hne : (-1 : F) ≠ 1 := by
    intro h1
    have h2 : ((2 : ℕ) : F) = 0 := by
      have : (1 : F) + 1 = 0 := by
        calc (1 : F) + 1 = (-1) + 1 := by rw [h1]
          _ = 0 := by ring
      simpa [one_add_one_eq_two] using this
    have := (CharP.cast_eq_zero_iff F 5 2).mp h2
    omega
  have hd : det (scalar (Fin 2) (-1 : F)) = 1 := by simp [det_fin_two]
  let m : SL(2, F) := ⟨scalar (Fin 2) (-1 : F), hd⟩
  have hm : m ∈ Subgroup.center SL(2, F) :=
    (Matrix.SpecialLinearGroup.mem_center_iff (A := m)).mpr ⟨-1, by simp, rfl⟩
  have hnt : Nontrivial (Subgroup.center SL(2, F)) := by
    refine ⟨⟨⟨m, hm⟩, 1, ?_⟩⟩
    intro hh
    have h3 := congrArg (fun A : Subgroup.center SL(2, F) => ((A : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 0) hh
    simp [m] at h3
    exact hne h3
  have h2 : 1 < Nat.card (Subgroup.center SL(2, F)) := Finite.one_lt_card
  nlinarith

instance : Finite PSL(2, F) := by
  unfold Matrix.ProjectiveSpecialLinearGroup; infer_instance

/-- The comparison `PSL₂(ZMod 5) → PSL₂(F)` for a field `F` of characteristic 5. -/
noncomputable def Φ (φ : ZMod 5 →+* F) : PSL(2, ZMod 5) →* PSL(2, F) :=
  QuotientGroup.map _ _ (Matrix.SpecialLinearGroup.map φ) (by
    intro A hA
    obtain ⟨r, hr, hA'⟩ := (Matrix.SpecialLinearGroup.mem_center_iff (A := A)).mp hA
    refine (Matrix.SpecialLinearGroup.mem_center_iff).mpr ⟨φ r, ?_, ?_⟩
    · simpa [map_pow] using congrArg φ hr
    · ext i j
      have := congrArg (fun M : Matrix (Fin 2) (Fin 2) (ZMod 5) => φ (M i j)) hA'
      simp only [Matrix.scalar_apply, Matrix.diagonal_apply] at this ⊢
      split_ifs at this ⊢ <;> simp_all)

lemma Φ_π (φ : ZMod 5 →+* F) (A : SL(2, ZMod 5)) :
    Φ φ (π A) = π (Matrix.SpecialLinearGroup.map φ A) := rfl

lemma equiv_four (F : Type) [Field F] [Finite F] [CharP F 2] (hq : Nat.card F = 4) :
    Nonempty (TriangleGroup 2 3 5 ≃* PSL(2, F)) := by
  obtain ⟨x, hx0, hx1⟩ : ∃ x : F, x ≠ 0 ∧ x ≠ 1 := by
    by_contra hcon
    push_neg at hcon
    haveI := Fintype.ofFinite F
    have h2 : 2 < Fintype.card F := by rw [← Nat.card_eq_fintype_card, hq]; norm_num
    obtain ⟨a, b, c, hab, hac, hbc⟩ := Fintype.two_lt_card_iff.mp h2
    have ha := hcon a
    have hb := hcon b
    have hc := hcon c
    by_cases a0 : a = 0 <;> by_cases b0 : b = 0 <;> by_cases c0 : c = 0 <;> simp_all
  have h4 : x ^ 4 = x := by
    haveI := Fintype.ofFinite F
    have := FiniteField.pow_card x
    rwa [← Nat.card_eq_fintype_card, hq] at this
  have h2 : (2 : F) = 0 := CharP.ofNat_eq_zero F 2
  have hprod : x * (x - 1) * (x * x + x + 1) = 0 := by linear_combination h4
  have hω : x * x = x + 1 := by
    have hx1' : x - 1 ≠ 0 := sub_ne_zero.mpr hx1
    have h' : x * x + x + 1 = 0 := by
      rcases mul_eq_zero.mp hprod with h | h
      · exact absurd h (mul_ne_zero hx0 hx1')
      · exact h
    linear_combination h' - (x + 1) * h2
  have hb := bijective_of (f4 x hω) (f4_y x hω) (natCard_PSL_le_four hq)
  exact ⟨MulEquiv.ofBijective _ hb⟩

lemma equiv_five (F : Type) [Field F] [Finite F] [CharP F 5] (hq : Nat.card F = 5) :
    Nonempty (TriangleGroup 2 3 5 ≃* PSL(2, F)) := by
  let φ : ZMod 5 →+* F := ZMod.castHom (dvd_refl 5) F
  have hy : ((Φ φ).comp f5) (TriangleGroup.y 2 3 5) ≠ 1 := by
    rw [MonoidHom.comp_apply, f5, TriangleGroup.lift_y, Φ_π]
    refine π_ne_one _ ?_
    change φ ((1 : ZMod 5)) ≠ 0
    simp
  have hb := bijective_of ((Φ φ).comp f5) hy (natCard_PSL_le_five hq)
  exact ⟨MulEquiv.ofBijective _ hb⟩

end Final

end CDCompact.PSL2Iso

open CDCompact.PSL2Iso in
/-- **`PSL₂(4) ≅ PSL₂(5)`** (both are isomorphic to `A₅`). -/
theorem CDCompact.psl2FourFiveIso :
    haveI : Fact (Nat.Prime 5) := ⟨Nat.prime_five⟩
    Nonempty (PSL(2, GaloisField 2 2) ≃* PSL(2, GaloisField 5 1)) := by
  haveI : Fact (Nat.Prime 5) := ⟨Nat.prime_five⟩
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨e4⟩ := equiv_four (GaloisField 2 2) (by rw [GaloisField.card 2 2 (by norm_num)]; norm_num)
  obtain ⟨e5⟩ := equiv_five (GaloisField 5 1) (by rw [GaloisField.card 5 1 (by norm_num)]; norm_num)
  exact ⟨e4.symm.trans e5⟩
