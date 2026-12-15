/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection9/theorem_9_6.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection4.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection5.lemma_5_1_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection5.lemma_5_1_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection5.theorem_5_5_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection9.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection9.corollary_9_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection9.corollary_9_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection9.lemma_9_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GeneratorRank
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.MinCE
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.TypeStar
import Mathlib.GroupTheory.Schreier
import Mathlib.GroupTheory.Subgroup.Centralizer

namespace CFSG
end CFSG
open CFSG

open scoped Pointwise

/-!
# Theorem 9.6 from BG Section 9

This file contains the support package and proof of Theorem 9.6 from `docs/section9.tex`.
-/

section Section9

variable {G : Type*} [Group G] [Finite G] [IsMinCE G]

private theorem CFSG.section9_generatorRank_le_natCard
    (G : Type*) [Group G] [Finite G] :
    generatorRank G ≤ Nat.card G := by
  let : Fintype G := Fintype.ofFinite G
  obtain ⟨S, hS_card, _hS_top⟩ := Group.rank_spec G
  calc
    generatorRank G = Group.rank G := generatorRank_eq_group_rank G
    _ = S.card := by rw [← hS_card]
    _ ≤ Fintype.card G := by simpa using Finset.card_le_univ S
    _ = Nat.card G := by simp [Nat.card_eq_fintype_card]

private theorem CFSG.section9_primeRank_le_natCard
    {p : ℕ} (G : Type*) [Group G] [Finite G] :
    primeRank p G ≤ Nat.card G := by
  rw [primeRank]
  refine csSup_le ?_ ?_
  · exact ⟨0, ⊥, IsPGroup.of_bot (p := p) (G := G), inferInstance, Nat.zero_le _⟩
  · intro n hn
    rcases hn with ⟨A, _hApA, _hAcomm, hnA⟩
    exact hnA.trans <| (section9_generatorRank_le_natCard A).trans (Subgroup.card_le_card_group A)

omit [IsMinCE G] in
private theorem CFSG.section9_primeRank_at_least_three_of_generatorRank_subgroup
    {q : ℕ} [Fact q.Prime] {A K : Subgroup G}
    (hAK : A ≤ K) (hAp : IsPGroup q A) (hAcomm : IsMulCommutative A)
    (hAgen : 3 ≤ generatorRank A) :
    3 ≤ primeRank q K := by
  let A' : Subgroup K := A.subgroupOf K
  have hA'p : IsPGroup q A' := by
    exact hAp.of_equiv (Subgroup.subgroupOfEquivOfLe (H := A) (K := K) hAK).symm
  have hA'comm : IsMulCommutative A' := by
    let : IsMulCommutative A := hAcomm
    exact Subgroup.subgroupOf_isMulCommutative (H := A) (K := K)
  have hgen_eq : generatorRank A' = generatorRank A := by
    rw [generatorRank_eq_group_rank, generatorRank_eq_group_rank]
    exact Group.rank_congr (Subgroup.subgroupOfEquivOfLe (H := A) (K := K) hAK)
  rw [primeRank]
  refine le_csSup ?_ ?_
  · refine ⟨Nat.card K, ?_⟩
    intro n hn
    rcases hn with ⟨B, _hBp, _hBcomm, hnB⟩
    exact hnB.trans <| (section9_generatorRank_le_natCard B).trans (Subgroup.card_le_card_group B)
  · exact ⟨A', hA'p, hA'comm, by simpa [hgen_eq] using hAgen⟩

