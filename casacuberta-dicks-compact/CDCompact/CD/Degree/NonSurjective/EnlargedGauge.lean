/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Degree.NonSurjective.EnlargedGaugeB
import CDCompact.CD.Lie.CentralizerU

/-!
# The enlarged gauge at `UL m`

Instantiation of `BrownData.exists_not_surjective_enlarged` (`CD/Degree/NonSurjective/EnlargedGaugeB.lean`) at
`𝔾 = UL m`, `ρL = toUL ρ`, in the exact shape of `CriterionHyp.degree` (`CD/Criterion/Criterion.lean`).

## Source

The generic form of [PSC25, Props. 7.1, 7.2] at `U(m)`.
-/

open scoped Manifold ContDiff Matrix Matrix.Norms.Operator CDCompact.ULInst
attribute [local instance] Matrix.linftyOpTopologicalSpace Matrix.linftyOpContinuousStar
  LieGroup.minSmoothness_of_isRCLikeNormedField

namespace CDCompact.EnlargedGauge

noncomputable section

open Module BrownData

variable {G : Type} [Group G] {m : ℕ}
variable {D : BrownData.{0, 0, 0} G} [Fintype D.E] [Fintype D.V] [DecidableEq D.V]

/-- **Enlarged gauge at `UL m`.** `SX ⊇ T ∪ {η}`, `L` compatible with `SX`,
`∑_{SX} dim C(G_e) − ∑_V dim C(G_v) + dim C(G_{v₀}) = m²` and
`∑_{v ≠ v₀} (dim C(L_v) − dim C(G_v)) > 0` ⇒ hypothesis (D) of the criterion, with trivial
insertions. The Lean statement is a generic form of [PSC25, Props. 7.1, 7.2]. -/
theorem exists_not_surjective_UL (ρ : G →* U m) {L : D.V → Subgroup G} {SX : Finset D.E}
    {η : D.E} (hL : EGAdm L SX) (hT : ∀ v e, D.par v = some e → e ∈ SX) (hηt : η ∈ SX)
    (hη : ∀ v, D.par v ≠ some η)
    (hlt : 0 < ∑ v ∈ Finset.univ.erase D.root,
      ((Comb.dimCent (ULI m) (toUL ρ) (L v) : ℤ) - Comb.dimCent (ULI m) (toUL ρ) (D.Gv v)))
    (hdim : ∑ e ∈ SX, (Comb.dimCent (ULI m) (toUL ρ) (D.Ge e) : ℤ) -
      ∑ v, (Comb.dimCent (ULI m) (toUL ρ) (D.Gv v) : ℤ) +
        Comb.dimCent (ULI m) (toUL ρ) (D.Gv D.root) = (m : ℤ) ^ 2) :
    ∃ (cc cc' : D.V → UL m) (η' : D.E), D.IsAdmissibleInsertion (toUL ρ) cc ∧
      D.IsAdmissibleInsertion (toUL ρ) cc' ∧ (∀ v, D.par v ≠ some η') ∧
      ¬ Function.Surjective (fun τ : D.Moduli (toUL ρ) => D.deformX (toUL ρ) cc cc' η' τ) :=
  BrownData.exists_not_surjective_enlarged (I := ULI m) hL hT hηt hη hlt
    (by rw [finrank_ULModel]; exact_mod_cast hdim)

end

end CDCompact.EnlargedGauge
