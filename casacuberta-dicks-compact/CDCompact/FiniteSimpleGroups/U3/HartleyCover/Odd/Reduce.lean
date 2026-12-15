/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Geo.Frame
import CFSG.FeitThompson.OddOrderTheorem
import CDCompact.Shared.GroupTheory.Subgroup.Basic

/-!
# (N) reduction to elementary abelian subgroups

`exists_elemAbelian_normalizer`: a nontrivial subgroup `P` of odd order of a finite group has a
nontrivial elementary abelian `p`-subgroup `E ≤ P` (`p` an odd prime) with `N(P) ≤ N(E)`.

Proof: `P` is solvable (Feit–Thompson, vendored `CFSG.FeitThompson.isSolvable_of_odd_natCard`); the
last nontrivial term `A` of the derived series `P, [P,P], …` (computed in `G`, so every `n ∈ N(P)`
preserves it) is abelian, and `E = {x ∈ A | x^p = 1}` for a prime `p ∣ |A|`.
-/

open Subgroup (conjugateBy conjugateBy_commutator mem_conjugateBy mem_normalizer_iff_conjugateBy_eq)
open CDCompact.RankOne

noncomputable section

namespace CDCompact.HartleyCover

variable {G : Type} [Group G]

/-- `E` is an elementary abelian `p`-subgroup. -/
structure IsElemAbelian (p : ℕ) (E : Subgroup G) : Prop where
  prime : p.Prime
  comm : ∀ a ∈ E, ∀ b ∈ E, a * b = b * a
  pow : ∀ a ∈ E, a ^ p = 1

/-- The subgroup `{x ∈ A | x^p = 1}` of an abelian `A`. -/
def omegaSub (A : Subgroup G) (hA : ∀ a ∈ A, ∀ b ∈ A, a * b = b * a) (p : ℕ) : Subgroup G where
  carrier := {x | x ∈ A ∧ x ^ p = 1}
  mul_mem' {a b} ha hb := ⟨A.mul_mem ha.1 hb.1, by
    rw [(Commute.mul_pow (hA a ha.1 b hb.1)), ha.2, hb.2, one_mul]⟩
  one_mem' := ⟨A.one_mem, one_pow _⟩
  inv_mem' {a} ha := ⟨A.inv_mem ha.1, by rw [inv_pow, ha.2, inv_one]⟩

theorem exists_elemAbelian_normalizer [Finite G] {P : Subgroup G} (hodd : Odd (Nat.card P))
    (hP : P ≠ ⊥) :
    ∃ p : ℕ, ∃ E : Subgroup G, IsElemAbelian p E ∧ p ≠ 2 ∧ E ≠ ⊥ ∧ E ≤ P ∧
      Subgroup.normalizer (P : Set G) ≤ Subgroup.normalizer (E : Set G) := by
  classical
  have hsolv := CFSG.FeitThompson.isSolvable_of_odd_natCard P hodd
  obtain ⟨m, hm⟩ := hsolv.solvable
  have hex : ∃ m, Subgroup.derivedSeriesIn P (m + 1) = ⊥ := by
    refine ⟨m, ?_⟩
    have h0 : Subgroup.derivedSeriesIn P m = ⊥ := by
      rw [← Subgroup.map_subtype_derivedSeries_eq, hm, Subgroup.map_bot]
    rw [Subgroup.derivedSeriesIn_succ, h0, Subgroup.commutator_bot_left]
  set m0 := Nat.find hex
  set A := Subgroup.derivedSeriesIn P m0 with hAdef
  have hA : A ≠ ⊥ := by
    rcases Nat.eq_zero_or_eq_succ_pred m0 with h | h
    · rw [hAdef, h]; exact hP
    · rw [hAdef, h]; exact Nat.find_min hex (by omega)
  have hAA : ⁅A, A⁆ = ⊥ := Nat.find_spec hex
  have hcomm : ∀ a ∈ A, ∀ b ∈ A, a * b = b * a := by
    intro a ha b hb
    have := Subgroup.commutator_eq_bot_iff_le_centralizer.mp hAA ha
    exact (Subgroup.mem_centralizer_iff.mp this b hb).symm
  obtain ⟨⟨a, ha⟩, ha1⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hA
  have ha1' : a ≠ 1 := fun h => ha1 (Subtype.ext h)
  have haP : a ∈ P := Subgroup.derivedSeriesIn_le_self P m0 ha
  have hord1 : orderOf a ≠ 1 := fun h => ha1' (orderOf_eq_one_iff.mp h)
  have hpos : 0 < orderOf a := orderOf_pos a
  set p := (orderOf a).minFac
  have hp : p.Prime := Nat.minFac_prime hord1
  have hpdvd : p ∣ Nat.card P := (Nat.minFac_dvd _).trans (by
    have := orderOf_dvd_natCard (⟨a, haP⟩ : P)
    rwa [Subgroup.orderOf_mk] at this)
  have hp2 : p ≠ 2 := by
    intro h2
    rw [h2] at hpdvd
    exact (Nat.not_even_iff_odd.mpr hodd) (even_iff_two_dvd.mpr hpdvd)
  set b := a ^ (orderOf a / p)
  have hbA : b ∈ A := A.pow_mem ha _
  have hbp : b ^ p = 1 := by
    rw [← pow_mul, Nat.div_mul_cancel (Nat.minFac_dvd _), pow_orderOf_eq_one]
  have hb1 : b ≠ 1 := by
    intro h
    have hd := orderOf_dvd_of_pow_eq_one h
    have hlt : orderOf a / p < orderOf a := Nat.div_lt_self hpos hp.one_lt
    have hdpos : 0 < orderOf a / p := Nat.div_pos (Nat.minFac_le hpos) hp.pos
    exact absurd (Nat.le_of_dvd hdpos hd) (by omega)
  set E := omegaSub A hcomm p
  refine ⟨p, E, ⟨hp, fun x hx y hy => hcomm x hx.1 y hy.1, fun x hx => hx.2⟩, hp2, ?_,
    fun x hx => Subgroup.derivedSeriesIn_le_self P m0 hx.1, ?_⟩
  · intro h
    have : b ∈ E := ⟨hbA, hbp⟩
    rw [h, Subgroup.mem_bot] at this
    exact hb1 this
  · intro n hn
    have hcA : conjugateBy n A = A := Subgroup.conjugateBy_derivedSeriesIn hn m0
    rw [Subgroup.mem_normalizer_iff]
    intro x
    constructor
    · rintro ⟨hxA, hxp⟩
      refine ⟨?_, by rw [conj_pow, hxp, mul_one, mul_inv_cancel]⟩
      rw [← hcA, mem_conjugateBy]
      simpa [mul_assoc] using hxA
    · rintro ⟨hxA, hxp⟩
      refine ⟨?_, ?_⟩
      · rw [← hcA, mem_conjugateBy] at hxA
        simpa [mul_assoc] using hxA
      · rw [conj_pow] at hxp
        have := congrArg (fun y => n⁻¹ * y * n) hxp
        simpa [mul_assoc] using this

end CDCompact.HartleyCover
