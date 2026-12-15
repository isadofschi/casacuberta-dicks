/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Model.SubModel
import CDCompact.Shared.AlgebraicTopology.CombComplex.Model.ModelH2
import CDCompact.OS.S4.ThmB
import CDCompact.Shared.AlgebraicTopology.GCW.Equivariant.Extension

/-!
# CW Cor. 4.2 of Oliver–Segev, from the combinatorial `Comb.cor42`

`osCor42`, for complexes of any cardinality. Let `X` be a `2`-dimensional acyclic
admissible `G`-complex and `A`, `B` invariant acyclic subcomplexes with `X^G ⊆ A ∪ B`. Then
`A ∩ B ≠ ∅`. The finite form `osCor42Fin` is its special case.

Proof: pass to the reoriented CW structure (same cells, equivariant characteristic maps) and its
combinatorial model `M Q`, acyclic by `acyclic_M_inf` (any cardinality: perfect `π₁` and `H₂ = 0`
through finite subcomplexes, `Model/ModelH2.lean`). The cells of `A`, `B` form sub-models
(`Model.subModel`), acyclic by `Model.subModel_acyclic` (via the models of `A`, `B` themselves,
again acyclic by `acyclic_M_inf`, and the naturality of the graph functor). A `G`-fixed edge of
`M Q` has pointwise fixed interior, so it lies in `A` or `B`. `Comb.cor42` gives a common vertex.
-/

open Set Metric Topology Topology.RelCWComplex CategoryTheory

noncomputable section

namespace CDCompact.Bridge

variable {X : Type} [TopologicalSpace X] [T2Space X]

open Model in
/-- **Cor. 4.2 for an equivariant CW structure, any cardinality.** -/
theorem cor42_eqCW_gen {G : Type} [Group G] [Finite G] {C : Set X} [CWComplex C]
    [MulAction G C] (Q : EqCW G C) (hdim : DimLE C 2) (hac : IsAcyclic C)
    (A B : CWComplex.Subcomplex C) (hA : IsInvariantSet G C (A : Set X))
    (hB : IsInvariantSet G C (B : Set X)) (hAac : IsAcyclic (A : Set X))
    (hBac : IsAcyclic (B : Set X)) (hfix : fixedSet (⊤ : Subgroup G) C ⊆ (A : Set X) ∪ B) :
    ((A : Set X) ∩ B).Nonempty := by
  have hK := acyclic_M_inf Q hdim hac
  have dimSub : ∀ E : CWComplex.Subcomplex C, DimLE (E : Set X) 2 :=
    fun E n hn => ⟨fun x => (hdim n hn).false x.1⟩
  have hMA : (ME Q A hA).Acyclic := by
    let _ := EqCW.subAct A hA
    exact acyclic_M_inf (Q.restrict A hA) (dimSub A) hAac
  have hMB : (ME Q B hB).Acyclic := by
    let _ := EqCW.subAct B hB
    exact acyclic_M_inf (Q.restrict B hB) (dimSub B) hBac
  obtain ⟨v, hvA, hvB⟩ := Comb.cor42 hK (subModel Q A hA) (subModel Q B hB)
    (subModel_acyclic Q A hA hMA) (subModel_acyclic Q B hB hMB) (fun e he => by
      have h0 : (0 : Fin 1 → ℝ) ∈ closedBall 0 1 := by simp
      have hb : (0 : Fin 1 → ℝ) ∈ ball 0 1 := by simp
      have hx : map 1 e 0 ∈ fixedSet (⊤ : Subgroup G) C :=
        ⟨⟨map 1 e 0, Smith.map_mem_complex e h0⟩, fun g _ => Subtype.ext
          ((Q.smul_map g 1 e 0 h0).trans (congrArg (fun c => map 1 c 0) (he g))), rfl⟩
      rcases hfix hx with h | h
      · left
        by_contra hn
        exact (CWComplex.Subcomplex.disjoint_openCell_subcomplex_of_notMem A hn).notMem_of_mem_left
          ⟨0, hb, rfl⟩ h
      · right
        by_contra hn
        exact (CWComplex.Subcomplex.disjoint_openCell_subcomplex_of_notMem B hn).notMem_of_mem_left
          ⟨0, hb, rfl⟩ h)
  have hb : (![] : Fin 0 → ℝ) ∈ ball 0 1 := by simp
  exact ⟨map 0 v ![], CWComplex.Subcomplex.openCell_subset_of_mem A hvA ⟨_, hb, rfl⟩,
    CWComplex.Subcomplex.openCell_subset_of_mem B hvB ⟨_, hb, rfl⟩⟩

