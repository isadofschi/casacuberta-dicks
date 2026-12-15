/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Basic

/-!
# Fixed edges of a combinatorial `G`-complex

* `K.FE H`: the edges of `K` fixed by every element of the subgroup `H`; the endpoints of an
  `H`-fixed edge are `H`-fixed (`fixedFE_src`, `fixedFE_tgt`).
* The stabilizer of an edge fixes its endpoints (`stab_le_src`, `stab_le_tgt`).
-/

open MulAction

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] (K : CombComplex G) (H : Subgroup G)

/-- `H`-fixed edges. -/
def FE : Set K.E := {e | ∀ h ∈ H, h • e = e}

lemma stab_le_src (e : K.E) : stabilizer G e ≤ stabilizer G (K.src e) := fun h hh => by
  rw [mem_stabilizer_iff, ← K.smul_src, mem_stabilizer_iff.mp hh]

lemma stab_le_tgt (e : K.E) : stabilizer G e ≤ stabilizer G (K.tgt e) := fun h hh => by
  rw [mem_stabilizer_iff, ← K.smul_tgt, mem_stabilizer_iff.mp hh]

variable {K} in
lemma fixedFE_src {H : Subgroup G} {e : K.E} (he : e ∈ K.FE H) :
    ∀ h ∈ H, h • K.src e = K.src e := fun h hh => by rw [← K.smul_src, he h hh]

variable {K} in
lemma fixedFE_tgt {H : Subgroup G} {e : K.E} (he : e ∈ K.FE H) :
    ∀ h ∈ H, h • K.tgt e = K.tgt e := fun h hh => by rw [← K.smul_tgt, he h hh]

end CDCompact.Comb.CombComplex
