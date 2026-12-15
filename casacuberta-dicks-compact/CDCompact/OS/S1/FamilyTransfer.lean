/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Defs
import CDCompact.OS.S1.Lemma12
import CDCompact.OS.S1.Cor110
import CDCompact.OS.S1.Prop19
import CDCompact.OS.Chain.InUBridge
import CDCompact.OS.Chain.M5b
import CDCompact.OS.Chain.CombRealization

/-!
# The family transfer: from finite to arbitrary 2-dimensional acyclic complexes

[OS02, p. 1]: Theorem A "holds whether or not finiteness is included". The fixed-point statements of
[OS02] transfer from finite complexes to complexes of any cardinality through the family of fixed
subgroups (no infinite Cor. 4.2 is needed). Only [OS02, §1] material is used (Lemma 1.2, Cor. 1.10,
Prop. 1.8 and the realization of combinatorial complexes), so §4–§7 and App. D–E can use this file.

* `ThmA.exists_finite_of_inUPerm`, `ThmA.exists_finite_model`: a separating family `F` with
  `(G, F) ∈ 𝒰` (chain level, `InUPerm`) is the family `{H | X'^H ≠ ∅}` of a **finite**
  2-dimensional acyclic `G`-complex `X'`.
* `ThmA.inUPerm_fixFamily`: for a fixed point free 2-dimensional acyclic `G`-complex `X` of any
  cardinality, `F = {H | X^H ≠ ∅}` is separating and in `𝒰` (Lemma 1.2, `InU ⇒ InUPerm`).
* `fixedSet_nonempty_of_fin`: if `X'^P ≠ ∅` for every finite `X'`, then `X^P ≠ ∅` for every `X`.
* `hasFixedPoints2_of_fin`: `HasFixedPoints2Fin G → HasFixedPoints2 G`.
* `notInUPerm_of_hasFixedPoints2Fin`, `hasFixedPoints2_of_notInUPerm`: `HasFixedPoints2Fin G`
  ⇒ no separating family of `G` is in `𝒰` (chain level) ⇒ `HasFixedPoints2 G`.

-/

open Set Topology Topology.RelCWComplex MulAction

namespace CDCompact.ThmA

/-- A chain-level H-universal complex gives a finite H-universal CW complex: [OS02, Cor. 1.10]
(chain level, both directions, `OSChain.osCor110Perm_forward`, `OSChain.osCor110Comb_backward`)
gives a finite combinatorial complex, realized by `OSChain.combRealization`; finiteness of the CW
complex comes from the cellwise bijection with the combinatorial complex. -/
theorem exists_finite_of_inUPerm {G : Type} [Group G] [Finite G]
    {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) (hU : OSChain.InUPerm G F) :
    ∃ (X : Type) (_ : TopologicalSpace X) (_ : T2Space X) (C : Set X) (_ : CWComplex C)
      (_ : RelCWComplex.Finite C) (_ : MulAction G C),
      IsAdmissibleAction G C ∧ DimLE C 2 ∧ IsHUniversal G C F := by
  obtain ⟨H, hH⟩ := hF.nonempty
  have hbot : (⊥ : Subgroup G) ∈ F := hF.le_mem H hH ⊥ bot_le
  have hN := (OSChain.osCor110Perm_forward hbot hU).1
  obtain ⟨K, hV, hE, hFc, hUK⟩ :=
    OSChain.osCor110Comb_backward hF fun H hH _ => hN H hH
  obtain ⟨X, _, _, C, _, _, hadm, hc, hdim, hfin, hH⟩ := OSChain.combRealization G K hV hE hFc
  have : RelCWComplex.FiniteDimensional C :=
    ⟨by filter_upwards [Filter.eventually_gt_atTop 2] with n hn using hdim n hn⟩
  have : RelCWComplex.FiniteType C := ⟨hfin⟩
  exact ⟨X, inferInstance, inferInstance, C, inferInstance,
    RelCWComplex.finite_of_finiteDimensional_finiteType C, inferInstance, hadm, hdim,
    OSChain.isHUniversal_of_cellPerm hc (hH F hUK)⟩


section Family

variable {G : Type} [Group G] [Finite G]

/-- **A finite model of a family in `𝒰`.** -/
theorem exists_finite_model {F : Set (Subgroup G)}
    (hF : IsSeparatingFamily F) (hU : OSChain.InUPerm G F) :
    ∃ (X : Type) (_ : TopologicalSpace X) (_ : T2Space X) (C : Set X) (_ : CWComplex C)
      (_ : RelCWComplex.Finite C) (_ : MulAction G C),
      IsAdmissibleAction G C ∧ DimLE C 2 ∧ IsAcyclic C ∧
        ∀ H : Subgroup G, (fixedSet H C).Nonempty ↔ H ∈ F := by
  obtain ⟨X, _, _, C, _, hfin, _, hadm, hdim, hHU⟩ :=
    exists_finite_of_inUPerm hF hU
  obtain ⟨H₀, hH₀⟩ := hF.nonempty
  have hbot : (⊥ : Subgroup G) ∈ F := hF.le_mem H₀ hH₀ ⊥ bot_le
  have hacyc : IsAcyclic C := by
    have := hHU.2 ⊥ hbot
    rwa [fixedSet_bot_eq] at this
  refine ⟨X, inferInstance, inferInstance, C, inferInstance, hfin, inferInstance, hadm, hdim,
    hacyc, fun H => ⟨?_, fun hH => (hHU.2 H hH).1⟩⟩
  rintro ⟨_, y, hy, rfl⟩
  exact hF.le_mem _ (hHU.1 y) H fun h hh => mem_stabilizer_iff.mpr (hy h hh)


