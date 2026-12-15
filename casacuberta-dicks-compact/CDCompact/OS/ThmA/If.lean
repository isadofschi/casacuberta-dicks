/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.ThmA.Infinite
import CDCompact.OS.S6.Prop64Perm
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Perfect
import TauCeti.LinearAlgebra.Projectivization.PSL.Simple
import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Simple

/-!
# Oliver–Segev Theorem A, "if" half (finite complexes)

* `exists_complex_of_simple`: for `G` simple nonsolvable with `(G, SLV) ∈ 𝒰` (chain level), the
  finite complex of `exists_finite_of_inUPerm` (`OS/ThmA/Infinite.lean`) is acyclic, fixed point
  free and essential.
* `thmAIf`: every group on the list has such a complex ([OS02, Examples 3.4, 3.5, 3.7]).
-/

open Set Topology Topology.RelCWComplex MulAction TauCeti
open scoped MatrixGroups

namespace CDCompact.ThmA

/-- A simple nonsolvable `G` with `(G, SLV) ∈ 𝒰` (chain level) has an essential fixed point free
finite 2-dimensional acyclic complex. -/
theorem exists_complex_of_simple {G : Type} [Group G] [Finite G] [IsSimpleGroup G]
    (hns : ¬ Group.IsSolvable G) (hU : OSChain.InUPerm G (SLV G)) :
    ∃ (X : Type) (_ : TopologicalSpace X) (_ : T2Space X) (C : Set X) (_ : CWComplex C)
      (_ : RelCWComplex.Finite C) (_ : MulAction G C),
      IsAdmissibleAction G C ∧ DimLE C 2 ∧ IsAcyclic C ∧ FixedPointFree G C ∧
        IsEssential G C := by
  obtain ⟨X, _, _, C, _, hfin, _, hadm, hdim, hHU⟩ :=
    exists_finite_of_inUPerm (isSeparatingFamily_SLV hns) hU
  have hacyc : IsAcyclic C := by
    have := hHU.2 ⊥ (show Group.IsSolvable (⊥ : Subgroup G) by infer_instance)
    rwa [fixedSet_bot_eq] at this
  have hfree : FixedPointFree G C := by
    intro x
    by_contra h
    push Not at h
    have htop : MulAction.stabilizer G x = ⊤ := eq_top_iff.mpr fun g _ => h g
    have hs : Group.IsSolvable (MulAction.stabilizer G x) := hHU.1 x
    rw [htop] at hs
    exact hns (Group.isSolvable_of_mulEquiv Subgroup.topEquiv.symm hs)
  refine ⟨X, inferInstance, inferInstance, C, inferInstance, hfin, inferInstance, hadm, hdim,
    hacyc, hfree, ?_⟩
  rintro ⟨N, hNn, hNb, heq⟩
  have hNt : N = ⊤ := (IsSimpleGroup.eq_bot_or_eq_top_of_normal N).resolve_left hNb
  refine not_isHomologyEquivInclusion_of_empty _ ?_ ?_ (heq ⊥)
  · rw [hNt, bot_sup_eq, Set.eq_empty_iff_forall_notMem]
    rintro _ ⟨y, hy, rfl⟩
    obtain ⟨g, hg⟩ := hfree y
    exact hg (hy g trivial)
  · rw [fixedSet_bot_eq]
    exact hacyc.1

/-- **Theorem A, "if" half**: every group on the [OS02] list has an essential fixed point free
finite 2-dimensional acyclic complex. -/
theorem thmAIf {G : Type} [Group G] [Finite G] (hG : IsOSGroup G) :
    ∃ (X : Type) (_ : TopologicalSpace X) (_ : T2Space X) (C : Set X) (_ : CWComplex C)
      (_ : RelCWComplex.Finite C) (_ : MulAction G C),
      IsAdmissibleAction G C ∧ DimLE C 2 ∧ IsAcyclic C ∧ FixedPointFree G C ∧
        IsEssential G C := by
  -- the `L₂(q)` cases
  have psl : ∀ (p k : ℕ) (hp : p.Prime), 4 ≤ p ^ k → (p = 2 ∨ p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) →
      (haveI := Fact.mk hp; Nonempty (G ≃* PSL(2, GaloisField p k))) →
      ∃ (X : Type) (_ : TopologicalSpace X) (_ : T2Space X) (C : Set X) (_ : CWComplex C)
        (_ : RelCWComplex.Finite C) (_ : MulAction G C),
        IsAdmissibleAction G C ∧ DimLE C 2 ∧ IsAcyclic C ∧ FixedPointFree G C ∧
          IsEssential G C := by
    intro p k hp h4 hq he
    haveI := Fact.mk hp
    obtain ⟨e⟩ := he
    have hk0 : k ≠ 0 := by rintro rfl; simp at h4
    haveI : IsSimpleGroup (PSL(2, GaloisField p k)) :=
      Matrix.ProjectiveSpecialLinearGroup.isSimpleGroup_of_commutator_eq_top
        (Matrix.SpecialLinearGroup.commutator_eq_top_of_four_le_natCard
          (by rw [GaloisField.card p k hk0]; exact h4))
    haveI : IsSimpleGroup G := e.isSimpleGroup
    have hns : ¬ Group.IsSolvable G := by
      intro hs
      obtain ⟨D⟩ := l2DataPSLExt p k h4
      apply D.G0_nonsolvable k (Nat.one_le_iff_ne_zero.mpr hk0) dvd_rfl h4
      have : Group.IsSolvable (PSL(2, GaloisField p k)) := Group.isSolvable_of_mulEquiv e.symm hs
      exact Group.isSolvable_of_isSolvable_injective (Subgroup.subtype_injective (D.G0 k))
    exact exists_complex_of_simple hns
      (RankOne.inUPerm_SLV_iso e.symm
        (RankOne.inUPerm_PSL2 p k h4 hq))
  rcases hG with ⟨k, hk, hp, he⟩ | ⟨p, k, h5, hq, hp, he⟩ | ⟨n, hn, ⟨e⟩⟩
  · refine psl 2 k hp ?_ (Or.inl rfl) he
    calc 4 = 2 ^ 2 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk
  · exact psl p k hp (le_trans (by norm_num) h5) (Or.inr hq) he
  · haveI : IsSimpleGroup (TauCeti.suzukiGroup n) :=
      TauCeti.Suzuki.isSimpleGroup_suzukiGroup n (by omega)
    haveI : IsSimpleGroup G := e.isSimpleGroup
    have hns : ¬ Group.IsSolvable G := by
      intro hs
      obtain ⟨D⟩ := szSubgroupDataExt n hn
      apply D.G0_nonsolvable n hn dvd_rfl
      have : Group.IsSolvable (TauCeti.suzukiGroup n) := Group.isSolvable_of_mulEquiv e.symm hs
      exact Group.isSolvable_of_isSolvable_injective (Subgroup.subtype_injective (D.G0 n))
    exact exists_complex_of_simple hns
      (RankOne.inUPerm_SLV_iso e.symm (RankOne.inUPerm_Sz n hn))

end CDCompact.ThmA
