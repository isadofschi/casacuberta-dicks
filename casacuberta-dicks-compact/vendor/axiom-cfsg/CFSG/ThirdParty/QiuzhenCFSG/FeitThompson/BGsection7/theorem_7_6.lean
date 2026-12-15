/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection7/theorem_7_6.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection5.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection5.lemma_5_1_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection5.theorem_5_5_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.proposition_7_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.theorem_7_2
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
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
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

namespace CFSG
end CFSG
open CFSG
/-! # Theorem 7.6 from BG Section 7 -/

open scoped Pointwise

section

private theorem CFSG.subgroupPrimeSet_eq_singleton_of_isPGroup_nonbot
    {G : Type*} [Group G] [Finite G] {p : ℕ} [Fact p.Prime]
    {A : Subgroup G} (hAp : IsPGroup p A) (hA_ne_bot : A ≠ ⊥) :
    subgroupPrimeSet A = ({⟨p, Fact.out⟩} : Set Nat.Primes) := by
  ext q
  constructor
  · intro hq
    obtain ⟨n, hn⟩ := hAp.exists_card_eq
    have hqpow : q.val ∣ p ^ n := by
      simpa [subgroupPrimeSet, hn] using hq
    have hqdvdp : q.val ∣ p := q.2.dvd_of_dvd_pow hqpow
    have hqeq : q.val = p :=
      (Nat.dvd_prime (Fact.out : Nat.Prime p)).mp hqdvdp |>.resolve_left q.2.ne_one
    exact Subtype.ext hqeq
  · intro hq
    obtain ⟨n, hn⟩ := hAp.exists_card_eq
    have hn_ne_zero : n ≠ 0 := by
      intro hn0
      apply hA_ne_bot
      apply Subgroup.card_eq_one.mp
      simp [hn, hn0]
    rcases Nat.exists_eq_succ_of_ne_zero hn_ne_zero with ⟨m, rfl⟩
    subst q
    simp [subgroupPrimeSet, hn, Nat.pow_succ]
    exact Nat.dvd_mul_left p (p ^ m)

public theorem CFSG.theorem_7_6
    {G : Type*} [Group G] [Finite G] [IsMinCE G]
    {p : ℕ} [Fact p.Prime] (hpG : p ∣ Nat.card G)
    {A : Subgroup G} (hA : A ∈ scnPrimeSubgroups 3 p G)
    {q : Nat.Primes} (hq : q ≠ ⟨p, Fact.out⟩) :
    ConjugationActionTransitiveOn
      (piCoreIn (({⟨p, Fact.out⟩} : Set Nat.Primes)ᶜ) (Subgroup.centralizer (A : Set G)))
      (section7HStarFamily (⊤ : Subgroup G) A ({q} : Set Nat.Primes)) := by
  classical
  rcases hA with ⟨P, hAP, hA0⟩
  have hpodd : p ≠ 2 := Odd.ne_two_of_dvd_nat IsMinCE.odd_order hpG
  let A0 : Subgroup P := A.subgroupOf (P : Subgroup G)
  have hA0' : A0 ∈ scnSubgroups 3 ↥(P : Subgroup G) := by
    simpa [A0] using hA0
  have hA0groupRank : 3 ≤ groupRank A0 := hA0'.2.2
  have hA0rank : 3 ≤ generatorRank A0 :=
    scnSubgroup_generatorRank_at_least_three
      (p := p) hpodd (R := ↥(P : Subgroup G)) P.isPGroup hA0'
  have hA0comm : IsMulCommutative A0 := by
    exact (scnSubgroup_normal_commutative (p := p) (R := ↥(P : Subgroup G)) P.isPGroup hA0').2
  let eA : A0 ≃* A := Subgroup.subgroupOfEquivOfLe (H := A) (K := (P : Subgroup G)) hAP
  have hAp : IsPGroup p A := by
    have hA0p : IsPGroup p A0 := P.isPGroup.to_subgroup A0
    exact hA0p.of_equiv eA
  have hAcomm : IsMulCommutative A := by
    let : IsMulCommutative A0 := hA0comm
    refine { is_comm := ⟨fun a b => ?_⟩ }
    have hcomm0 : eA.symm a * eA.symm b = eA.symm b * eA.symm a := by
      exact hA0comm.is_comm.comm (eA.symm a) (eA.symm b)
    simpa using congrArg eA hcomm0
  let : IsMulCommutative A := hAcomm
  have hAscn2 : A ∈ scnPrimeSubgroups 2 p G := by
    refine ⟨P, hAP, ?_⟩
    exact ⟨hA0'.1, hA0'.2.1, le_trans (by decide : 2 ≤ 3) hA0groupRank⟩
  have hgen_eq : generatorRank A0 = generatorRank A := by
    rw [generatorRank_eq_group_rank, generatorRank_eq_group_rank]
    exact Group.rank_congr eA
  have hAgen : 3 ≤ generatorRank A := by
    simpa [hgen_eq] using hA0rank
  have hA_noncyc : ¬ IsCyclic A :=
    not_isCyclic_of_two_le_generatorRank (le_trans (by decide : 2 ≤ 3) hAgen)
  have hA_ne_bot : A ≠ ⊥ := by
    intro hAbot
    apply hA_noncyc
    rw [hAbot]
    infer_instance
  have hAπ :
      subgroupPrimeSet A = ({⟨p, Fact.out⟩} : Set Nat.Primes) :=
    subgroupPrimeSet_eq_singleton_of_isPGroup_nonbot (p := p) hAp hA_ne_bot
  have hAp_top : IsPGroup p (⊤ : Subgroup A) := by
    simpa using hAp.to_subgroup (⊤ : Subgroup A)
  have hAcomm_top : IsMulCommutative (⊤ : Subgroup A) := by
    infer_instance
  have hAgen_top_eq : generatorRank (⊤ : Subgroup A) = generatorRank A := by
    rw [generatorRank_eq_group_rank, generatorRank_eq_group_rank]
    exact Group.rank_congr Subgroup.topEquiv
  have hAgen_top : 3 ≤ generatorRank (⊤ : Subgroup A) := by
    simpa [hAgen_top_eq] using hAgen
  have htop_center : (⊤ : Subgroup A) ≤ Subgroup.center A := by
    intro a _ha
    rw [Subgroup.mem_center_iff]
    intro b
    apply Subtype.ext
    exact congrArg Subtype.val (hAcomm.is_comm.comm b a)
  have hcenterRank : 3 ≤ groupRank (Subgroup.center A) := by
    exact groupRank_at_least_three_of_generatorRank_subgroup
      (q := p) Fact.out htop_center hAp_top hAcomm_top hAgen_top
  have hHyp : Hypothesis7_1 A := proposition_7_5 (G := G) (p := p) hpG hAp (Or.inr hAscn2)
  have hq_not_mem : q ∉ subgroupPrimeSet A := by
    rw [hAπ]
    exact fun hmem => hq (Set.mem_singleton_iff.mp hmem)
  simpa [section7K, hAπ] using theorem_7_2 (G := G) (A := A) hHyp hq_not_mem hcenterRank

end
