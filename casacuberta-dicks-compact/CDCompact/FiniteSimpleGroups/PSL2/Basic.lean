/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import TauCeti.Topology.Compactification.OnePoint.ProjectiveLine
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.FixedPoints
import CDCompact.Shared.GroupTheory.Subgroup.Map

/-!
# `PSL₂(q)`: orders and the action on the projective line

Basic layer of the `PSL₂(q)` core library. `F` is a finite field with
`q = |F|` elements; `PSL(2, F) = SL(2, F) ⧸ Z` (Mathlib's `Matrix.ProjectiveSpecialLinearGroup`)
acts on the projective line `P¹(F) = OnePoint F` by Möbius transformations (TauCeti's
`OnePoint.instMulActionPSL`). Main results:

* `PSL2.mem_center_SL_iff` (`Z = {±1}`), `PSL2.card_center` (`|Z| = gcd(2, q-1)`),
  `PSL2.card_SL` (`|SL₂(q)| = q(q²-1)`), `PSL2.card_PSL` (`|PSL₂(q)|·d = q(q²-1)`);
* `PSL2.card_onePoint` (`|P¹| = q + 1`), `PSL2.exists_smul_zero_infty` (2-transitivity),
  `PSL2.ncard_fixedBy_le_two` (a nontrivial element fixes at most two points),
  `PSL2.isPreprimitive` and `PSL2.isCoatom_stabilizer` (point stabilizers are maximal),
  `PSL2.stabilizer_smul` (conjugates of stabilizers).
-/

open Matrix MulAction OnePoint
open scoped LinearAlgebra.Projectivization
open scoped MatrixGroups

set_option linter.unusedSectionVars false

namespace PSL2

/-- `gcd(2, n)` is `2` for `n` even and `1` for `n` odd. -/
theorem gcd_two_eq (n : ℕ) : Nat.gcd 2 n = if n % 2 = 0 then 2 else 1 := by
  rw [Nat.gcd_rec]
  rcases Nat.mod_two_eq_zero_or_one n with h | h <;> simp [h]

/-! ### `SL₂(q)`, its centre, and `PSL₂(q)` -/

section Field

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

theorem SL_mul_apply (A B : SL(2, F)) (i j : Fin 2) :
    ((A * B : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) i j = A i 0 * B 0 j + A i 1 * B 1 j := by
  rw [Matrix.SpecialLinearGroup.coe_mul, Matrix.mul_apply, Fin.sum_univ_two]

theorem SL_inv_apply (A : SL(2, F)) (i j : Fin 2) :
    ((A⁻¹ : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) i j =
      !![A 1 1, -A 0 1; -A 1 0, A 0 0] i j := by
  rw [Matrix.SpecialLinearGroup.coe_inv, Matrix.adjugate_fin_two]

theorem SL_det (A : SL(2, F)) : A 0 0 * A 1 1 - A 0 1 * A 1 0 = 1 := by
  have h := A.2
  rw [Matrix.det_fin_two] at h
  exact h

/-- The quotient map `SL₂(F) → PSL₂(F)`. -/
abbrev mk : SL(2, F) →* PSL(2, F) := QuotientGroup.mk' (Subgroup.center SL(2, F))

@[simp] theorem mk_apply (A : SL(2, F)) : mk A = (A : PSL(2, F)) := rfl

theorem mk_surjective : Function.Surjective (mk : SL(2, F) →* PSL(2, F)) :=
  QuotientGroup.mk'_surjective _

@[simp] theorem ker_mk : (mk : SL(2, F) →* PSL(2, F)).ker = Subgroup.center SL(2, F) :=
  QuotientGroup.ker_mk' _

theorem mk_eq_one_iff {A : SL(2, F)} : (A : PSL(2, F)) = 1 ↔ A ∈ Subgroup.center SL(2, F) :=
  QuotientGroup.eq_one_iff A

/-- The centre of `SL₂(F)` is `{±1}`. -/
theorem mem_center_SL_iff {A : SL(2, F)} :
    A ∈ Subgroup.center SL(2, F) ↔ A = 1 ∨ A = -1 := by
  rw [Matrix.SpecialLinearGroup.mem_center_iff, Fintype.card_fin]
  constructor
  · rintro ⟨r, hr, hA⟩
    have hr' : r * r = 1 := by rw [← sq]; exact hr
    rcases mul_self_eq_one_iff.mp hr' with h | h
    · left
      apply Subtype.ext
      rw [← hA, h, map_one, Matrix.SpecialLinearGroup.coe_one]
    · right
      apply Subtype.ext
      rw [← hA, h, map_neg, map_one, Matrix.SpecialLinearGroup.coe_neg,
        Matrix.SpecialLinearGroup.coe_one]
  · rintro (rfl | rfl)
    · exact ⟨1, by simp, by rw [map_one, Matrix.SpecialLinearGroup.coe_one]⟩
    · exact ⟨-1, by simp, by rw [map_neg, map_one, Matrix.SpecialLinearGroup.coe_neg,
        Matrix.SpecialLinearGroup.coe_one]⟩

theorem neg_one_SL_eq_one_iff : (-1 : SL(2, F)) = 1 ↔ ringChar F = 2 := by
  rw [← neg_one_eq_one_iff]
  constructor
  · intro h
    have := congrArg (fun A : SL(2, F) => (A : Matrix (Fin 2) (Fin 2) F) 0 0) h
    simpa using this
  · intro h
    ext i j
    fin_cases i <;> fin_cases j <;> simp [h]

/-- `|Z(SL₂(q))| = gcd(2, q - 1)`. -/
theorem card_center : Nat.card (Subgroup.center SL(2, F)) = Nat.gcd 2 (Fintype.card F - 1) := by
  have hset : ((Subgroup.center SL(2, F) : Subgroup SL(2, F)) : Set SL(2, F)) = {1, -1} := by
    ext A
    simp [mem_center_SL_iff]
  have hq := Fintype.one_lt_card (α := F)
  rw [← SetLike.coe_sort_coe, hset, Nat.card_coe_set_eq, gcd_two_eq]
  by_cases h2 : ringChar F = 2
  · have he := FiniteField.even_card_iff_char_two.mp h2
    rw [(neg_one_SL_eq_one_iff).mpr h2, Set.pair_eq_singleton, Set.ncard_singleton,
      if_neg (by omega : ¬ (Fintype.card F - 1) % 2 = 0)]
  · have ho := FiniteField.odd_card_of_char_ne_two h2
    rw [Set.ncard_pair (fun h => h2 (neg_one_SL_eq_one_iff.mp h.symm)), if_pos (by omega)]

theorem card_center_pos : 0 < Nat.card (Subgroup.center SL(2, F)) := Nat.card_pos

/-- `|SL₂(q)| = q (q² - 1)`. -/
theorem card_SL : Nat.card SL(2, F) = Fintype.card F * (Fintype.card F ^ 2 - 1) := by
  rw [Matrix.card_SL_field, Fin.prod_univ_two]
  have hq := Fintype.one_lt_card (α := F)
  set q := Fintype.card F
  have h1 : q ^ 2 - q ^ ((1 : Fin 2) : ℕ) = q * (q - 1) := by
    rw [Fin.val_one, pow_one, Nat.mul_sub_one, sq]
  simp only [Fin.val_zero, pow_zero, h1]
  rw [← mul_assoc, Nat.mul_div_cancel _ (by omega), mul_comm]

/-- `|PSL₂(q)| · gcd(2, q - 1) = q (q² - 1)`. -/
theorem card_PSL :
    Nat.card PSL(2, F) * Nat.gcd 2 (Fintype.card F - 1) =
      Fintype.card F * (Fintype.card F ^ 2 - 1) := by
  rw [← card_SL, ← card_center]
  exact (Subgroup.card_eq_card_quotient_mul_card_subgroup _).symm

/-- For a subgroup `A ≥ Z` of `SL₂(F)`, `|A/Z| · gcd(2, q - 1) = |A|`. -/
theorem card_map_mk {A : Subgroup SL(2, F)} (hA : Subgroup.center SL(2, F) ≤ A) :
    Nat.card (A.map mk) * Nat.gcd 2 (Fintype.card F - 1) = Nat.card A := by
  have h := Subgroup.card_map_mul_card_ker (mk (F := F)) (A := A) (by rwa [ker_mk])
  rw [ker_mk, card_center] at h
  exact h

theorem normalizer_map_mk {A : Subgroup SL(2, F)} (hA : Subgroup.center SL(2, F) ≤ A) :
    Subgroup.normalizer ((A.map mk : Subgroup PSL(2, F)) : Set PSL(2, F)) =
      (Subgroup.normalizer (A : Set SL(2, F))).map mk :=
  Subgroup.normalizer_map_of_ker_le mk_surjective (by rwa [ker_mk])

theorem map_mk_inf {A A' : Subgroup SL(2, F)} (hA : Subgroup.center SL(2, F) ≤ A)
    (hA' : Subgroup.center SL(2, F) ≤ A') : (A ⊓ A').map mk = A.map mk ⊓ A'.map mk :=
  Subgroup.map_inf_of_ker_le mk_surjective (by rwa [ker_mk]) (by rwa [ker_mk])

/-! ### The action on `P¹(F) = OnePoint F` -/

theorem card_onePoint : Nat.card (OnePoint F) = Fintype.card F + 1 := by
  rw [show Nat.card (OnePoint F) = Nat.card (Option F) from rfl, Nat.card_eq_fintype_card,
    Fintype.card_option]

instance : Nontrivial (OnePoint F) := ⟨⟨∞, ((0 : F) : OnePoint F), (coe_ne_infty 0).symm⟩⟩

@[simp] theorem smul_def' (A : SL(2, F)) (c : OnePoint F) :
    (A : PSL(2, F)) • c = (A : GL (Fin 2) F) • c := rfl

/-- **2-transitivity**: two distinct points are the images of `0` and `∞`. -/
theorem exists_smul_zero_infty {a b : OnePoint F} (h : a ≠ b) :
    ∃ g : PSL(2, F), g • ((0 : F) : OnePoint F) = a ∧ g • (∞ : OnePoint F) = b := by
  obtain ⟨g, hdet, h0, hinf⟩ := OnePoint.exists_smul_zero_infty_eq h
  let A : SL(2, F) := ⟨(g : Matrix (Fin 2) (Fin 2) F), hdet⟩
  have hg : Matrix.SpecialLinearGroup.toGL A = g := Units.ext rfl
  exact ⟨(A : PSL(2, F)), by rw [smul_def', hg, h0], by rw [smul_def', hg, hinf]⟩

/-- 2-transitivity, general form. -/
theorem exists_smul_smul {a b a' b' : OnePoint F} (h : a ≠ b) (h' : a' ≠ b') :
    ∃ g : PSL(2, F), g • a = a' ∧ g • b = b' := by
  obtain ⟨g, hg0, hgi⟩ := exists_smul_zero_infty h
  obtain ⟨g', hg0', hgi'⟩ := exists_smul_zero_infty h'
  refine ⟨g' * g⁻¹, ?_, ?_⟩
  · rw [mul_smul, ← hg0, inv_smul_smul, hg0']
  · rw [mul_smul, ← hgi, inv_smul_smul, hgi']

/-- A nontrivial element of `PSL₂(F)` fixes at most two points of `P¹(F)`. -/
theorem ncard_fixedBy_le_two {g : PSL(2, F)} (hg : g ≠ 1) :
    (MulAction.fixedBy (OnePoint F) g).ncard ≤ 2 := by
  obtain ⟨A, rfl⟩ := QuotientGroup.mk_surjective g
  have hA : (A : GL (Fin 2) F) ∉ Subgroup.center (GL (Fin 2) F) := by
    intro hc
    apply hg
    rw [QuotientGroup.eq_one_iff, Subgroup.mem_center_iff]
    intro B
    rw [Subgroup.mem_center_iff] at hc
    apply Matrix.SpecialLinearGroup.toGL_injective
    simpa using hc (B : GL (Fin 2) F)
  have := Matrix.GeneralLinearGroup.ncard_fixedBy_le_two hA
  convert this using 2
  ext x
  exact Iff.rfl

/-- A nontrivial element of `PSL₂(F)` does not fix three distinct points. -/
theorem eq_one_of_fix_three {g : PSL(2, F)} {x y z : OnePoint F} (hxy : x ≠ y) (hxz : x ≠ z)
    (hyz : y ≠ z) (hx : g • x = x) (hy : g • y = y) (hz : g • z = z) : g = 1 := by
  by_contra hg
  have h3 : ({x, y, z} : Set (OnePoint F)).ncard = 3 := Set.ncard_eq_three.mpr ⟨x, y, z, hxy, hxz,
    hyz, rfl⟩
  have hsub : ({x, y, z} : Set (OnePoint F)) ⊆ MulAction.fixedBy (OnePoint F) g := by
    intro w hw
    rcases hw with rfl | rfl | rfl
    · exact hx
    · exact hy
    · exact hz
  have := (Set.ncard_le_ncard hsub (Set.toFinite _)).trans (ncard_fixedBy_le_two hg)
  omega

/-- The action of `PSL₂(F)` on `P¹(F)` is preprimitive (transported from Mathlib's action on
`ℙ F (Fin 2 → F)`). -/
instance isPreprimitive : IsPreprimitive PSL(2, F) (OnePoint F) :=
  IsPreprimitive.of_surjective (M := PSL(2, F)) (α := ℙ F (Fin 2 → F))
    (f := ⟨(equivProjectivization F).symm, fun g p ↦ (equivProjectivization F).injective <| by
      rw [equivProjectivization_psl_smul, Equiv.apply_symm_apply, Equiv.apply_symm_apply]⟩)
    (equivProjectivization F).symm.surjective

/-- **Point stabilizers are maximal subgroups.** -/
theorem isCoatom_stabilizer (x : OnePoint F) : IsCoatom (MulAction.stabilizer PSL(2, F) x) :=
  (isCoatom_stabilizer_iff_preprimitive PSL(2, F) x).mpr inferInstance

/-- Conjugates of stabilizers. -/
theorem stabilizer_smul (g : PSL(2, F)) (x : OnePoint F) :
    (MulAction.stabilizer PSL(2, F) x).map (MulAut.conj g).toMonoidHom =
      MulAction.stabilizer PSL(2, F) (g • x) :=
  (MulAction.stabilizer_smul_eq_stabilizer_map_conj g x).symm

/-- Orbit–stabilizer: `|G_x| · (q + 1) = |PSL₂(q)|`. -/
theorem card_stabilizer_mul (x : OnePoint F) :
    Nat.card (MulAction.stabilizer PSL(2, F) x) * (Fintype.card F + 1) = Nat.card PSL(2, F) := by
  rw [← card_onePoint, ← MulAction.index_stabilizer_of_transitive (G := PSL(2, F)) (x := x)]
  exact Subgroup.card_mul_index _

end Field

end PSL2