/-- **Cor. 4.2 for an equivariant CW structure**, finite complexes (`cor42_eqCW_gen`). -/
theorem cor42_eqCW {G : Type} [Group G] [Finite G] {C : Set X} [CWComplex C]
    [RelCWComplex.Finite C] [MulAction G C] (Q : EqCW G C) (hdim : DimLE C 2) (hac : IsAcyclic C)
    (A B : CWComplex.Subcomplex C) (hA : IsInvariantSet G C (A : Set X))
    (hB : IsInvariantSet G C (B : Set X)) (hAac : IsAcyclic (A : Set X))
    (hBac : IsAcyclic (B : Set X)) (hfix : fixedSet (⊤ : Subgroup G) C ⊆ (A : Set X) ∪ B) :
    ((A : Set X) ∩ B).Nonempty :=
  cor42_eqCW_gen Q hdim hac A B hA hB hAac hBac hfix

end CDCompact.Bridge

namespace CDCompact

open Bridge

/-- **[OS02, Cor. 4.2]**. Let `X` be a 2-dimensional acyclic `G`-complex
and `A, B ⊆ X` `G`-invariant acyclic subcomplexes with `X^G ⊆ A ∪ B`. Then `A ∩ B ≠ ∅`.

**[OS02, Cor. 4.2]**, proved for complexes of any cardinality: reorient the characteristic maps
equivariantly and apply `Bridge.cor42_eqCW_gen` (the combinatorial model `M Q` and the sub-models
of `A`, `B` are acyclic by `Bridge.acyclic_M_inf`). -/
theorem osCor42 :
    ∀ (G : Type) [Group G] [Finite G] (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X)
      [CWComplex C] [MulAction G C],
      IsAdmissibleAction G C → DimLE C 2 → IsAcyclic C →
      ∀ A B : CWComplex.Subcomplex C,
        IsInvariantSet G C (A : Set X) → IsInvariantSet G C (B : Set X) →
        IsAcyclic (A : Set X) → IsAcyclic (B : Set X) →
        fixedSet (⊤ : Subgroup G) C ⊆ (A : Set X) ∪ (B : Set X) →
        ((A : Set X) ∩ (B : Set X)).Nonempty := by
  intro G _ _ X _ _ C _ _ hadm hdim hac A B hA hB hAac hBac hfix
  let R := Smith.reorientData hadm
  have hdim' : @DimLE X _ C (Smith.CWComplex.reparam R) 2 := hdim
  exact @cor42_eqCW_gen X _ _ G _ _ C (Smith.CWComplex.reparam R) _ (eqCWOfAdmissible hadm)
    hdim' hac (Equivariant.subcomplexReparam R A) (Equivariant.subcomplexReparam R B) hA hB
    hAac hBac hfix

end CDCompact

namespace CDCompact.Bridge

/-- **[OS02, Cor. 4.2] for finite complexes**: the finite case of
`osCor42`, the form used on the main route. -/
theorem osCor42Fin :
    ∀ (G : Type) [Group G] [Finite G] (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X)
      [CWComplex C] [RelCWComplex.Finite C] [MulAction G C],
      IsAdmissibleAction G C → DimLE C 2 → IsAcyclic C →
      ∀ A B : CWComplex.Subcomplex C,
        IsInvariantSet G C (A : Set X) → IsInvariantSet G C (B : Set X) →
        IsAcyclic (A : Set X) → IsAcyclic (B : Set X) →
        fixedSet (⊤ : Subgroup G) C ⊆ (A : Set X) ∪ (B : Set X) →
        ((A : Set X) ∩ (B : Set X)).Nonempty := by
  intro G _ _ X _ _ C _ _ _ hadm hdim hac A B hA hB hAac hBac hfix
  exact osCor42 G X C hadm hdim hac A B hA hB hAac hBac hfix

/-- **Oliver–Segev, Theorem B, for finite complexes**: the bootstrap step of the proof of
Theorem B, used by the finite Theorem A induction. Proved from Cor. 4.2 (above), Lemma 4.3 for
`C` (`lemma43_at`) and Segev's theorem; Cor. 4.2 is only applied to `C` itself (with the
restricted actions of subgroups), so finiteness is inherited. -/
theorem oliverSegevBFin :
    ∀ (G : Type) [Group G] [Finite G] (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X)
      [CWComplex C] [RelCWComplex.Finite C] [MulAction G C],
      IsAdmissibleAction G C → DimLE C 2 → IsAcyclic C →
      IsAcyclic (fixedSet (normalFixingSubgroup G C) C) ∧
      (IsEssential G C ↔ normalFixingSubgroup G C = ⊥) ∧
      (∀ M : Subgroup G, M.Normal → normalFixingSubgroup G C < M → fixedSet M C = ∅)  := by
  intro G _ _ X _ _ C _ _ _ hadm hdim hacyc
  refine thmB_at hadm hdim hacyc
    (lemma43_at hadm hdim hacyc fun L A B hA hB hAa hBa hcov =>
      osCor42Fin L X C (hadm.restrict L) hdim hacyc A B hA hB hAa hBa ?_).1
  rw [fixedSet_top_subgroup]
  exact hcov

end CDCompact.Bridge
