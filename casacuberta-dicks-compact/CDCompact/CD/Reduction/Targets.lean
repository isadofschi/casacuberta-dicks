/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Model.CombModelProof
import CDCompact.CD.Reduction.CombBridge

/-!
# The reduction ([SC25, Thm. 3.8]) in CW form

`refinementCW`: [SC25, Thm. 3.8] in CW form, from the proved bridge `combModel` and
`Comb.combRefinement`. Theorems B and C (`CD/Assembly/TheoremB.lean`, `CD/Assembly/TheoremC.lean`)
use the same two steps through `Comb.hasNontrivialUnitaryRep_of_comb`.

## Source

[SC25, Thm. 3.8], CW form. [PSC25, §5] uses the same reduction for Theorem C.
-/

open Set MulAction Topology Topology.RelCWComplex

namespace CDCompact.Bridge

open Comb Comb.CombComplex

/-- **The reduction** ([SC25, Thm. 3.8]), CW form, with the OS inputs as
hypotheses: `FixSolvable G` (isotropy groups of fixed point free acyclic 2-complexes are
solvable; from OS Theorem A and Lemma 1.2) and an Oliver–Segev graph `X₀`. A fixed point free
finite acyclic `G`-complex `C` of dimension `≤ 2` has a `π₁`-epimorphism onto a combinatorial
fixed point free acyclic `G`-complex `K'` containing `X₀` (with the same vertices) together with
free orbits of edges and of 2-cells, with one more 2-cell orbit than added edge orbit. -/
theorem refinementCW :
    ∀ (G : Type) [Group G] [Finite G], FixSolvable G →
      ∀ (X₀ : CombComplex G) [Finite X₀.V] [Finite X₀.E], X₀.IsOSGraph →
      ∀ (Y : Type) [TopologicalSpace Y] [T2Space Y] (C : Set Y) [CWComplex C]
        [RelCWComplex.Finite C] [MulAction G C],
      IsAdmissibleAction G C → DimLE C 2 → IsAcyclic C → FixedPointFree G C →
      ∃ (x₀ : C) (K' : CombComplex G) (_ : Finite K'.V) (_ : Finite K'.E) (_ : Finite K'.F)
        (v₀' : K'.V) (f : FundamentalGroup C x₀ →* pi1 K' v₀') (ψ : PartEmb X₀ K' univ),
        Function.Surjective f ∧ K'.Acyclic ∧ ¬ K'.HasFixedVertex ∧
          (∀ e : K'.E, e ∉ range ψ.fE → stabilizer G e = ⊥) ∧
          (∀ σ : K'.F, stabilizer G σ = ⊥) ∧
          (Nat.card (orbitRel.Quotient G K'.F) : ℤ) =
            Nat.card (orbitRel.Quotient G K'.E) - Nat.card (orbitRel.Quotient G X₀.E) + 1 := by
  intro G _ _ hFS X₀ _ _ hX Y _ _ C _ _ _ hadm hdim hac hfpf
  obtain ⟨M, hV, hE, hF, x₀, v₀, hM, h0, e, he⟩ :=
    Comb.model_of_combModel C hadm hdim hac hfpf
  obtain ⟨K', hV', hE', hF', v₀', f, ψ, hf, hK', h0', hfreeE, hfreeF, hcount⟩ :=
    combRefinement hFS X₀ hX M hM h0 v₀
  exact ⟨x₀, K', hV', hE', hF', v₀', f.comp e, ψ, hf.comp he, hK', h0', hfreeE, hfreeF, hcount⟩

end CDCompact.Bridge
