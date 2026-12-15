/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S4.CW
import CDCompact.OS.S4.Cor42
import CDCompact.OS.AppE.FourSubgroup
import CDCompact.OS.S7.Defs
import CDCompact.OS.S1.FamilyTransfer

/-!
# [OS02, Lemma D.3] and [OS02, Prop. E.4]

* `lemmaD3_at`: Lemma D.3 for one complex, from Cor. 4.2 for that complex.
* `osLemmaD3Fin` (unconditional, from `Bridge.osCor42Fin`): Lemma D.3 for finite complexes;
  `osLemmaD3` (unconditional): any cardinality, by the family transfer
  (`OS/S1/FamilyTransfer.lean`).
* `osPropE4Fin` (unconditional), `osPropE4` (unconditional, family transfer): Prop. E.4, from D.3
  and the four-subgroup criterion E.1 (`fourSubgroupCriterion`).
  (`HasFixedPoints2Fin` is defined in `OS/Defs.lean`.)
-/

open Set Topology

namespace CDCompact

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- **[OS02, Lemma D.3] for one complex.** -/
theorem lemmaD3_at {G : Type} [Group G] [Finite G] {C : Set X}
    [CWComplex C] [MulAction G C] (hadm : IsAdmissibleAction G C) (hdim : DimLE C 2)
    (hacyc : IsAcyclic C) (h42 : Cor42At G C) (D : RankTwoParabolicData G) (i : Fin 2) :
    (fixedSet (D.U i ⊔ D.L i) C).Nonempty ∧ (fixedSet (D.V i ⊔ D.L i) C).Nonempty := by
  have h43 := (lemma43_at hadm hdim hacyc h42).1
  by_cases hG : (fixedSet (⊤ : Subgroup G) C).Nonempty
  · exact ⟨hG.mono (fixedSet_anti le_top C), hG.mono (fixedSet_anti le_top C)⟩
  rw [not_nonempty_iff_eq_empty] at hG
  have hsolv : ∀ P : Subgroup G, Group.IsNilpotent P → IsAcyclic (fixedSet P C) := by
    intro P hP
    haveI : Group.IsNilpotent P := hP
    have := (Segev.segevAcyclicFixedSet P X C (hadm.restrict P) hdim hacyc).2 inferInstance
    rwa [fixedSet_top_subgroup] at this
  have hU := hsolv _ (D.nilpotent_U i)
  have hV := hsolv _ (D.nilpotent_V i)
  have hnorm : ∀ {K : Subgroup G}, D.L i ≤ Subgroup.normalizer (K : Set G) →
      ∀ l ∈ D.L i, ∀ p ∈ K, l⁻¹ * p * l ∈ K := fun hK l hl p hp =>
    (Subgroup.mem_normalizer_iff''.mp (hK hl) p).mp hp
  have hLne : (fixedSet (D.L i) C).Nonempty := by
    by_contra hL
    rw [not_nonempty_iff_eq_empty] at hL
    have := h42 (D.L i) (fixedSubcomplex hadm (D.U i)) (fixedSubcomplex hadm (D.V i))
      (isInvariantSet_fixedSet (hnorm (D.L_le_normalizer_U i)))
      (isInvariantSet_fixedSet (hnorm (D.L_le_normalizer_V i))) hU hV
      (by rw [hL]; exact empty_subset _)
    obtain ⟨z, hzU, hzV⟩ := this
    have hz := fixedSet_inter_subset_sup (D.U i) (D.V i) ⟨hzU, hzV⟩
    rw [D.sup_U_V i, hG] at hz
    exact hz
  exact ⟨h43 _ _ (D.L_le_normalizer_U i) hLne hU.1 |>.mono (by rw [sup_comm]) |> fun h => by
      simpa [sup_comm] using h43 (D.L i) (D.U i) (D.L_le_normalizer_U i) hLne hU.1,
    by simpa [sup_comm] using h43 (D.L i) (D.V i) (D.L_le_normalizer_V i) hLne hV.1⟩

/-- **[OS02, Lemma D.3] for finite complexes.** -/
theorem osLemmaD3Fin :
    ∀ (G : Type) [Group G] [Finite G] (D : RankTwoParabolicData G) (i : Fin 2)
      (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C]
      [RelCWComplex.Finite C] [MulAction G C],
      IsAdmissibleAction G C → DimLE C 2 → IsAcyclic C →
        (fixedSet (D.U i ⊔ D.L i) C).Nonempty ∧ (fixedSet (D.V i ⊔ D.L i) C).Nonempty := by
  intro G _ _ D i X _ _ C _ _ _ hadm hdim hacyc
  refine lemmaD3_at hadm hdim hacyc ?_ D i
  exact fun L A B hA hB hAa hBa hcov =>
    Bridge.osCor42Fin L X C (hadm.restrict L) hdim hacyc A B hA hB hAa hBa
      (by rw [fixedSet_top_subgroup]; exact hcov)

