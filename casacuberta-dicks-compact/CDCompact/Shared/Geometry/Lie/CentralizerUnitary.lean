/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Geometry.Lie.ClosedSubgroupLie
import CDCompact.Shared.Geometry.Lie.LieCalculus
import CDCompact.Shared.AlgebraicTopology.GCW.Defs
import Mathlib.Analysis.CStarAlgebra.Unitary.Connected
import Mathlib.Analysis.CStarAlgebra.Matrix
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Commute
import Mathlib.LinearAlgebra.Eigenspace.Minpoly

/-!
# Centralizers in `U(m)` are path connected ([Stacey, proof of Thm. 3.2]; [SC25, Thm. 4.5])

A unitary matrix `u` is `exp(i H)` with `H = cfc arg u` selfadjoint (the spectrum of a matrix is
finite, so `arg` is continuous on it). `H` commutes with everything commuting with `u` and `u*`.
If `u` centralizes `S ⊆ U(m)`, so does `H`, hence so does the whole path `t ↦ exp(i t H)`.

## References

* [Stacey] A. Stacey, *Finite-dimensional subbundles of loop bundles*, Pacific J. Math. 219
  (2005), 187–199.
-/

open NormedSpace Complex

namespace CDCompact

section Abstract

variable {A : Type*} [CStarAlgebra A]

set_option maxHeartbeats 1000000 in
theorem exists_log_commute_of_continuousOn (u : unitary A)
    (hc : ContinuousOn arg (spectrum ℂ (u : A))) :
    ∃ H : selfAdjoint A, selfAdjoint.expUnitary H = u ∧
      ∀ b : A, Commute (u : A) b → Commute (star (u : A)) b → Commute (H : A) b := by
  refine ⟨⟨cfc (arg · : ℂ → ℂ) (u : A), .cfc_arg (u : A)⟩, ?_, ?_⟩
  · ext
    rw [selfAdjoint.expUnitary_coe, ← CFC.exp_eq_normedSpace_exp (𝕜 := ℂ),
      ← cfc_comp_smul .., ← cfc_comp' ..]
    conv_rhs => rw [← cfc_id' ℂ (u : A)]
    congr! 1 with y hy
    have hy₁ : ‖y‖ = 1 := spectrum.norm_eq_one_of_unitary u.2 hy
    have : I * y.arg = log y :=
      Complex.ext (by simp [log_re, hy₁]) (by simp [log_im])
    simpa [← exp_eq_exp_ℂ, this] using exp_log (by aesop)
  · intro b h1 h2
    exact Commute.cfc h1 h2 _

end Abstract

open scoped Matrix.Norms.L2Operator

abbrev MatC (m : ℕ) := Matrix (Fin m) (Fin m) ℂ

/-- **Centralizers in `U(m)` are path connected** ([SC25, Thm. 4.5], from [Stacey, proof of
Thm. 3.2]). For closed subgroups of a Lie group, connected and path connected agree; the
path-connected form is what the homotopy
arguments of [SC25, Lemma 5.9, Prop. 5.11] consume. A centralizer of a set equals that of the
subgroup it generates, so sets cover the paper's "subgroups"; double centralizers `C(C(S))` are
centralizers too. -/
theorem centralizersPathConnectedU :
    ∀ (m : ℕ) (S : Set (U m)), IsPathConnected (Set.centralizer S) := by
  intro m S
  have hjoin : ∀ u ∈ Set.centralizer S, JoinedIn (Set.centralizer S) (1 : U m) u := by
    intro u hu
    obtain ⟨H, hH, hcomm⟩ := exists_log_commute_of_continuousOn (A := MatC m)
      (u : unitary (MatC m)) ((Matrix.finite_spectrum (u : MatC m)).continuousOn _)
    have hHs : ∀ s ∈ S, Commute (H : MatC m) (s : MatC m) := by
      intro s hs
      have hc : Commute u s := (hu s hs).symm
      have h1 : Commute (u : MatC m) (s : MatC m) := by
        have := congrArg Subtype.val hc.eq
        exact (by simpa using this : (u : MatC m) * (s : MatC m) = (s : MatC m) * (u : MatC m))
      have h2 : Commute (star (u : MatC m)) (s : MatC m) := by
        have := congrArg Subtype.val (hc.inv_left).eq
        exact (by simpa [Unitary.star_eq_inv] using this : star (u : MatC m) * (s : MatC m) = (s : MatC m) * star (u : MatC m))
      exact hcomm _ h1 h2
    refine ⟨(selfAdjoint.expUnitaryPathToOne H).cast rfl hH.symm, fun t => ?_⟩
    intro s hs
    apply Subtype.ext
    have hcm : Commute (s : MatC m) (Complex.I • ((t : ℝ) • (H : MatC m))) :=
      ((hHs s hs).symm.smul_right _ |>.smul_right _)
    have := hcm.exp_right.eq
    simpa [selfAdjoint.expUnitary_coe] using this
  refine isPathConnected_iff.2 ⟨⟨1, fun s _ => by simp⟩, fun x hx y hy => ?_⟩
  exact (hjoin x hx).symm.trans (hjoin y hy)

end CDCompact
