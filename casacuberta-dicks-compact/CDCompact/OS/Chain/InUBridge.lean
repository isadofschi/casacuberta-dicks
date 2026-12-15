/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Chain.M5b
import CDCompact.OS.S1.Cor110

/-!
# From `InU` to `InUPerm` (given [OS02, Prop. 1.7])
-/

namespace CDCompact.OSChain

open CDCompact CDCompact.Comb

variable {G : Type} [Group G] [Finite G]

/-- `InU ⇒ InUPerm`, given [OS02, Prop. 1.7] at chain level. -/
theorem inUPerm_of_inU {F : Set (Subgroup G)}
    (hF : IsSeparatingFamily F) (hU : InU G F) : InUPerm G F :=
  osCor110Perm_backward hF fun H hH _ => (osCor110Chain_forward hF hU).1 H hH

/-- Contrapositive of `inUPerm_of_inU`. -/
theorem not_inU_of_not_inUPerm {F : Set (Subgroup G)}
    (hF : IsSeparatingFamily F) : ¬ InUPerm G F → ¬ InU G F :=
  fun h hU => h (inUPerm_of_inU hF hU)

/-- `InU` gives a finite combinatorial H-universal `G`-`2`-complex. -/
theorem combComplex_of_inU {F : Set (Subgroup G)}
    (hF : IsSeparatingFamily F) (hU : InU G F) :
    ∃ K : CombComplex G, Finite K.V ∧ Finite K.E ∧ Finite K.F ∧ K.perm.HUniv F :=
  osCor110Comb_backward hF fun H hH _ => (osCor110Chain_forward hF hU).1 H hH

end CDCompact.OSChain
