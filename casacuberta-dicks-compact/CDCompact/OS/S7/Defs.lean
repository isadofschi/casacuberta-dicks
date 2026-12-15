/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Data.HigherRankData
import CDCompact.OS.S7.SporadicData
import CDCompact.OS.Defs
import CDCompact.OS.S1.Defs
import CDCompact.OS.Chain.Defs

/-!
# [OS02] §7: sporadic groups and the Tits group

`IsSporadicOrTits G`: `G` is isomorphic to a sporadic simple group or to the Tits group.

The theorems of [OS02] App. D–E (rank `≥ 2`), §7 and the CFSG case split are stated where they are
proved:
* `osLemmaD3`, `osPropE4` ([OS02, Lemma D.3, Prop. E.4], [AS, §5]): `OS/AppE/HigherRank.lean`;
* [OS02, Lemma 7.1]: `osLemma71'` and `pBasisNotInU` (`OS/S7/Lemma71.lean`);
* `osProp72Table` (`OS/S7/Prop72.lean`), `osProp72` (`OS/ThmA/Main.lean`) ([OS02, Prop. 7.2]);
* `cfsgCaseSplit` (`OS/ThmA/CaseSplit.lean`): the case split of [OS02, proof of Theorem A] from
  `TauCeti.ClassificationStatement`.
-/

open TauCeti Topology

namespace CDCompact

/-- `G` is isomorphic to a sporadic simple group or to the Tits group (TauCeti carriers). -/
def IsSporadicOrTits (G : Type) [Group G] : Prop :=
  (∃ s : SporadicName, Nonempty (G ≃* s.Group)) ∨ Nonempty (G ≃* TitsGroup)

end CDCompact
