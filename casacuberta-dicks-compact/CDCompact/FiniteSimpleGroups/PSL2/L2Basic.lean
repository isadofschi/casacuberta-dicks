/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Data.RankOneData
import CDCompact.Shared.GroupTheory.SubgroupConj
import Mathlib
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Perfect
import CDCompact.Shared.GroupTheory.Solvable

/-!
# Group-theoretic helpers for [OS02, Lemma 6.1]

* orders of `SL₂(K)`, `PGL₂(K)`, `PSL₂(K)` over a finite field (`q` odd for `PSL₂`);
* `PSL₂(K)` and `PGL₂(K)` are not solvable for `|K| ≥ 4` (perfectness of `SL₂(K)`).

The facts about separating families (solvable subgroups lie in every separating family; index-`2`
subgroups do not) are [OS02] material: `OS/S6/L2Families.lean`.
-/

open scoped MatrixGroups
open TauCeti

namespace CDCompact.RankOne

/-! ### Orders over finite fields -/

section Cards

variable {K : Type} [Field K] [Finite K]

lemma card_SL2_field : Nat.card (Matrix.SpecialLinearGroup (Fin 2) K) =
    Nat.card K * (Nat.card K ^ 2 - 1) := by
  classical
  letI := Fintype.ofFinite K
  have h := Matrix.card_SL_mul_card_units (n := Fin 2) (R := K)
  rw [Matrix.card_GL_field, Fin.prod_univ_two, Nat.card_units,
    Nat.card_eq_fintype_card (α := K)] at h
  rw [Nat.card_eq_fintype_card (α := K)]
  set q := Fintype.card K
  have hq : 1 < q := Fintype.one_lt_card
  simp only [Fin.val_zero, Fin.val_one, pow_zero, pow_one] at h
  have hq1 : 0 < q - 1 := by omega
  refine Nat.eq_of_mul_eq_mul_right hq1 ?_
  rw [h]
  have e : q ^ 2 - q = q * (q - 1) := by rw [Nat.mul_sub, mul_one, sq]
  rw [e]
  ring

lemma card_center_GL2 : Nat.card (Subgroup.center (GL (Fin 2) K)) = Nat.card K - 1 := by
  rw [Matrix.GeneralLinearGroup.center_eq_range_scalar, ← Nat.card_units]
  refine Nat.card_congr (MonoidHom.ofInjective (f := Matrix.GeneralLinearGroup.scalar (Fin 2))
    ?_).toEquiv.symm
  intro a b h
  have := congrArg (fun g : GL (Fin 2) K => (g : Matrix (Fin 2) (Fin 2) K) 0 0) h
  simp only [Matrix.GeneralLinearGroup.coe_scalar, Matrix.scalar_apply, Matrix.diagonal_apply_eq]
    at this
  exact Units.ext this

lemma card_PGL2_field : Nat.card (PGL2 K) = Nat.card K * (Nat.card K ^ 2 - 1) := by
  have h1 := Subgroup.card_eq_card_quotient_mul_card_subgroup (Subgroup.center (GL (Fin 2) K))
  have h2 := Matrix.card_SL_mul_card_units (n := Fin 2) (R := K)
  rw [card_center_GL2] at h1
  rw [Nat.card_units] at h2
  rw [← card_SL2_field]
  have hq : 1 < Nat.card K := Finite.one_lt_card
  exact Nat.eq_of_mul_eq_mul_right (by omega : 0 < Nat.card K - 1) (h1.symm.trans h2.symm)

lemma card_center_SL2 (p : ℕ) [CharP K p] (hp : p ≠ 2) :
    Nat.card (Subgroup.center (Matrix.SpecialLinearGroup (Fin 2) K)) = 2 := by
  rw [Nat.card_congr (Matrix.SpecialLinearGroup.center_equiv_rootsOfUnity).toEquiv]
  have : max (Fintype.card (Fin 2)) 1 = 2 := by simp
  rw [this]
  exact (IsPrimitiveRoot.neg_one p hp).card_rootsOfUnity