private theorem CFSG.section9_exists_pSubgroup_three_le_generatorRank_of_three_le_groupRank
    {R : Type*} [Group R] [Finite R] (hrank : 3 ≤ groupRank R) :
    ∃ p : Nat.Primes, ∃ B : Subgroup R,
      IsPGroup p.val B ∧ IsMulCommutative B ∧ 3 ≤ generatorRank B := by
  let S : Set ℕ := {n : ℕ | ∃ q : ℕ, Nat.Prime q ∧ n ≤ primeRank q R}
  have hrank' : 2 < sSup S := by
    exact lt_of_lt_of_le (by decide : 2 < 3) (by simpa [groupRank, S] using hrank)
  have hSbdd : BddAbove S := by
    refine ⟨Nat.card R, ?_⟩
    intro n hn
    rcases hn with ⟨q, _hqprime, hnq⟩
    exact hnq.trans (section9_primeRank_le_natCard (p := q) R)
  have hSnonempty : S.Nonempty := by
    by_contra hS
    have hSempty : S = ∅ := Set.not_nonempty_iff_eq_empty.mp hS
    have : ¬ 2 < sSup S := by simp [hSempty]
    exact this hrank'
  have hsSup_mem : sSup S ∈ S := Nat.sSup_mem hSnonempty hSbdd
  rcases hsSup_mem with ⟨q, hqprime, hsSup_le⟩
  have hqrank : 2 < primeRank q R := lt_of_lt_of_le hrank' hsSup_le
  let T : Set ℕ :=
    {n : ℕ | ∃ B : Subgroup R, IsPGroup q B ∧ IsMulCommutative B ∧ n ≤ generatorRank B}
  have hqrank' : 2 < sSup T := by
    simpa [primeRank, T] using hqrank
  have hTbdd : BddAbove T := by
    refine ⟨Nat.card R, ?_⟩
    intro n hn
    rcases hn with ⟨B, _hBq, _hBcomm, hnB⟩
    exact hnB.trans <| (section9_generatorRank_le_natCard B).trans (Subgroup.card_le_card_group B)
  have hTnonempty : T.Nonempty := by
    by_contra hT
    have hTempty : T = ∅ := Set.not_nonempty_iff_eq_empty.mp hT
    have : ¬ 2 < sSup T := by simp [hTempty]
    exact this hqrank'
  have htSup_mem : sSup T ∈ T := Nat.sSup_mem hTnonempty hTbdd
  rcases htSup_mem with ⟨B, hBq, hBcomm, htSup_le⟩
  exact ⟨⟨q, hqprime⟩, B, hBq, hBcomm, Nat.succ_le_of_lt (lt_of_lt_of_le hqrank' htSup_le)⟩

private theorem CFSG.section9_exists_pSubgroup_two_le_generatorRank_of_two_le_groupRank
    {R : Type*} [Group R] [Finite R] (hrank : 2 ≤ groupRank R) :
    ∃ p : Nat.Primes, ∃ B : Subgroup R,
      IsPGroup p.val B ∧ IsMulCommutative B ∧ 2 ≤ generatorRank B := by
  let S : Set ℕ := {n : ℕ | ∃ q : ℕ, Nat.Prime q ∧ n ≤ primeRank q R}
  have hrank' : 1 < sSup S := by
    exact lt_of_lt_of_le (by decide : 1 < 2) (by simpa [groupRank, S] using hrank)
  have hSbdd : BddAbove S := by
    refine ⟨Nat.card R, ?_⟩
    intro n hn
    rcases hn with ⟨q, _hqprime, hnq⟩
    exact hnq.trans (section9_primeRank_le_natCard (p := q) R)
  have hSnonempty : S.Nonempty := by
    by_contra hS
    have hSempty : S = ∅ := Set.not_nonempty_iff_eq_empty.mp hS
    have : ¬ 1 < sSup S := by simp [hSempty]
    exact this hrank'
  have hsSup_mem : sSup S ∈ S := Nat.sSup_mem hSnonempty hSbdd
  rcases hsSup_mem with ⟨q, hqprime, hsSup_le⟩
  have hqrank : 1 < primeRank q R := lt_of_lt_of_le hrank' hsSup_le
  let T : Set ℕ :=
    {n : ℕ | ∃ B : Subgroup R, IsPGroup q B ∧ IsMulCommutative B ∧ n ≤ generatorRank B}
  have hqrank' : 1 < sSup T := by
    simpa [primeRank, T] using hqrank
  have hTbdd : BddAbove T := by
    refine ⟨Nat.card R, ?_⟩
    intro n hn
    rcases hn with ⟨B, _hBq, _hBcomm, hnB⟩
    exact hnB.trans <| (section9_generatorRank_le_natCard B).trans (Subgroup.card_le_card_group B)
  have hTnonempty : T.Nonempty := by
    by_contra hT
    have hTempty : T = ∅ := Set.not_nonempty_iff_eq_empty.mp hT
    have : ¬ 1 < sSup T := by simp [hTempty]
    exact this hqrank'
  have htSup_mem : sSup T ∈ T := Nat.sSup_mem hTnonempty hTbdd
  rcases htSup_mem with ⟨B, hBq, hBcomm, htSup_le⟩
  exact ⟨⟨q, hqprime⟩, B, hBq, hBcomm, Nat.succ_le_of_lt (lt_of_lt_of_le hqrank' htSup_le)⟩

private theorem CFSG.section9_not_isCyclic_of_two_le_generatorRank
    {H : Type*} [Group H] [Finite H] (hHrank : 2 ≤ generatorRank H) :
    ¬ IsCyclic H := by
  intro hcyc
  have hle : generatorRank H ≤ 1 := generatorRank_le_one_of_isCyclic (G := H) hcyc
  omega

omit [IsMinCE G] in
private theorem CFSG.section9_prime_dvd_card_of_pSubgroup_two_le_generatorRank
    {p : ℕ} [Fact p.Prime] {B : Subgroup G}
    (hBp : IsPGroup p B) (hBgen : 2 ≤ generatorRank B) :
    p ∣ Nat.card G := by
  have hBnoncyc : ¬ IsCyclic B := section9_not_isCyclic_of_two_le_generatorRank hBgen
  have hBnontrivial : Nontrivial B := by
    by_contra hnt
    let : Subsingleton B := not_nontrivial_iff_subsingleton.mp hnt
    exact hBnoncyc (isCyclic_of_subsingleton (α := B))
  obtain ⟨n, hn_pos, hBcard⟩ :=
    (IsPGroup.nontrivial_iff_card (p := p) (G := B) (hG := hBp)).mp hBnontrivial
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hn_pos)
  have hp_dvd_B : p ∣ Nat.card B := by
    rw [hBcard, pow_succ']
    exact dvd_mul_right p (p ^ m)
  exact hp_dvd_B.trans (Subgroup.card_subgroup_dvd_card B)

omit [IsMinCE G] in
private theorem CFSG.section9_subgroup_nontrivial_of_two_le_groupRank
    {K : Subgroup G} (hKrank : 2 ≤ groupRank K) :
    ∃ k : G, k ∈ K ∧ k ≠ 1 := by
  obtain ⟨_p, B, _hBp, _hBcomm, hBgen⟩ :=
    section9_exists_pSubgroup_two_le_generatorRank_of_two_le_groupRank (R := K) hKrank
  have hBnoncyc : ¬ IsCyclic B := section9_not_isCyclic_of_two_le_generatorRank hBgen
  have hBnontrivial : Nontrivial B := by
    by_contra hnt
    let : Subsingleton B := not_nontrivial_iff_subsingleton.mp hnt
    exact hBnoncyc (isCyclic_of_subsingleton (α := B))
  obtain ⟨b, hb_ne⟩ := exists_ne (1 : B)
  have hbK_ne : (b : K) ≠ 1 := by
    intro hb
    exact hb_ne (Subtype.ext hb)
  refine ⟨(b : K), (b : K).2, ?_⟩
  intro hbG
  exact hbK_ne (Subtype.ext hbG)

private theorem CFSG.section9_centralizer_ne_top_of_nontrivial_subgroup
    {K : Subgroup G} (hKnontrivial : ∃ k : G, k ∈ K ∧ k ≠ 1) :
    Subgroup.centralizer (K : Set G) ≠ ⊤ := by
  rcases hKnontrivial with ⟨k, hkK, hk_ne⟩
  intro htop
  have hk_center : k ∈ Subgroup.center G := by
    rw [Subgroup.mem_center_iff]
    intro x
    have hxcent : x ∈ Subgroup.centralizer (K : Set G) := by
      rw [htop]
      exact Subgroup.mem_top x
    exact ((Subgroup.mem_centralizer_iff.mp hxcent) k hkK).symm
  have hk_one : k = 1 := by
    simpa [center_eq_bot_of_min_ce (G := G)] using hk_center
  exact hk_ne hk_one

omit [IsMinCE G] in
private theorem CFSG.section9_generatorRank_map_subtype_eq
    {K : Subgroup G} (A : Subgroup K) :
    generatorRank (A.map K.subtype) = generatorRank A := by
  rw [generatorRank_eq_group_rank, generatorRank_eq_group_rank]
  let e : A ≃* A.map K.subtype :=
    Subgroup.equivMapOfInjective (f := K.subtype) A K.subtype_injective
  exact (Group.rank_congr e).symm

omit [Finite G] [IsMinCE G] in
private theorem CFSG.section9_map_subtype_le
    {K : Subgroup G} (A : Subgroup K) :
    A.map K.subtype ≤ K := by
  intro x hx
  rcases Subgroup.mem_map.mp hx with ⟨a, _ha, rfl⟩
  exact a.2

omit [Finite G] [IsMinCE G] in
private theorem CFSG.section9_subgroupOf_map_subtype_eq
    {K : Subgroup G} (A : Subgroup K) :
    (A.map K.subtype).subgroupOf K = A := by
  ext x
  constructor
  · intro hx
    change (x : G) ∈ A.map K.subtype at hx
    rcases Subgroup.mem_map.mp hx with ⟨y, hy, hyx⟩
    have hy_eq : y = x := Subtype.ext hyx
    simpa [hy_eq] using hy
  · intro hx
    change (x : G) ∈ A.map K.subtype
    exact Subgroup.mem_map_of_mem K.subtype hx

private theorem CFSG.section9_unique_of_three_le_groupRank
    {K : Subgroup G} (hKproper : K ≠ ⊤) (hKrank : 3 ≤ groupRank K) :
    K ∈ section9UniqueSubgroups G := by
  classical
  obtain ⟨p0, B0, hB0p, hB0comm, hB0gen⟩ :=
    section9_exists_pSubgroup_three_le_generatorRank_of_three_le_groupRank (R := K) hKrank
  let p : ℕ := p0.val
  have hp : Nat.Prime p := p0.property
  let : Fact p.Prime := ⟨hp⟩
  let B : Subgroup G := B0.map K.subtype
  have hB_le_K : B ≤ K := section9_map_subtype_le (K := K) B0
  have hBp : IsPGroup p B := by
    dsimp [B]
    exact IsPGroup.map hB0p K.subtype
  have hBcomm : IsMulCommutative B := by
    dsimp [B]
    let : IsMulCommutative B0 := hB0comm
    simpa using (Subgroup.map_isMulCommutative (f := K.subtype) (H := B0))
  have hBgen_eq : generatorRank B = generatorRank B0 := by
    simpa [B] using section9_generatorRank_map_subtype_eq (K := K) B0
  have hBgen : 3 ≤ generatorRank B := by
    simpa [hBgen_eq] using hB0gen
  have hBnoncyc : ¬ IsCyclic B :=
    section9_not_isCyclic_of_two_le_generatorRank (le_trans (by decide : 2 ≤ 3) hBgen)
  have hpG : p ∣ Nat.card G :=
    section9_prime_dvd_card_of_pSubgroup_two_le_generatorRank
      (G := G) hBp (le_trans (by decide : 2 ≤ 3) hBgen)
  have hpodd : p ≠ 2 := Odd.ne_two_of_dvd_nat IsMinCE.odd_order hpG
  obtain ⟨P, hBP⟩ := IsPGroup.exists_le_sylow (G := G) (p := p) hBp
  have hPrank : 3 ≤ groupRank (P : Subgroup G) :=
    groupRank_at_least_three_of_generatorRank_subgroup
      (q := p) hp hBP hBp hBcomm hBgen
  obtain ⟨A0, hA0scn⟩ :=
    lemma_5_1_a (p := p) hpodd (R := ↥(P : Subgroup G)) P.isPGroup hPrank
  let A : Subgroup G := A0.map (P : Subgroup G).subtype
  have hA_le_P : A ≤ (P : Subgroup G) :=
    section9_map_subtype_le (K := (P : Subgroup G)) A0
  have hA_subgroupOf : A.subgroupOf (P : Subgroup G) = A0 := by
    simpa [A] using
      section9_subgroupOf_map_subtype_eq (K := (P : Subgroup G)) A0
  have hAscn : A ∈ scnPrimeSubgroups 3 p G := by
    refine ⟨P, hA_le_P, ?_⟩
    simpa [hA_subgroupOf] using hA0scn
  have hAunique : A ∈ section9UniqueSubgroups G := lemma_9_5 hAscn
  have hA0comm : IsMulCommutative A0 :=
    (scnSubgroup_normal_commutative
      (p := p) (R := ↥(P : Subgroup G)) P.isPGroup hA0scn).2
  have hAp : IsPGroup p A := by
    dsimp [A]
    exact IsPGroup.map (P.isPGroup.to_subgroup A0) (P : Subgroup G).subtype
  have hAcomm : IsMulCommutative A := by
    dsimp [A]
    let : IsMulCommutative A0 := hA0comm
    simpa using
      (Subgroup.map_isMulCommutative (f := (P : Subgroup G).subtype) (H := A0))
  have hA0gen : 3 ≤ generatorRank A0 :=
    scnSubgroup_generatorRank_at_least_three
      (p := p) hpodd (R := ↥(P : Subgroup G)) P.isPGroup hA0scn
  have hAgen_eq : generatorRank A = generatorRank A0 := by
    simpa [A] using
      section9_generatorRank_map_subtype_eq (K := (P : Subgroup G)) A0
  have hAgen : 3 ≤ generatorRank A := by
    simpa [hAgen_eq] using hA0gen
  have hB_le_centralizer : B ≤ Subgroup.centralizer (B : Set G) :=
    (Subgroup.le_centralizer_iff_isMulCommutative (K := B)).2 hBcomm
  have hcentralizerRank : 3 ≤ primeRank p (Subgroup.centralizer (B : Set G)) :=
    section9_primeRank_at_least_three_of_generatorRank_subgroup
      (q := p) hB_le_centralizer hBp hBcomm hBgen
  have hBunique : B ∈ section9UniqueSubgroups G :=
    corollary_9_3 (p := p) (A := A) (B := B)
      hAp hAcomm hBp hBnoncyc hAunique hAgen hcentralizerRank
  exact section9_unique_of_le hB_le_K hKproper hBunique

/-- Theorem 9.6, the Uniqueness Theorem. -/
public theorem CFSG.theorem_9_6
    {K : Subgroup G} (hKproper : K ≠ ⊤) (hKrank : 2 ≤ groupRank K)
    (hlarge : 3 ≤ groupRank K ∨
      3 ≤ groupRank (Subgroup.centralizer (K : Set G))) :
    K ∈ section9UniqueSubgroups G := by
  classical
  rcases hlarge with hKlarge | hcentralizerLarge
  · exact section9_unique_of_three_le_groupRank hKproper hKlarge
  · let C : Subgroup G := Subgroup.centralizer (K : Set G)
    have hKnontrivial : ∃ k : G, k ∈ K ∧ k ≠ 1 :=
      section9_subgroup_nontrivial_of_two_le_groupRank hKrank
    have hCproper : C ≠ ⊤ := by
      simpa [C] using
        section9_centralizer_ne_top_of_nontrivial_subgroup
          (K := K) hKnontrivial
    have hCunique : C ∈ section9UniqueSubgroups G :=
      section9_unique_of_three_le_groupRank
        (K := C) hCproper (by simpa [C] using hcentralizerLarge)
    have hK_le_centralizer_C : K ≤ Subgroup.centralizer (C : Set G) := by
      intro k hk
      rw [Subgroup.mem_centralizer_iff]
      intro c hc
      have hc' : c ∈ Subgroup.centralizer (K : Set G) := by
        simpa [C] using hc
      exact ((Subgroup.mem_centralizer_iff.mp hc') k hk).symm
    exact corollary_9_2 (L := C) (K := K) hCunique hK_le_centralizer_C hKrank

end Section9
