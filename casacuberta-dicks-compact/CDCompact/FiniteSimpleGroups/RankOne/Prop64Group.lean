/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.L2Class
import TauCeti.RepresentationTheory.CharacterTable.Solvable

/-!
# Group-theoretic facts for [OS02, Prop. 6.4]

* `PSL₂(K)` and `PGL₂(K)` over a field with `|K| ≤ 3` are solvable (Burnside);
* `PSL₂(K)` embeds in `PGL₂(K)`.
-/

open scoped MatrixGroups
open TauCeti

namespace CDCompact.RankOne

section Small

variable {K : Type} [Field K] [Finite K]

lemma card_cases_small (hK : Nat.card K < 4) : Nat.card K = 2 ∨ Nat.card K = 3 := by
  have : 1 < Nat.card K := Finite.one_lt_card
  omega

lemma card_SL_dvd_24 (hK : Nat.card K < 4) :
    Nat.card (Matrix.SpecialLinearGroup (Fin 2) K) ∣ 24 := by
  rw [card_SL2_field]
  rcases card_cases_small hK with h | h <;> rw [h] <;> norm_num

lemma card_PGL_dvd_24 (hK : Nat.card K < 4) : Nat.card (PGL2 K) ∣ 24 := by
  rw [card_PGL2_field]
  rcases card_cases_small hK with h | h <;> rw [h] <;> norm_num

lemma card_PSL_dvd_SL :
    Nat.card PSL(2, K) ∣ Nat.card (Matrix.SpecialLinearGroup (Fin 2) K) :=
  Dvd.intro _ (Subgroup.card_eq_card_quotient_mul_card_subgroup
    (Subgroup.center (Matrix.SpecialLinearGroup (Fin 2) K))).symm

lemma four_le_of_PSL {H : Type*} [Group H] (e : H ≃* PSL(2, K)) (hns : ¬ Group.IsSolvable H) :
    4 ≤ Nat.card K := by
  by_contra h
  push Not at h
  apply hns
  haveI : Finite H := Finite.of_equiv _ e.symm.toEquiv
  refine isSolvable_of_card_dvd_prime_pow_mul_prime_pow (p := 2) (q := 3) (a := 3) (b := 1)
    Nat.prime_two Nat.prime_three ?_
  rw [Nat.card_congr e.toEquiv]
  exact (card_PSL_dvd_SL.trans (card_SL_dvd_24 h)).trans (by norm_num)

lemma four_le_of_PGL {H : Type*} [Group H] (e : H ≃* PGL2 K) (hns : ¬ Group.IsSolvable H) :
    4 ≤ Nat.card K := by
  by_contra h
  push Not at h
  apply hns
  haveI : Finite H := Finite.of_equiv _ e.symm.toEquiv
  refine isSolvable_of_card_dvd_prime_pow_mul_prime_pow (p := 2) (q := 3) (a := 3) (b := 1)
    Nat.prime_two Nat.prime_three ?_
  rw [Nat.card_congr e.toEquiv]
  exact (card_PGL_dvd_24 h).trans (by norm_num)

end Small

section Embed

variable {K : Type} [Field K] [Finite K]

lemma slToPGL_eq_one_iff (g : Matrix.SpecialLinearGroup (Fin 2) K) :
    slToPGL g = 1 ↔ g ∈ Subgroup.center (Matrix.SpecialLinearGroup (Fin 2) K) := by
  constructor
  · intro h
    have hc : Matrix.SpecialLinearGroup.toGL g ∈ Subgroup.center (GL (Fin 2) K) :=
      (QuotientGroup.eq_one_iff (N := Subgroup.center (GL (Fin 2) K)) _).mp h
    rw [Matrix.GeneralLinearGroup.center_eq_range_scalar] at hc
    obtain ⟨u, hu⟩ := hc
    have hm : Matrix.scalar (Fin 2) (u : K) = (g : Matrix (Fin 2) (Fin 2) K) := by
      have := congrArg (fun x : GL (Fin 2) K => (x : Matrix (Fin 2) (Fin 2) K)) hu
      simpa using this
    rw [Matrix.SpecialLinearGroup.mem_center_iff]
    refine ⟨u, ?_, hm⟩
    have h1 := g.2
    rw [← hm] at h1
    simp only [Matrix.scalar_apply, Matrix.det_diagonal, Fin.prod_univ_two] at h1
    rw [Fintype.card_fin, sq]; exact h1
  · intro h
    obtain ⟨r, hr, hrg⟩ := Matrix.SpecialLinearGroup.mem_center_iff.mp h
    have hr0 : r ≠ 0 := fun h0 => by simp [h0] at hr
    have : Matrix.SpecialLinearGroup.toGL g ∈ Subgroup.center (GL (Fin 2) K) := by
      rw [Matrix.GeneralLinearGroup.center_eq_range_scalar]
      refine ⟨Units.mk0 r hr0, Units.ext ?_⟩
      simpa using hrg
    exact (QuotientGroup.eq_one_iff (N := Subgroup.center (GL (Fin 2) K)) _).mpr this

/-- `PSL₂(K)` is isomorphic to a subgroup of `PGL₂(K)`. -/
lemma exists_psl_subgroup : ∃ R : Subgroup (PGL2 K), Nonempty (R ≃* PSL(2, K)) := by
  let f : PSL(2, K) →* PGL2 K := QuotientGroup.lift _ (slToPGL (K := K)) (fun g hg =>
    (slToPGL_eq_one_iff g).mpr hg)
  have hf : Function.Injective f := by
    rw [← MonoidHom.ker_eq_bot_iff, eq_bot_iff]
    intro x hx
    induction x using QuotientGroup.induction_on with | H g =>
    rw [MonoidHom.mem_ker] at hx
    have : slToPGL g = 1 := hx
    rw [Subgroup.mem_bot, QuotientGroup.eq_one_iff]
    exact (slToPGL_eq_one_iff g).mp this
  exact ⟨f.range, ⟨(MonoidHom.ofInjective hf).symm⟩⟩

end Embed

end CDCompact.RankOne
