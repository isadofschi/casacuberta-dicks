/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.Equivariant.Cells
import CDCompact.CD.Reduction.SkeletonConnected
import CDCompact.Shared.AlgebraicTopology.GCW.Equivariant.Tree
import CDCompact.OS.S1.Lemma12
import CDCompact.CD.OSGraph.Defs

/-!
# The OS graph of an OS complex is an abstract OS graph

`IsOSComplex.osGraphLike`: for an OS complex `C`, the 1-skeleton
`osGraph C` with the restricted action satisfies `IsOSGraphLike`: it is a finite, path connected
graph, and a universal `(G, SLV ∖ {1})`-complex. The fixed sets `C^H`, `H ∈ SLV ∖ {1}`, lie in the
`1`-skeleton (points with nontrivial isotropy), are nonempty and acyclic by `osLemma12`, and are
finite acyclic graphs, hence contractible by `treeContractible`.

## Source

[SC25, Def. 3.1]: the 1-skeleton of an OS complex ([OS02, Ex. 3.4, 3.5, 3.7]) is the Oliver–Segev
graph.
-/

open Set Topology Topology.RelCWComplex

namespace CDCompact.Equivariant

variable {X : Type} [TopologicalSpace X] [T2Space X] {G : Type} [Group G] [Finite G]
  {C : Set X} [CWComplex C] [MulAction G C]

/-- An OS complex is a finite CW complex. -/
lemma IsOSComplex.finiteCW (h : IsOSComplex G C) : RelCWComplex.Finite C := by
  haveI : RelCWComplex.FiniteDimensional C :=
    ⟨by filter_upwards [Filter.eventually_gt_atTop 2] with n hn using h.dim n hn⟩
  haveI : RelCWComplex.FiniteType C := ⟨fun n => h.finite n⟩
  exact RelCWComplex.finite_of_finiteDimensional_finiteType C

/-- A point of an OS complex fixed by a nontrivial subgroup lies in the `1`-skeleton. -/
lemma IsOSComplex.mem_skeleton_of_fixed (h : IsOSComplex G C) {H : Subgroup G} (hH : H ≠ ⊥)
    {x : C} (hx : ∀ k ∈ H, k • x = x) : (x : X) ∈ (skeleton C 1 : Set X) := by
  by_contra hns
  apply hH
  rw [Subgroup.eq_bot_iff_forall]
  intro k hk
  have := h.free x hns
  have hk' : k ∈ MulAction.stabilizer G x := hx k hk
  rwa [this, Subgroup.mem_bot] at hk'

/-- The fixed subcomplex `C^H` of a nontrivial subgroup of an OS complex has dimension `≤ 1`. -/
lemma IsOSComplex.dimLE_fixedSubcomplex (h : IsOSComplex G C) {H : Subgroup G} (hH : H ≠ ⊥) :
    letI := (fixedSubcomplex h.adm H : CWComplex.Subcomplex C)
    DimLE (fixedSubcomplex h.adm H : Set X) 1 := by
  intro n hn
  refine ⟨fun ⟨i, hi⟩ => ?_⟩
  obtain ⟨x, hx⟩ : (openCell n i).Nonempty := ⟨_, map_zero_mem_openCell n i⟩
  have hxC : x ∈ C := openCell_subset_complex n i hx
  have hfix : ∀ k ∈ H, k • (⟨x, hxC⟩ : C) = ⟨x, hxC⟩ := fun k hk => hi k hk ⟨x, hxC⟩ hx
  exact CWComplex.notMem_skeleton_one_of_mem_openCell hn hx (h.mem_skeleton_of_fixed hH hfix)

/-- The fixed set of a nontrivial subgroup in the restricted action on the OS graph is `C^H`. -/
lemma IsOSComplex.fixedSet_osGraph (h : IsOSComplex G C) {H : Subgroup G} (hH : H ≠ ⊥) :
    @fixedSet X G _ H (osGraph C : Set X) (osGraphAction h) = fixedSet H C := by
  rw [fixedSet_sub]
  apply Set.inter_eq_left.mpr
  rintro _ ⟨y, hy, rfl⟩
  exact h.mem_skeleton_of_fixed hH hy

