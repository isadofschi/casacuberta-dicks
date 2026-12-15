/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Hurewicz
import CDCompact.Shared.AlgebraicTopology.CombComplex.CellMap.Defs

/-!
# Simply connected with `H₂ = 0` implies acyclic

`acyclic_of_simplyConnected_of_h2Zero` holds for combinatorial 2-complexes of any cardinality. It
is a special case of `CDCompact.Comb.CombComplex.acyclic_of_perfect_of_injective` (degree 1 from
paths `v₀ ⟶ v`, degree 2 from a perfect `π₁` via loop chains, degree 3 is `H2Zero`), since the
trivial group is perfect.
-/

open CategoryTheory CDCompact.Comb CDCompact.Comb.CombComplex

namespace CasacubertaDicks.Comb

/-- **Hurewicz in degree 1, any cardinality.** A simply connected combinatorial complex with
`H₂ = 0` is acyclic. -/
theorem acyclic_of_simplyConnected_of_h2Zero {Γ : Type} [Group Γ] (K : CombComplex Γ)
    (hsc : SimplyConnected K) (h2 : H2Zero K) : K.Acyclic := by
  obtain ⟨⟨⟨v₀⟩, hconn⟩, hpi⟩ := hsc
  haveI := hpi v₀
  have hperf : commutator (pi1 K v₀) = ⊤ := by
    rw [eq_top_iff]; intro x _
    rw [Subsingleton.elim x 1]; exact Subgroup.one_mem _
  exact acyclic_of_perfect_of_injective v₀ (hconn v₀) hperf h2

end CasacubertaDicks.Comb