end Family

section Topological

variable {G : Type} [Group G] [Finite G] {X : Type} [TopologicalSpace X] [T2Space X]
  {C : Set X} [CWComplex C] [MulAction G C]

/-- **The fixed family of a complex of any cardinality is in `𝒰`** (chain level). -/
theorem inUPerm_fixFamily (hadm : IsAdmissibleAction G C)
    (hdim : DimLE C 2) (hacyc : IsAcyclic C) (hfree : FixedPointFree G C) :
    IsSeparatingFamily {H : Subgroup G | (fixedSet H C).Nonempty} ∧
      OSChain.InUPerm G {H : Subgroup G | (fixedSet H C).Nonempty} := by
  obtain ⟨hsep, hac⟩ := osLemma12 G X C hadm hdim hacyc hfree
  exact ⟨hsep, OSChain.inUPerm_of_inU hsep ⟨X, inferInstance, inferInstance, C,
    inferInstance, inferInstance, hadm, hdim,
    fun x => ⟨x, x, fun h hh => mem_stabilizer_iff.mp hh, rfl⟩, fun H hH => hac H hH⟩⟩

end Topological

end CDCompact.ThmA

namespace CDCompact

open ThmA

variable {G : Type} [Group G] [Finite G]

/-- **The family transfer for one subgroup.** If `P` has a fixed point on every *finite*
2-dimensional acyclic `G`-complex, then it has one on every 2-dimensional acyclic `G`-complex. -/
theorem fixedSet_nonempty_of_fin (P : Subgroup G)
    (hP : ∀ (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C]
      [RelCWComplex.Finite C] [MulAction G C],
      IsAdmissibleAction G C → DimLE C 2 → IsAcyclic C → (fixedSet P C).Nonempty)
    {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C] [MulAction G C]
    (hadm : IsAdmissibleAction G C) (hdim : DimLE C 2) (hacyc : IsAcyclic C) :
    (fixedSet P C).Nonempty := by
  by_cases htop : (fixedSet (⊤ : Subgroup G) C).Nonempty
  · exact htop.mono (fixedSet_anti le_top C)
  obtain ⟨hsep, hU⟩ := inUPerm_fixFamily hadm hdim hacyc (fixedPointFree_of_not_nonempty htop)
  obtain ⟨X', _, _, C', _, _, _, hadm', hdim', hacyc', hfam⟩ := exists_finite_model hsep hU
  exact (hfam P).mp (hP X' C' hadm' hdim' hacyc')

/-- **`HasFixedPoints2Fin G → HasFixedPoints2 G`** (the family transfer, [OS02, p. 1]). -/
theorem hasFixedPoints2_of_fin (h : HasFixedPoints2Fin G) : HasFixedPoints2 G :=
  fun _ _ _ _ _ _ hadm hdim hacyc => fixedSet_nonempty_of_fin ⊤ h hadm hdim hacyc

/-- `HasFixedPoints2Fin G` ⇒ no separating family of `G` is in `𝒰` (chain level): the finite
model of such a family would be fixed point free. -/
theorem notInUPerm_of_hasFixedPoints2Fin (h : HasFixedPoints2Fin G) (F : Set (Subgroup G))
    (hF : IsSeparatingFamily F) : ¬ OSChain.InUPerm G F := by
  intro hU
  obtain ⟨X, _, _, C, _, _, _, hadm, hdim, hacyc, hfam⟩ := exists_finite_model hF hU
  exact hF.top_notMem ((hfam ⊤).mp (h X C hadm hdim hacyc))

/-- If no separating family of `G` is in `𝒰` (chain level), then `G` has a fixed point on every
2-dimensional acyclic complex (Lemma 1.2, `InU ⇒ InUPerm`). -/
theorem hasFixedPoints2_of_notInUPerm
    (hU : ∀ F : Set (Subgroup G), IsSeparatingFamily F → ¬ OSChain.InUPerm G F) :
    HasFixedPoints2 G := by
  intro X _ _ C _ _ hadm hdim hacyc
  by_contra hne
  obtain ⟨hsep, hU'⟩ := inUPerm_fixFamily hadm hdim hacyc (fixedPointFree_of_not_nonempty hne)
  exact hU _ hsep hU'

end CDCompact
