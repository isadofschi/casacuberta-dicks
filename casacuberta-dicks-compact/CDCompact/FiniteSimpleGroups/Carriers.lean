/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Data.Groups
import TauCeti.GroupTheory.SpecificGroups.CFSG.BasicProperties.TypeA
import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Candidate

/-!
# TauCeti rank-one carriers as concrete groups

* `isPSL2_of_A1`: a group isomorphic to TauCeti's carrier of `A₁(q)` is `PSL₂(q)` (TauCeti
  `TypeALieIndex.projectiveSpecialLinearEquivGroup`; the carrier of the valid index is
  definitionally that of the type-`A` family, `steinberg_A`).
* `isSuzuki_of_carrier`: a group isomorphic to TauCeti's carrier of `²B₂(2^(2m+1))` is
  `suzukiGroup m` (`SuzukiLieIndex.groupEquivSuzukiGroup`).
-/

open TauCeti

namespace CDCompact.ThmA

theorem isPSL2_of_A1 {L : Type} [Group L] (q : PrimePower) (hv : (LieTypeIndex.A 1 q).Valid)
    (e : L ≃* ValidLieTypeIndex.Group ⟨_, hv⟩) : IsPSL2 L q.p q.exponent :=
  ⟨q.prime_p, ⟨e.trans (TypeALieIndex.projectiveSpecialLinearEquivGroup 1 q hv).symm⟩⟩

theorem isSuzuki_of_carrier {L : Type} [Group L] (m : ℕ) (hv : (LieTypeIndex.suzuki m).Valid)
    (e : L ≃* ValidLieTypeIndex.Group ⟨_, hv⟩) : IsSuzuki L m :=
  ⟨e.trans (SuzukiLieIndex.groupEquivSuzukiGroup m hv)⟩

end CDCompact.ThmA