/-- If `H` is solvable, `C^H` is nonempty. -/
lemma IsOSComplex.fixedSet_nonempty (h : IsOSComplex G C) {H : Subgroup G}
    (hS : Group.IsSolvable H) : (fixedSet H C).Nonempty := by
  obtain ⟨hF, -⟩ := osLemma12 G X C h.adm h.dim h.acyclic h.fpf
  have hbot : (⊥ : Subgroup G) ∈ {H : Subgroup G | (fixedSet H C).Nonempty} := by
    obtain ⟨x, hx⟩ := h.acyclic.1
    refine ⟨x, ⟨⟨x, hx⟩, fun k hk => ?_, rfl⟩⟩
    rw [(Subgroup.mem_bot).mp hk, one_smul]
  have hsolv : Group.IsSolvable (H ⧸ (⊥ : Subgroup G).subgroupOf H) :=
    Group.isSolvable_of_surjective (QuotientGroup.mk'_surjective _)
  exact hF.ext_mem ⊥ hbot H bot_le inferInstance hsolv

/-- **Universality of the OS graph**: `A^H` is contractible for `H ∈ SLV ∖ {1}`. -/
theorem IsOSComplex.osGraph_universal_fixed (h : IsOSComplex G C) {H : Subgroup G}
    (hS : Group.IsSolvable H) (hH : H ≠ ⊥) :
    ContractibleSpace
      (@fixedSet X G _ H (osGraph C : Set X) (osGraphAction h)) := by
  rw [h.fixedSet_osGraph hH]
  have hne := h.fixedSet_nonempty hS
  obtain ⟨-, hacyc⟩ := osLemma12 G X C h.adm h.dim h.acyclic h.fpf
  have hA := hacyc H hne
  have key : ContractibleSpace (fixedSubcomplex h.adm H : Set X) := by
    refine treeContractible X (fixedSubcomplex h.adm H : Set X) (fun n => ?_)
      (h.dimLE_fixedSubcomplex hH) hA
    haveI := h.finite n
    exact (Subtype.finite : Finite ((fixedSubcomplex h.adm H).I n))
  exact key

lemma stabilizer_sub_eq (h : IsOSComplex G C) (z : (osGraph C : Set X)) :
    @MulAction.stabilizer G (osGraph C : Set X) _ (osGraphAction h) z =
      MulAction.stabilizer G (subToC (osGraph C) z) := by
  letI := osGraphAction h
  ext g
  simp only [MulAction.mem_stabilizer_iff]
  constructor
  · intro hg
    exact congrArg (subToC (osGraph C)) hg
  · intro hg
    exact Subtype.ext (show ((g • subToC (osGraph C) z : C) : X) = z from congrArg Subtype.val hg)

/-- **The universal clause**: the OS graph is a universal `(G, SLV ∖ {1})`-complex. -/
theorem IsOSComplex.universal (h : IsOSComplex G C) :
    @IsUniversal X _ G _ (osGraph C : Set X) (osGraphAction h) (SLV G \ {⊥}) := by
  letI := osGraphAction h
  refine ⟨fun z => ⟨?_, ?_⟩, fun H hH => ?_⟩
  · rw [stabilizer_sub_eq h z]
    exact h.solvable _
  · intro hbot
    rw [Set.mem_singleton_iff, stabilizer_sub_eq h z] at hbot
    exact h.singular (subToC (osGraph C) z) z.2 hbot
  · exact h.osGraph_universal_fixed hH.1 hH.2

/-- **The OS graph of an OS complex is an abstract OS graph.** -/
theorem IsOSComplex.osGraphLike (h : IsOSComplex G C) :
    IsOSGraphLikeSub G (osGraph C) h.invariant := by
  letI := h.finiteCW
  letI := osGraphAction h
  refine ⟨isAdmissible_sub _ h.invariant h.adm, fun n => ?_, ?_, ?_, h.universal⟩
  · haveI := h.finite n
    exact (Subtype.finite : Finite ((osGraph C).I n))
  · intro n hn
    refine ⟨fun ⟨i, hi⟩ => ?_⟩
    obtain ⟨x, hx⟩ : (openCell n i).Nonempty := ⟨_, map_zero_mem_openCell n i⟩
    exact CWComplex.notMem_skeleton_one_of_mem_openCell hn hx
      (CWComplex.Subcomplex.openCell_subset_of_mem (osGraph C) hi hx)
  · exact pathConnectedSpace_skeleton_one h.acyclic

end CDCompact.Equivariant
