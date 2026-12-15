/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Bridge
import CDCompact.Shared.AlgebraicTopology.CombComplex.Model.CombModelProof
import CDCompact.CD.Reduction.CombRefinement
import CDCompact.Cited.Brown.Topological
import CDCompact.CD.Statement.UnitaryRep
import CDCompact.Shared.AlgebraicTopology.GCW.Acyclic

/-!
# The combinatorial route to the CW main statement

* `model_of_combModel`: by Hurewicz (`IsAcyclic.commutator_eq_top`, proved from TauCeti), the model given by
  `Bridge.combModel` (`Shared/AlgebraicTopology/CombComplex/Model/`) is acyclic
  (`acyclic_of_perfect`: perfect `π₁` and `χ = 1`, so no chain-level identification is needed), and
  has no fixed vertices if `X` has no fixed points.
* `CombRepThm`: the combinatorial representation-side statement for the complexes `combRefinement` produces.
* `hasNontrivialUnitaryRep_of_comb`: the CW statement of [SC25, Theorem A] / Thms B, C follows from
  the proved bridge `Bridge.combModel`, the OS inputs (`FixSolvable`, `IsOSGraph`),
  `combRefinement`, and `CombRepThm`.

## Source

The reduction of [SC25, §3] ends in [SC25, Thm. 3.8]; this module carries it from combinatorial
complexes to the CW statement of [SC25, Theorem A]. The Lean statements take a combinatorial route
instead of the CW route of [SC25]. `CombRepThm` is the statement that both [SC25, Theorem B] and
[PSC25, Theorem C] prove for their groups.
-/

open CategoryTheory Finsupp Set MulAction Topology Topology.RelCWComplex

namespace CDCompact.Comb

open CombComplex

/-- **The model is acyclic and fixed-point-free.** -/
theorem model_of_combModel {G : Type} [Group G] [Finite G]
    {X : Type} [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C] [RelCWComplex.Finite C]
    [MulAction G C] (hadm : IsAdmissibleAction G C) (hdim : DimLE C 2) (hac : IsAcyclic C)
    (hfpf : FixedPointFree G C) :
    ∃ (M : CombComplex G) (_ : Finite M.V) (_ : Finite M.E) (_ : Finite M.F) (x₀ : C)
      (v₀ : M.V), M.Acyclic ∧ ¬ M.HasFixedVertex ∧
        ∃ φ : FundamentalGroup C x₀ →* pi1 M v₀, Function.Surjective φ := by
  obtain ⟨M, hV, hE, hF, ι, v₀, hι, cV, cE, cF, hconn, φ, hφ⟩ :=
    Bridge.combModel G X C hadm hdim hac
  refine ⟨M, hV, hE, hF, ι v₀, v₀, ?_, ?_, φ, hφ⟩
  · have hperf : commutator (pi1 M v₀) = ⊤ := by
      rw [commutator_def, ← Subgroup.map_top_of_surjective φ hφ, ← Subgroup.map_commutator,
        (commutator_def _).symm.trans (hac.commutator_eq_top (ι v₀))]
    refine acyclic_of_perfect v₀ hconn hperf ?_
    rw [cV, cE, cF]
    exact euler_cw C hdim hac
  · rintro ⟨v, hv⟩
    obtain ⟨g, hg⟩ := hfpf (ι v)
    exact hg (by rw [← hι, hv])

/-- **The combinatorial representation-side statement**: every complex of the shape produced by
`combRefinement` has a nontrivial unitary representation of `π₁`, at every vertex. -/
def CombRepThm (G : Type) [Group G] (X : CombComplex G) : Prop :=
  ∀ (K' : CombComplex G) [Finite K'.V] [Finite K'.E] [Finite K'.F] (ψ : PartEmb X K' univ),
    K'.Acyclic → ¬ K'.HasFixedVertex → (∀ e : K'.E, e ∉ range ψ.fE → stabilizer G e = ⊥) →
    (∀ σ : K'.F, stabilizer G σ = ⊥) →
    (Nat.card (orbitRel.Quotient G K'.F) : ℤ) =
      Nat.card (orbitRel.Quotient G K'.E) - Nat.card (orbitRel.Quotient G X.E) + 1 →
    ∀ v : K'.V, ∃ (m : ℕ) (ρ : pi1 K' v →* U m), ρ ≠ 1

/-- **The CW main statement from the combinatorial route.** -/
theorem hasNontrivialUnitaryRep_of_comb {G : Type}
    [Group G] [Finite G] (hFS : FixSolvable G) (X : CombComplex G) [Finite X.V] [Finite X.E]
    (hX : IsOSGraph X) (hRep : CombRepThm G X) {Y : Type} [TopologicalSpace Y] [T2Space Y]
    (C : Set Y) [CWComplex C] [RelCWComplex.Finite C] [MulAction G C]
    (hadm : IsAdmissibleAction G C) (hdim : DimLE C 2) (hac : IsAcyclic C)
    (hfpf : FixedPointFree G C) : HasNontrivialUnitaryRep C := by
  obtain ⟨M, hV, hE, hF, x₀, v₀, hM, h0, e, he⟩ := model_of_combModel C hadm hdim hac hfpf
  obtain ⟨K', hV', hE', hF', v₀', f, ψ, hf, hK', h0', hfreeE, hfreeF, hcount⟩ :=
    combRefinement hFS X hX M hM h0 v₀
  obtain ⟨m, ρ, hρ⟩ := hRep K' ψ hK' h0' hfreeE hfreeF hcount v₀'
  refine ⟨m, x₀, (ρ.comp f).comp e, fun h => hρ (MonoidHom.ext fun γ => ?_)⟩
  obtain ⟨δ, hδ⟩ := hf γ
  obtain ⟨ε, hε⟩ := he δ
  have := congrArg (fun φ : FundamentalGroup C x₀ →* U m => φ ε) h
  simp only [MonoidHom.comp_apply, hε, hδ, MonoidHom.one_apply] at this
  exact this

end CDCompact.Comb

