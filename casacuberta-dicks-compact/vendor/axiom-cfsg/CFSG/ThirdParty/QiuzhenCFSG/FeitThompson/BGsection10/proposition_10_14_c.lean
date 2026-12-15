/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection10/proposition_10_14_c.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.proposition_10_14_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.proposition_10_14_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.theorem_10_1_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection4.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection9.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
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
public import Mathlib.GroupTheory.GroupAction.OfQuotient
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
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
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

namespace CFSG
end CFSG
open CFSG

open scoped Pointwise

/-!
# Proposition 10.14(c) from BG Section 10

This file contains Proposition 10.14(c) from BG Section 10.
-/

section Section10

variable {G : Type*} [Group G] [Finite G] [IsMinCE G]

/-- Proposition 10.14(c). -/
public theorem CFSG.proposition_10_14_c
    {p : Nat.Primes} (hpβG : section10IdealPrime p G) (P : Sylow p.val G) :
    ∀ {X : Subgroup G}, X ≤ (P : Subgroup G) →
      subgroupNormalizerIn (P : Subgroup G) (X : Set G) ∈ section9UniqueSubgroups G := by
  intro X hXP
  have : Fact p.val.Prime := ⟨p.property⟩
  have hpβG' := hpβG
  rcases hpβG with ⟨hprankG, _hnotNarrow⟩
  have hprimeRank_le : 3 ≤ primeRank p.val G := Nat.succ_le_of_lt hprankG
  have hPrank : 3 ≤ groupRank (P : Subgroup G) :=
    hprimeRank_le.trans (section10_primeRank_le_groupRank_sylow (G := G) P)
  obtain ⟨A, hAp, _hAcomm, hAgen⟩ :=
    section10_exists_pSubgroup_three_le_generatorRank_of_three_le_primeRank
      (R := G) hprimeRank_le
  have hpG : p.val ∣ Nat.card G :=
    section10_prime_dvd_card_of_pSubgroup_two_le_generatorRank
      (p := p.val) hAp (le_trans (by decide : 2 ≤ 3) hAgen)
  have hpodd : p.val ≠ 2 := Odd.ne_two_of_dvd_nat IsMinCE.odd_order hpG
  let Q : Subgroup G := subgroupNormalizerIn (P : Subgroup G) (X : Set G)
  have hQ_le_P : Q ≤ (P : Subgroup G) := by
    change subgroupNormalizerIn (P : Subgroup G) (X : Set G) ≤ (P : Subgroup G)
    exact section10_subgroupNormalizerIn_le (P : Subgroup G) (X : Set G)
  have hQp : IsPGroup p.val Q := IsPGroup.to_le P.isPGroup hQ_le_P
  have hX_le_Q : X ≤ Q := by
    change X ≤ subgroupNormalizerIn (P : Subgroup G) (X : Set G)
    exact section10_le_subgroupNormalizerIn hXP
  by_cases hQrank : 1 < groupRank Q
  · change Q ∈ section9UniqueSubgroups G
    exact proposition_10_14_b (G := G) hpβG' hQp hQrank
  · have hQcyc : IsCyclic Q := by
      by_contra hQnoncyc
      have : Fact (IsPGroup p.val Q) := ⟨hQp⟩
      have hQrank_ge_two : 2 ≤ groupRank Q :=
        section10_groupRank_at_least_two_of_noncyclic_pgroup
          (p := p.val) Q hpodd hQnoncyc
      exact hQrank (by omega)
    let XQ : Subgroup Q := X.subgroupOf Q
    have hXQchar : XQ.Characteristic := by
      let : IsCyclic Q := hQcyc
      exact section10_characteristic_of_subgroup_of_isCyclic (K := XQ)
    let : XQ.Characteristic := hXQchar
    have hnormQ_le_normX :
        Subgroup.normalizer (Q : Set G) ≤ Subgroup.normalizer (X : Set G) := by
      have hnorm :=
        section10_normalizer_le_normalizer_map_subtype_of_characteristic
          (G := G) Q XQ
      have hmap : (XQ.map Q.subtype : Subgroup G) = X := by
        simpa [XQ] using (Subgroup.map_subgroupOf_eq_of_le hX_le_Q)
      simpa [XQ, hmap] using hnorm
    have hNPQ_le_Q :
        subgroupNormalizerIn (P : Subgroup G) (Q : Set G) ≤ Q := by
      intro g hg
      change g ∈ subgroupNormalizerIn (P : Subgroup G) (X : Set G)
      exact section10_mem_subgroupNormalizerIn.mpr
        ⟨hnormQ_le_normX (section10_subgroupNormalizerIn_le_normalizer
            (P : Subgroup G) (Q : Set G) hg),
          section10_subgroupNormalizerIn_le (P : Subgroup G) (Q : Set G) hg⟩
    let K : Subgroup P := Q.subgroupOf (P : Subgroup G)
    have hnormK_le : Subgroup.normalizer (K : Set P) ≤ K := by
      simpa [K] using
        section10_subgroup_normalizer_le_of_subgroupNormalizerIn_le
          (G := G) (U := (P : Subgroup G)) (Q := Q) hQ_le_P hNPQ_le_Q
    have hnormK_eq : Subgroup.normalizer (K : Set P) = K :=
      le_antisymm hnormK_le Subgroup.le_normalizer
    have hPnil : Group.IsNilpotent P :=
      IsPGroup.isNilpotent (p := p.val) (G := P) P.isPGroup
    let : Group.IsNilpotent P := hPnil
    have hnc : NormalizerCondition P := Group.normalizerCondition_of_isNilpotent (G := P)
    have hKtop : K = ⊤ :=
      (normalizerCondition_iff_only_full_group_self_normalizing.mp hnc) K hnormK_eq
    have hQeqP : Q = (P : Subgroup G) := by
      apply le_antisymm hQ_le_P
      intro y hyP
      have hyK : (⟨y, hyP⟩ : P) ∈ K := by
        rw [hKtop]
        simp
      change y ∈ Q at hyK
      exact hyK
    have hQrank_gt : 1 < groupRank Q := by
      have hQrank_three : 3 ≤ groupRank Q := by
        rw [hQeqP]
        exact hPrank
      omega
    exact False.elim (hQrank hQrank_gt)

end Section10
