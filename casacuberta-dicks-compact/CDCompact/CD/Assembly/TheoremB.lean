/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Statement.GroupListB
import CDCompact.CD.Assembly.AssembleEven
import CDCompact.CD.Assembly.AssembleOdd
import CDCompact.CD.Assembly.AssembleSuzuki
import CDCompact.FiniteSimpleGroups.Data.GroupFacts
import CDCompact.CD.Reduction.FixSolvable
import CDCompact.CD.Reduction.CombBridge

/-!
# [SC25, Theorem B]

* `MainB.combRepTarget_thmB`: the combinatorial side of [SC25, Theorem B] for every group of the
  list `IsThmBGroup`, from the per-family assemblies (`AssembleEven`, `AssembleOdd`,
  `AssembleSuzuki`) and the group data (`psl2EvenDataExt`, `psl2OddDataExt`, `suzukiDataExt`,
  transported along the isomorphism by `nonempty_*Data`).
* `theoremB`: [SC25, Theorem B], with no hypotheses. By [SC25, Thm. 3.8] and the combinatorial route
  (`Comb.hasNontrivialUnitaryRep_of_comb`) it follows from `FixSolvable`
  (`RankOne.fixSolvable_of_isThmBGroup`, [SC25, Lemma 2.4 + Prop. 2.5]) and the combinatorial side.

## Source

[SC25, Theorem B].
-/

open CDCompact.Comb CDCompact.OSExamples CDCompact.OSChain

namespace CDCompact.MainB

/-- **The combinatorial side of [SC25, Theorem B]**: every group of the list `IsThmBGroup` has an
Oliver–Segev graph `X` for which `CombRepThm G X` holds. -/
theorem combRepTarget_thmB (G : Type) [Group G] [Finite G] (hB : IsThmBGroup G) :
    ∃ (X : CombComplex G) (_ : Finite X.V) (_ : Finite X.E), X.IsOSGraph ∧ CombRepThm G X := by
  rcases hB with ⟨k, hk, hG⟩ | ⟨k, hk, hko, hG⟩ | ⟨p, k, h24, hG⟩ | ⟨n, hn, hG⟩
  · obtain ⟨D⟩ := nonempty_evenData hk hG
    exact AssembleEven.exists_isOSGraph_combRepThm_even hk hG D D.T_cyclic
  · have hq : 11 ≤ 3 ^ k :=
      calc 11 ≤ 3 ^ 3 := by norm_num
        _ ≤ 3 ^ k := Nat.pow_le_pow_right (by norm_num) hk
    have h3 := Nat.three_pow_mod_twentyFour_of_odd hko
    obtain ⟨D⟩ := nonempty_oddData (by norm_num) hq (Or.inl (by omega)) hG
    exact AssembleOdd.exists_isOSGraph_combRepThm_three_pow hk hko hG D D.T_cyclic
  · have hp2 : p ≠ 2 := by
      rintro rfl
      rcases Nat.eq_zero_or_pos k with rfl | hk
      · simp at h24
      · obtain ⟨m, hm⟩ : 2 ∣ 2 ^ k := dvd_pow_self 2 hk.ne'
        rw [hm] at h24
        omega
    have hq : 11 ≤ p ^ k := by omega
    obtain ⟨D⟩ := nonempty_oddData hp2 hq (Or.inl (by omega)) hG
    rcases h24 with h24 | h24
    · exact AssembleOdd.exists_isOSGraph_combRepThm_odd_11 h24 hG D D.T_cyclic
    · exact AssembleOdd.exists_isOSGraph_combRepThm_odd_19 h24 hG D D.T_cyclic
  · obtain ⟨D⟩ := nonempty_suzukiData hn hG
    exact AssembleSuzuki.exists_isOSGraph_combRepThm_suzuki hn hG D D.T_cyclic

end CDCompact.MainB

namespace CDCompact

open Topology in
/-- **[SC25, Theorem B]**. A finite group of the list `IsThmBGroup` acting
admissibly and without fixed points on a finite acyclic CW complex of dimension `≤ 2`: `π₁` of the
complex has a nontrivial unitary representation. -/
theorem theoremB (G : Type) [Group G] [Finite G] (hG : IsThmBGroup G)
    (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C]
    [RelCWComplex.Finite C] [MulAction G C] (hadm : IsAdmissibleAction G C) (hdim : DimLE C 2)
    (hac : IsAcyclic C) (hfpf : FixedPointFree G C) : HasNontrivialUnitaryRep C := by
  obtain ⟨X₀, _, _, hX₀, hRep⟩ := MainB.combRepTarget_thmB G hG
  exact Comb.hasNontrivialUnitaryRep_of_comb (RankOne.fixSolvable_of_isThmBGroup hG) X₀ hX₀ hRep
    C hadm hdim hac hfpf

end CDCompact