lemma card_PSL2_field (p : ℕ) [CharP K p] (hp : p ≠ 2) :
    Nat.card PSL(2, K) * 2 = Nat.card K * (Nat.card K ^ 2 - 1) := by
  rw [← card_SL2_field]
  have h1 := Subgroup.card_eq_card_quotient_mul_card_subgroup
    (Subgroup.center (Matrix.SpecialLinearGroup (Fin 2) K))
  rw [card_center_SL2 p hp] at h1
  exact h1.symm

end Cards

section GF

variable (p : ℕ) [Fact p.Prime]

lemma card_GF_sq (j : ℕ) (hj : j ≠ 0) :
    Nat.card (GaloisField p j) * (Nat.card (GaloisField p j) ^ 2 - 1) =
      p ^ j * (p ^ (2 * j) - 1) := by
  rw [GaloisField.card p j hj, ← pow_mul, mul_comm j 2]

lemma card_PSL2_GF (hp : p ≠ 2) (j : ℕ) (hj : j ≠ 0) :
    Nat.card PSL(2, GaloisField p j) * 2 = p ^ j * (p ^ (2 * j) - 1) := by
  rw [card_PSL2_field p hp, card_GF_sq p j hj]

lemma card_PGL2_GF (j : ℕ) (hj : j ≠ 0) :
    Nat.card (PGL2 (GaloisField p j)) = p ^ j * (p ^ (2 * j) - 1) := by
  rw [card_PGL2_field, card_GF_sq p j hj]

end GF

/-! ### Nonsolvability -/

section Solv

variable {K : Type} [Field K] [Finite K]

lemma not_isSolvable_PSL2 (hK : 4 ≤ Nat.card K) : ¬ Group.IsSolvable PSL(2, K) := by
  haveI := Matrix.ProjectiveSpecialLinearGroup.rank_two_simple hK
  haveI : Group.IsPerfect (Matrix.SpecialLinearGroup (Fin 2) K) :=
    ⟨Matrix.SpecialLinearGroup.commutator_eq_top_of_four_le_natCard hK⟩
  exact Group.IsPerfect.not_isSolvable _

/-- The image of `SL₂(K)` in `PGL₂(K)`. -/
noncomputable def slToPGL : Matrix.SpecialLinearGroup (Fin 2) K →* PGL2 K :=
  (QuotientGroup.mk' _).comp Matrix.SpecialLinearGroup.toGL

lemma not_isSolvable_PGL2 (hK : 4 ≤ Nat.card K) : ¬ Group.IsSolvable (PGL2 K) := by
  intro hs
  let R := (slToPGL (K := K)).range
  have hR : Group.IsSolvable R := inferInstance
  haveI : Group.IsPerfect (Matrix.SpecialLinearGroup (Fin 2) K) :=
    ⟨Matrix.SpecialLinearGroup.commutator_eq_top_of_four_le_natCard hK⟩
  haveI : Group.IsPerfect R :=
    Group.IsPerfect.ofSurjective (MonoidHom.rangeRestrict_surjective (slToPGL (K := K)))
  -- the transvection `[[1,1],[0,1]]` is not central in `GL₂`
  let s : Matrix.SpecialLinearGroup (Fin 2) K := ⟨!![1, 1; 0, 1], by simp [Matrix.det_fin_two]⟩
  have hs1 : (slToPGL s : PGL2 K) ≠ 1 := by
    intro h
    have hc : Matrix.SpecialLinearGroup.toGL s ∈ Subgroup.center (GL (Fin 2) K) := by
      have := (QuotientGroup.eq_one_iff (N := Subgroup.center (GL (Fin 2) K)) _).mp h
      exact this
    rw [Matrix.GeneralLinearGroup.center_eq_range_scalar] at hc
    obtain ⟨u, hu⟩ := hc
    have := congrArg (fun g : GL (Fin 2) K => (g : Matrix (Fin 2) (Fin 2) K) 0 1) hu
    simp only [Matrix.GeneralLinearGroup.coe_scalar, Matrix.scalar_apply] at this
    rw [Matrix.diagonal_apply_ne _ (by decide : (0 : Fin 2) ≠ 1)] at this
    change (0 : K) = (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) K) 0 1 at this
    simp at this
  haveI : Nontrivial R := ⟨⟨⟨_, s, rfl⟩, 1, fun h => hs1 (congrArg Subtype.val h)⟩⟩
  exact Group.IsPerfect.not_isSolvable R hR

end Solv

end CDCompact.RankOne
