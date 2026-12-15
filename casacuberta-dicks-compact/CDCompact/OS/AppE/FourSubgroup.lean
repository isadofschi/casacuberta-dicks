/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.AppE.FourSubgroupCore
import CDCompact.OS.Defs
import CDCompact.OS.S5.OrbitCW
import Mathlib.GroupTheory.Solvable
import CDCompact.Shared.AlgebraicTopology.GCW.QuotientAction
import CDCompact.OS.S4.Thm41.Core

/-!
# The four-subgroup criterion ([OS02, Prop. E.1], [S1, Thm. 3.2]), CW form

`fourSubgroupCriterion` (no finiteness of the complex).

Route: pass to the cellular `G`-chain complex with equivariant characteristic maps
(`Smith.orbitPerm`, the reoriented CW structure). By Segev's theorem
(`Segev.segevAcyclicFixedSet`, through `isAcyclic_fixedSet`) every nonempty fixed set is
acyclic, hence its cellular chains are exact (`Smith.fixExact_of_isAcyclic`). The fixed sets
`X^{H_i}` and `X^{H_i ⊔ H_j}` contain some triple fixed set, so they are nonempty. The
chain-level core `PermComplex.FourSubgroup.core` (the nerve / Mayer–Vietoris argument for the
cover `{X^{H_i}}` of `X^𝓗`, with [OS02, Lemma 1.6] as injectivity of `d` on `2`-chains) then gives
a vertex fixed by every `H_i`, whose closed cell lies in `X^{⟨H₁,…,H₄⟩}`.
-/

open Set Finsupp MulAction Topology Topology.RelCWComplex

namespace CDCompact

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X}
  {G : Type} [Group G] [MulAction G C]

private lemma exists_third (i j : Fin 4) : ∃ l : Fin 4, i ≠ l ∧ j ≠ l := by
  revert i j; decide

namespace Smith

section Generic

variable [CWComplex C] (hadm : IsAdmissibleAction G C) (hc : CharEquivariant hadm)

lemma isAug_cellPermComplex : (cellPermComplex hadm ℤ hc).IsAug where
  empty0 := show IsEmpty PEmpty from inferInstance
  point := ⟨PUnit.unit, fun _ => rfl⟩
  aug v u := by
    change cd C ℤ 1 (single v 1) = single u 1
    rw [cd_one_single]

include hc in
/-- **[OS02, Prop. E.1]** for a CW structure with equivariant characteristic maps. -/
theorem fourSubgroup_of_charEquivariant [Finite G] (hdim : DimLE C 2) (hC : IsAcyclic C)
    (H : Fin 4 → Subgroup G)
    (hH : ∀ i : Fin 4, (CDCompact.fixedSet (⨆ (j : Fin 4) (_ : j ≠ i), H j) C).Nonempty) :
    (CDCompact.fixedSet (⨆ i, H i) C).Nonempty := by
  letI : ∀ n, MulAction G ((cellPermComplex hadm ℤ hc).S n) := (cellPermComplex hadm ℤ hc).mulAction
  have hA : (cellPermComplex hadm ℤ hc).IsAug := isAug_cellPermComplex hadm hc
  have hE : (cellPermComplex hadm ℤ hc).Exact := fun m => by
    have := (exact_cd_iff ℤ).mpr hC m
    simpa only [supported_univ] using this
  have hb : (cellPermComplex hadm ℤ hc).Bounded 5 := bounded_cellPermComplex hadm hc (N := 3) fun n hn => hdim n (by omega)
  have hfix : ∀ K : Subgroup G, (CDCompact.fixedSet K C).Nonempty → (cellPermComplex hadm ℤ hc).FixExact (K : Set G) := fun K hK =>
    fixExact_of_isAcyclic hadm hc K
      (isAcyclic_fixedSet hadm hdim hC K hK)
  have hle : ∀ i l : Fin 4, i ≠ l → H i ≤ ⨆ (j : Fin 4) (_ : j ≠ l), H j :=
    fun i l hil => le_iSup₂_of_le i hil le_rfl
  obtain ⟨v, hv⟩ := PermComplex.FourSubgroup.core hA (PermComplex.d_injective_of_isEmpty (t := 2) hE (hb 5 le_rfl)) H
    (fun i => by
      obtain ⟨l, hil, -⟩ := exists_third i i
      exact hfix _ ((hH l).mono (fixedSet_anti (hle i l hil) C)) 2)
    (fun i j => by
      obtain ⟨l, hil, hjl⟩ := exists_third i j
      exact hfix _ ((hH l).mono (fixedSet_anti (sup_le (hle i l hil) (hle j l hjl)) C)) 1)
    (fun l => by
      obtain ⟨v, hv⟩ := (cellPermComplex hadm ℤ hc).exists_fixed_of_fixExact hA.empty0 PUnit.unit
        (fun _ => rfl) (hfix _ (hH l))
      exact ⟨v, fun j hj g hg => mem_stabilizer_iff.mpr (hv g (hle j l hj hg))⟩)
  have hvc : v ∈ fixedCells (C := C) (⨆ i, H i) 0 :=
    (mem_fixedCells_iff' (hadm := hadm)).mpr fun g hg =>
      mem_stabilizer_iff.mp (iSup_le hv hg)
  obtain ⟨x, hx⟩ := openCell_nonempty (C := C) 0 v
  exact ⟨x, closedCell_subset_fixedSet hadm _ hvc (openCell_subset_closedCell 0 v hx)⟩

end Generic

end Smith

/-- **Four-subgroup criterion** ([OS02, Prop. E.1], [S1, Thm. 3.2]).
Let `X` be a 2-dimensional acyclic `G`-complex and `H₁, …, H₄ ≤ G` such that any three of them
generate a subgroup with fixed points. Then `X^{⟨H₁,…,H₄⟩} ≠ ∅`.

**Four-subgroup criterion** ([OS02, Prop. E.1], [S1, Thm. 3.2]). -/
theorem fourSubgroupCriterion :
    ∀ (G : Type) [Group G] [Finite G] (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X)
      [CWComplex C] [MulAction G C],
      IsAdmissibleAction G C → DimLE C 2 → IsAcyclic C →
      ∀ H : Fin 4 → Subgroup G,
        (∀ i : Fin 4, (fixedSet (⨆ (j : Fin 4) (_ : j ≠ i), H j) C).Nonempty) →
        (fixedSet (⨆ i, H i) C).Nonempty := by
  intro G _ _ X _ _ C _ _ hadm hdim hC H hH
  exact @Smith.fourSubgroup_of_charEquivariant X _ _ C G _ _ (Smith.reoriented hadm)
    (Smith.isAdmissible_reoriented hadm) (Smith.charEquivariant_reoriented hadm) _ hdim hC H hH

end CDCompact
