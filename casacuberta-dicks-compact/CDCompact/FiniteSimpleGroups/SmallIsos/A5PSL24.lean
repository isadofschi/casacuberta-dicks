/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.SmallIsos.PSL2FourFive
import CDCompact.FiniteSimpleGroups.Data.SporadicData
import CDCompact.FiniteSimpleGroups.RankOne.Lemma61P5Group

/-!
# `A₅ ≅ PSL₂(4)`

Both sides are identified with the triangle group `T(2,3,5)`:
- `A₅` by TauCeti's `TriangleGroup.equivIcosahedral`;
- `PSL₂(𝔽₄)` by `PSL2Iso.equiv_four` (`SmallIsos/PSL2FourFive.lean`). That is a homomorphism from
  the simple group `T(2,3,5)` of order 60 that does not kill `y`, into a group of order `≤ 60`.

No group is enumerated.
-/

open scoped MatrixGroups

namespace CDCompact

open TauCeti

/-- **`A₅ ≅ PSL₂(4)`** (classical; e.g. [Hu, II.6.14]). The case `L ≅ A₅` of the CFSG case
split is covered by `PSL₂(4)`. -/
theorem a5PSL24Iso : Nonempty (alternatingGroup (Fin 5) ≃* PSL(2, GaloisField 2 2)) := by
  have hq : Nat.card (GaloisField 2 2) = 4 := by
    rw [GaloisField.card 2 2 (by norm_num)]; norm_num
  obtain ⟨e⟩ := PSL2Iso.equiv_four (GaloisField 2 2) hq
  exact ⟨TriangleGroup.equivIcosahedral.symm.trans e⟩

end CDCompact

namespace CDCompact.RankOne

/-- **`A₅ ≅ L₂(5)`** (classical), from `A₅ ≅ L₂(4)` and `L₂(4) ≅ L₂(5)`. Used to exclude
`A₅ ∈ F` in `L₂(5^k)`, `k ≥ 2`, where the hypothesis of [OS02, Lemma 6.1] is phrased through
`PSL(2, GaloisField 5 1)`. -/
theorem a5PSL25Iso :
    haveI : Fact (Nat.Prime 5) := ⟨by norm_num⟩
    Nonempty (alternatingGroup (Fin 5) ≃* PSL(2, GaloisField 5 1)) := by
  haveI : Fact (Nat.Prime 5) := ⟨Nat.prime_five⟩
  obtain ⟨e1⟩ := a5PSL24Iso
  obtain ⟨e2⟩ := CDCompact.psl2FourFiveIso
  exact ⟨e1.trans e2⟩

end CDCompact.RankOne
