/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.LieRankTwo.TypeA
import CDCompact.FiniteSimpleGroups.LieRankTwo.TypeTwistedA
import CDCompact.FiniteSimpleGroups.LieRankTwo.TypeC
import CDCompact.FiniteSimpleGroups.LieRankTwo.TypeB2
import CDCompact.FiniteSimpleGroups.LieRankTwo.TypeExc
import CDCompact.FiniteSimpleGroups.LieRankTwo.ReeF4

/-!
# Groups of Lie rank `≥ 2` carry parabolic data

Every family of Lie rank `≥ 2` carries the parabolic data used by [OS02, Prop. E.4]: the families
`A`, `²A`, `C`, `B/D` (with `B₂`), the exceptional families and `²F₄`.
-/

open TauCeti

namespace CDCompact

/-- **Groups of Lie type of rank `≥ 2` carry parabolic data** ([Carter, *Simple groups of Lie
type*, Ch. 5, 8, 13], [GLS3, §2.3–2.6]; [OS02, Lemmas D.1, D.2]): for every TauCeti Lie-type index
of (relative) Lie rank `≥ 2` the carrier (a finite simple group of Lie type) has
`RankTwoParabolicData`. For the twisted groups the roots are the orbits of the graph automorphism
and the root subgroups are the `σ`-fixed ones ([Carter, 13.5–13.6]); the rank used is the relative
rank: `≥ 2` for `²A_r` (`r ≥ 3`), `²D_r`, `³D₄`, `²E₆` and `²F₄(q)`, `q = 2^{2m+1} ≥ 8`. -/
theorem lieRankTwoDataExt :
    ∀ d : ValidLieTypeIndex, IsHigherRankIndex d → Nonempty (RankTwoParabolicData d.Group) := by
  intro d hd
  rcases d with ⟨i, hi⟩
  cases i
  · exact lieRankTwoDataA ⟨_, hi⟩ trivial hd
  · exact lieRankTwoDataTwistedA ⟨_, hi⟩ trivial hd
  · exact lieRankTwoDataBD ⟨_, hi⟩ trivial hd
  · exact lieRankTwoDataC ⟨_, hi⟩ trivial hd
  · exact lieRankTwoDataBD ⟨_, hi⟩ trivial hd
  · exact lieRankTwoDataBD ⟨_, hi⟩ trivial hd
  · exact lieRankTwoDataExc ⟨_, hi⟩ trivial hd
  · exact lieRankTwoDataExc ⟨_, hi⟩ trivial hd
  · exact lieRankTwoDataExc ⟨_, hi⟩ trivial hd
  · exact lieRankTwoDataExc ⟨_, hi⟩ trivial hd
  · exact lieRankTwoDataExc ⟨_, hi⟩ trivial hd
  · exact lieRankTwoDataExc ⟨_, hi⟩ trivial hd
  · exact lieRankTwoDataExc ⟨_, hi⟩ trivial hd
  · exact hd.elim
  · exact hd.elim
  · exact lieRankTwoDataReeF4 ⟨_, hi⟩ trivial hd
  · exact hd.elim

end CDCompact
