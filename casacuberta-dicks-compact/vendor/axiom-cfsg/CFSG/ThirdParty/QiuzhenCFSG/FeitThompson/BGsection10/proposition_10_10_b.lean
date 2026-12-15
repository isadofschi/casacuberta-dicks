/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection10/proposition_10_10_b.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.corollary_10_7_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.corollary_10_7_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.lemma_10_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.proposition_10_10_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection4.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.theorem_7_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.theorem_7_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection8.theorem_8_1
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
import Mathlib.LinearAlgebra.Projectivization.Cardinality

namespace CFSG
end CFSG
open CFSG

open scoped Pointwise

/-!
# Statements from BG Section 10

This file records a statement-only scaffold for Section 10 of
`Local Analysis for the Odd Order Theorem`.

The local PDF extraction mangles the Greek letters used in the book. This
module imports the shared Section 10 notation from `FeitThompson.BGsection10.Defs`.
-/

section Section10

variable {G : Type*} [Group G] [Finite G] [IsMinCE G]

/-- Proposition 10.10(b). -/
public theorem CFSG.proposition_10_10_b
    {p q : Nat.Primes} (hpq : p ≠ q) {A Q : Subgroup G}
    (hA : A ∈ section10RankTwoMaximalElementaryAbelianSubgroups p G)
    (hQ : Q ∈ section7HStarFamily (⊤ : Subgroup G) A {q})
    (hqC : q ∈ subgroupPrimeSet (Subgroup.centralizer (A : Set G))) :
    ∃ P : Sylow p.val G, A ≤ (P : Subgroup G) ∧
      (P : Subgroup G) ≤ ambientDerivedSubgroup (Subgroup.normalizer (Q : Set G)) := by
  classical
  have : Fact p.val.Prime := ⟨p.property⟩
  have : Fact q.val.Prime := ⟨q.property⟩
  let : IsElementaryAbelian p.val A := hA.1.2
  let : IsMulCommutative A := hA.1.2.toIsMulCommutative
  let : CommGroup A := IsMulCommutative.instCommGroup
  have hHyp : Hypothesis7_1 A := section10_rankTwoMaximal_hypothesis7_1 (G := G) hA
  have hAπ : subgroupPrimeSet A = ({p} : Set Nat.Primes) :=
    section10_rankTwoMaximal_subgroupPrimeSet_eq_singleton (G := G) hA
  have hqA : q ∉ subgroupPrimeSet A := by
    intro hq_mem
    have hqp : q = p := by simpa [hAπ] using hq_mem
    exact hpq hqp.symm
  have hcenterRank : 2 ≤ groupRank (Subgroup.center A) := by
    have htop_le_center : (⊤ : Subgroup A) ≤ Subgroup.center A := by
      intro a _ha
      rw [Subgroup.mem_center_iff]
      intro b
      exact mul_comm b a
    have htop_p : IsPGroup p.val (⊤ : Subgroup A) := by
      have hAp : IsPGroup p.val A := IsElementaryAbelian.isPGroup p.val A
      simpa using hAp.to_subgroup (⊤ : Subgroup A)
    have htop_comm : IsMulCommutative (⊤ : Subgroup A) := by
      refine ⟨⟨fun x y => ?_⟩⟩
      apply Subtype.ext
      exact mul_comm (x : A) (y : A)
    have hgen_top : 2 ≤ generatorRank (⊤ : Subgroup A) := by
      have hgenA : 2 ≤ generatorRank A :=
        section10_generatorRank_at_least_two_of_elementaryAbelian_card_p_sq_pre
          (p := p.val) (A := A) hA.1.1
      have hgen_eq : generatorRank (⊤ : Subgroup A) = generatorRank A := by
        rw [generatorRank_eq_group_rank, generatorRank_eq_group_rank]
        exact Group.rank_congr Subgroup.topEquiv
      simpa [hgen_eq] using hgenA
    exact section10_groupRank_at_least_two_of_generatorRank_subgroup
      (G := A) (q := p.val) p.property htop_le_center htop_p htop_comm hgen_top
  have htrans :
      ConjugationActionTransitiveOn (section7K A)
        (section7HStarFamily (⊤ : Subgroup G) A ({q} : Set Nat.Primes)) :=
    theorem_7_3 (G := G) hHyp hqA hcenterRank hqC
  have hAp : IsPGroup p.val A := IsElementaryAbelian.isPGroup p.val A
  obtain ⟨P₀, hAP₀⟩ := IsPGroup.exists_le_sylow (G := G) (p := p.val) hAp
  have hP₀proper : (P₀ : Subgroup G) ≠ ⊤ :=
    section10_global_pSubgroup_proper_of_min_ce (G := G) (p := p.val) P₀.isPGroup
  have : Group.IsNilpotent (P₀ : Subgroup G) :=
    IsPGroup.isNilpotent (p := p.val) (G := (P₀ : Subgroup G)) P₀.isPGroup
  have hAsubnormalP₀ : IsSubnormalIn A (P₀ : Subgroup G) :=
    section8_isSubnormalIn_of_nilpotent (G := G) hAP₀
  have hP₀π : IsPiSubgroup (subgroupPrimeSet A) (P₀ : Subgroup G) := by
    have hsingle : IsPiSubgroup (G := G) ({p} : Set Nat.Primes) (P₀ : Subgroup G) :=
      section8_isPiSubgroup_singleton_of_isPGroup P₀.isPGroup
    simpa [hAπ] using hsingle
  have hres₀ :=
    theorem_7_4 (G := G) (A := A) (P := (P₀ : Subgroup G))
      hHyp hqA hP₀proper hAsubnormalP₀ hP₀π htrans
  have hbotFam :
      (⊥ : Subgroup G) ∈ section7HFamily (⊤ : Subgroup G) (P₀ : Subgroup G)
        ({q} : Set Nat.Primes) := by
    exact section8_bot_mem_section7HFamily_top (G := G) (P₀ : Subgroup G) ({q} : Set Nat.Primes)
  obtain ⟨Q₀, hQ₀star, _hbot_le_Q₀⟩ :=
    section8_exists_mem_section7HStarFamily_of_mem_family (G := G) hbotFam
  have hQ₀A : Q₀ ∈ section7HStarFamily (⊤ : Subgroup G) A ({q} : Set Nat.Primes) :=
    hres₀.2.2.1 hQ₀star
  obtain ⟨k, hkQ⟩ := htrans Q₀ hQ₀A Q hQ
  let P : Sylow p.val G := ((k : G) • P₀ : Sylow p.val G)
  have hPconj : (P : Subgroup G) = (P₀ : Subgroup G).conjBy (k : G) := by
    simpa [P] using section10_sylow_smul_coe_eq_conjBy (G := G) P₀ (k : G)
  have hkCent : (k : G) ∈ Subgroup.centralizer (A : Set G) :=
    section10_section7K_le_centralizer (G := G) A k.property
  have hAP : A ≤ (P : Subgroup G) := by
    intro a ha
    rw [hPconj]
    refine Subgroup.mem_map.mpr ⟨a, hAP₀ ha, ?_⟩
    have hcomm : (k : G) * a = a * (k : G) :=
      (Subgroup.mem_centralizer_iff.mp hkCent a ha).symm
    calc
      (MulAut.conj (k : G)).toMonoidHom a = (k : G) * a * (k : G)⁻¹ := rfl
      _ = a := by
        rw [hcomm]
        simp [mul_assoc]
  have hQPk :
      Q ∈ section7HStarFamily (⊤ : Subgroup G) (P : Subgroup G) ({q} : Set Nat.Primes) := by
    have hQ₀conj :
        Q₀.conjBy (k : G) ∈
          section7HStarFamily (⊤ : Subgroup G) ((P₀ : Subgroup G).conjBy (k : G))
            ({q} : Set Nat.Primes) :=
      section10_mem_section7HStarFamily_top_conjBy (G := G) (g := (k : G)) hQ₀star
    simpa [hkQ, hPconj] using hQ₀conj
  have hPproper : (P : Subgroup G) ≠ ⊤ :=
    section10_global_pSubgroup_proper_of_min_ce (G := G) (p := p.val) P.isPGroup
  have : Group.IsNilpotent (P : Subgroup G) :=
    IsPGroup.isNilpotent (p := p.val) (G := (P : Subgroup G)) P.isPGroup
  have hAsubnormalP : IsSubnormalIn A (P : Subgroup G) :=
    section8_isSubnormalIn_of_nilpotent (G := G) hAP
  have hPπ : IsPiSubgroup (subgroupPrimeSet A) (P : Subgroup G) := by
    have hsingle : IsPiSubgroup (G := G) ({p} : Set Nat.Primes) (P : Subgroup G) :=
      section8_isPiSubgroup_singleton_of_isPGroup P.isPGroup
    simpa [hAπ] using hsingle
  have hres :=
    theorem_7_4 (G := G) (A := A) (P := (P : Subgroup G))
      hHyp hqA hPproper hAsubnormalP hPπ htrans
  obtain ⟨V, hVcomp⟩ := section10_exists_complementInNormalizer (G := G) P
  have hPder :
      (P : Subgroup G) ≤ ambientDerivedSubgroup (Subgroup.normalizer ((P : Subgroup G) : Set G)) :=
    (corollary_10_7_a (G := G) P hVcomp).1
  have hendpoint :
      (P : Subgroup G) ⊓ ambientDerivedSubgroup (Subgroup.normalizer ((P : Subgroup G) : Set G)) ≤
        ambientDerivedSubgroup (Subgroup.normalizer (Q : Set G)) :=
    (hres.2.2.2 Q hQPk).1
  refine ⟨P, hAP, ?_⟩
  intro x hxP
  exact hendpoint ⟨hxP, hPder hxP⟩