/-- The `E.4` step on one complex: Lemma D.3 on `C` and the four-subgroup criterion on `C`. -/
theorem propE4_at {G : Type} [Group G] [Finite G] {C : Set X} [CWComplex C] [MulAction G C]
    (hadm : IsAdmissibleAction G C) (hdim : DimLE C 2) (hacyc : IsAcyclic C)
    (D : RankTwoParabolicData G)
    (hD3 : ∀ i : Fin 2, (fixedSet (D.U i ⊔ D.L i) C).Nonempty ∧
      (fixedSet (D.V i ⊔ D.L i) C).Nonempty)
    (hE1 : ∀ H : Fin 4 → Subgroup G,
      (∀ i : Fin 4, (fixedSet (⨆ (j : Fin 4) (_ : j ≠ i), H j) C).Nonempty) →
      (fixedSet (⨆ i, H i) C).Nonempty) :
    (fixedSet (⊤ : Subgroup G) C).Nonempty := by
  have := hE1 D.H (fun k => by
    obtain ⟨i, h | h⟩ := D.triple_le k
    · exact (hD3 i).1.mono (fixedSet_anti h C)
    · exact (hD3 i).2.mono (fixedSet_anti h C))
  rwa [D.iSup_H] at this

/-- **[OS02, Prop. E.4] for finite complexes**, from Lemma D.3 and the four-subgroup criterion. -/
theorem osPropE4Fin (G : Type) [Group G] [Finite G]
    (hD : Nonempty (RankTwoParabolicData G)) : HasFixedPoints2Fin G := by
  obtain ⟨D⟩ := hD
  intro X _ _ C _ _ _ hadm hdim hacyc
  exact propE4_at hadm hdim hacyc D (fun i => osLemmaD3Fin G D i X C hadm hdim hacyc)
    (fun H hH => fourSubgroupCriterion G X C hadm hdim hacyc H hH)

/-- **[OS02, Lemma D.3]**. For a group with `RankTwoParabolicData` and
any 2-dimensional acyclic `G`-complex `X`, the parabolics `P_{J_i} = U_{J_i} L_{J_i}` and
`P'_{J_i} = V_{J_i} L_{J_i}` have fixed points. (Proof: if `X^G = ∅`, `X^{U_J}`, `X^{V_J}` are
acyclic, disjoint and `L_J`-invariant; Cor. 4.2 gives `X^{L_J} ≠ ∅`, then Lemma 4.3(a).)

**[OS02, Lemma D.3]** for complexes of any cardinality: `osLemmaD3Fin` and the family
transfer (`fixedSet_nonempty_of_fin`). -/
theorem osLemmaD3 :
    ∀ (G : Type) [Group G] [Finite G] (D : RankTwoParabolicData G) (i : Fin 2)
      (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C] [MulAction G C],
      IsAdmissibleAction G C → DimLE C 2 → IsAcyclic C →
        (fixedSet (D.U i ⊔ D.L i) C).Nonempty ∧ (fixedSet (D.V i ⊔ D.L i) C).Nonempty := by
  intro G _ _ D i X _ _ C _ _ hadm hdim hacyc
  exact ⟨fixedSet_nonempty_of_fin _ (fun X' _ _ C' _ _ _ hadm' hdim' hacyc' =>
      (osLemmaD3Fin G D i X' C' hadm' hdim' hacyc').1) hadm hdim hacyc,
    fixedSet_nonempty_of_fin _ (fun X' _ _ C' _ _ _ hadm' hdim' hacyc' =>
      (osLemmaD3Fin G D i X' C' hadm' hdim' hacyc').2) hadm hdim hacyc⟩

/-- **[OS02, Prop. E.4]**, [AS, §5]. A finite group with
`RankTwoParabolicData` (e.g. a simple group of Lie type of Lie rank `≥ 2`, by
`lieRankTwoDataExt`) has a fixed point on every 2-dimensional acyclic complex. (Proof:
Lemma D.3 and the four-subgroup criterion E.1 applied to `H₁⁺, H₁⁻, H₂⁺, H₂⁻`.)

**[OS02, Prop. E.4]** for complexes of any cardinality: `osPropE4Fin` and the family transfer
(`hasFixedPoints2_of_fin`). -/
theorem osPropE4 :
    ∀ (G : Type) [Group G] [Finite G], Nonempty (RankTwoParabolicData G) → HasFixedPoints2 G :=
  fun G _ _ hD => hasFixedPoints2_of_fin (osPropE4Fin G hD)

end CDCompact
