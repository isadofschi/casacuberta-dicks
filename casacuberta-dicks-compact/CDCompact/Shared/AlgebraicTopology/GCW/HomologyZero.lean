/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.Defs
import Mathlib.AlgebraicTopology.SingularHomology.HomologyZero

/-!
# Degree-zero homology detects emptiness

`H₀(∅; ℤ) = 0` while `H₀(Y; ℤ) ≠ 0` for nonempty `Y`. Consequently an inclusion of the empty set
into a nonempty set is never an integral homology equivalence (used for the quotient action on
`X^N` in [OS02, Thm. B] and the main theorem).
-/

open CategoryTheory Limits Topology AlgebraicTopology

namespace CDCompact

/-- Integral singular `H₀` as a functor value. -/
noncomputable abbrev H0 (Y : TopCat.{0}) : ModuleCat.{0} ℤ :=
  ((singularHomologyFunctor (ModuleCat.{0} ℤ) 0).obj (ModuleCat.of ℤ ℤ)).obj Y

lemma isZero_sigma_of_isEmpty {ι : Type} [IsEmpty ι] (R : ModuleCat.{0} ℤ) :
    IsZero (∐ fun _ : ι => R) :=
  (IsZero.iff_id_eq_zero _).mpr (Sigma.hom_ext _ _ fun i => isEmptyElim i)

/-- `H₀` of the empty space vanishes. -/
lemma isZero_H0_of_isEmpty (Y : TopCat.{0}) [IsEmpty Y] : IsZero (H0 Y) :=
  (isZero_sigma_of_isEmpty (ModuleCat.of ℤ ℤ)).of_iso
    (singularHomologyFunctorZeroOfTotallyDisconnectedSpace (ModuleCat.{0} ℤ)
      (ModuleCat.of ℤ ℤ) Y)

lemma not_isZero_int : ¬ IsZero (ModuleCat.of ℤ ℤ) := by
  intro h
  have := (ModuleCat.isZero_iff_subsingleton.mp h).elim (1 : ℤ) 0
  exact one_ne_zero this

/-- `H₀` of a nonempty space does not vanish. -/
lemma not_isZero_H0 (Y : TopCat.{0}) (y : Y) : ¬ IsZero (H0 Y) := by
  intro h
  have hb : IsZero ((TauCeti.reducedSingularHomologyFunctor (ModuleCat.of ℤ ℤ) 0).obj Y ⊞
      ModuleCat.of ℤ ℤ) := h.of_iso (TauCeti.singularHomology₀SplitIso (ModuleCat.of ℤ ℤ) y).symm
  apply not_isZero_int
  rw [IsZero.iff_id_eq_zero]
  rw [← biprod.inr_snd]
  rw [hb.eq_zero_of_src biprod.snd, comp_zero]

end CDCompact
