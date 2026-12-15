/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.OSGraph.EquivariantOSGraph
import CDCompact.CD.OSGraph.EquivariantFreeOneCells

/-!
# Uniqueness of the OS graph: lemmas

The uniqueness of the Oliver–Segev graph, [SC25, Prop. 3.4]. The uniqueness statements themselves
are in `CD/OSGraph/EquivariantMain.lean`.

* `isUniversal_of_gHomeo`: universality is invariant under equivariant homeomorphism.
* `isOSGraphPlus_of_homeo`: a graph equivariantly homeomorphic to an OS graph is OS-like.

## Source

Lemmas for [SC25, Prop. 3.4].
-/

open Set Topology Topology.RelCWComplex

namespace CDCompact.Equivariant

/-- Universality transports along an equivariant homeomorphism. -/
lemma isUniversal_of_gHomeo {G : Type} [Group G] {F : Set (Subgroup G)}
    {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {S : Set X} {T : Set Y}
    [MulAction G S] [MulAction G T] (e : S ≃ₜ T) (he : ∀ (g : G) (x : S), e (g • x) = g • e x)
    (hU : IsUniversal G S F) : IsUniversal G T F := by
  have hstab : ∀ x : S, MulAction.stabilizer G (e x) = MulAction.stabilizer G x := by
    intro x; ext g
    simp only [MulAction.mem_stabilizer_iff]
    rw [← he]; exact e.injective.eq_iff
  refine ⟨fun y => ?_, fun H hH => ?_⟩
  · have := hU.1 (e.symm y)
    rwa [← hstab, e.apply_symm_apply] at this
  · have hc := hU.2 H hH
    let P : Set S := {y : S | ∀ h ∈ H, h • y = y}
    let Q : Set T := {y : T | ∀ h ∈ H, h • y = y}
    let eP : P ≃ₜ Q := e.subtype (fun x => by
      refine ⟨fun hx h hh => ?_, fun hx h hh => ?_⟩
      · rw [← he, hx h hh]
      · apply e.injective
        rw [he, hx h hh])
    have h1 : ↥(fixedSet H S) ≃ₜ P :=
      (Topology.IsEmbedding.subtypeVal.homeomorphImage P).symm
    have h2 : ↥(fixedSet H T) ≃ₜ Q :=
      (Topology.IsEmbedding.subtypeVal.homeomorphImage Q).symm
    exact (Homeomorph.contractibleSpace_iff (h1.trans (eP.trans h2.symm))).mp hc

/-- The graph `A ⊆ C` equivariantly homeomorphic to `osGraph Z` is OS-like. -/
lemma isOSGraphPlus_of_homeo {G : Type} [Group G] [Finite G] {J : Type}
    {Y : Type} [TopologicalSpace Y] [T2Space Y] {Z : Set Y} [CWComplex Z] [MulAction G Z]
    (hZ : IsOSComplex G Z)
    {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C] [MulAction G C]
    {A : CWComplex.Subcomplex C} (hadm : IsAdmissibleAction G C)
    (hA : IsInvariantSubcomplex G A) (hdim : DimLE C 1)
    (hfin : ∀ n, Finite (cell (A : Set X) n))
    (hhom : @GHomeomorphic G _ (A : Set X) (osGraph Z : Set Y) _ _ (subAction A hA)
      (osGraphAction hZ))
    (hv : ∀ i : cell C 0, openCell 0 i ⊆ (A : Set X))
    (hfree : ∀ x : C, (x : X) ∉ (A : Set X) → MulAction.stabilizer G x = ⊥)
    (horb : Nonempty (Quot (fun j j' : {j : cell C 1 // j ∉ A.I 1} =>
      ∃ g : G, Smith.cellSmul hadm g j.1 = j'.1) ≃ J)) :
    IsOSGraphPlus G C A J := by
  refine ⟨hadm, hdim, hA, ?_, hv, hfree, horb⟩
  letI := subAction A hA
  letI := osGraphAction hZ
  have hL := hZ.osGraphLike
  obtain ⟨e, he⟩ := hhom
  refine ⟨isAdmissible_sub _ hA hadm, hfin, ?_, ?_, ?_⟩
  · intro n hn
    haveI := hdim n hn
    exact ⟨fun ⟨i, _⟩ => isEmptyElim i⟩
  · haveI := hL.conn
    exact e.symm.pathConnectedSpace
  · exact isUniversal_of_gHomeo e.symm
      (fun g x => by
        apply e.injective
        rw [he, e.apply_symm_apply, e.apply_symm_apply]) hL.universal

end CDCompact.Equivariant
