/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CasacubertaDicks.Comb.Hurewicz

/-!
# The universal cover of an aspherical complex is contractible

A combinatorial complex `K` is aspherical (`CDCompact.Comb.Aspherical`) when it is connected and
its universal covers have `H₂ = 0`. A universal cover is simply connected, so it is acyclic by
Hurewicz in degree 1 (`acyclic_of_simplyConnected_of_h2Zero`, which holds for possibly infinite
complexes), that is, contractible in the combinatorial sense.
-/

open CDCompact.Comb

namespace CasacubertaDicks.Comb

/-- **The universal cover of an aspherical complex is contractible.** -/
theorem contractible_of_aspherical (Γ Γ' : Type) [Group Γ] [Group Γ'] (K : CombComplex Γ)
    (K' : CombComplex Γ') (p : CellMap K' K) (hA : Aspherical K) (hp : p.IsUniversalCover) :
    Contractible K' := by
  have h2 : H2Zero K' := hA.2 Γ' K' p hp
  exact ⟨hp.2, acyclic_of_simplyConnected_of_h2Zero K' hp.2 h2⟩

end CasacubertaDicks.Comb
