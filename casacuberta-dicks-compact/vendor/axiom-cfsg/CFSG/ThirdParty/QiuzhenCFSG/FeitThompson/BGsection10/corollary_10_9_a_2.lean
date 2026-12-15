/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/BGsection10/corollary_10_9_a_2.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.corollary_10_9_a_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.lemma_10_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.theorem_10_1_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.theorem_10_2_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.theorem_10_2_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection4.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection9.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection9.theorem_9_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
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

private theorem CFSG.section10_msigma_sylow_groupRank_ge_three_of_mem_alpha
    {M : Subgroup G} (hM : M ∈ section9MaximalSubgroups G) {p : Nat.Primes}
    (hpα : p ∈ section10AlphaPrimes M)
    (P : Sylow p.val (section10Msigma M)) :
    3 ≤ groupRank (P : Subgroup (section10Msigma M)) := by
  classical
  have : Fact p.val.Prime := ⟨p.property⟩
  have hpσ : p ∈ section10SigmaPrimes M := section10_alpha_subset_sigma hM hpα
  have hprankM : 3 ≤ primeRank p.val M := Nat.succ_le_of_lt hpα.2
  obtain ⟨A, hAp, hAcomm, hAgen⟩ :=
    section10_exists_pSubgroup_three_le_generatorRank_of_three_le_primeRank_pre
      (p := p.val) (R := M) hprankM
  have hA_le_K : A ≤ section10MsigmaSubgroup M := by
    let : (section10MsigmaSubgroup M).Normal := inferInstance
    exact section10_pSubgroup_le_normal_hall_of_mem_early
      (R := M) (π := section10SigmaPrimes M) (H := section10MsigmaSubgroup M)
      (P := A) hAp (section10_msigmaSubgroup_isHall hM) hpσ
  let AG : Subgroup G := A.map M.subtype
  have hAG_le_msigma : AG ≤ section10Msigma M := by
    intro x hx
    rcases Subgroup.mem_map.mp hx with ⟨a, haA, rfl⟩
    exact Subgroup.mem_map.mpr ⟨a, hA_le_K haA, rfl⟩
  let Aσ : Subgroup (section10Msigma M) := AG.subgroupOf (section10Msigma M)
  have hAGp : IsPGroup p.val AG := by
    simpa [AG] using IsPGroup.map (p := p.val) (H := A) hAp M.subtype
  have hAσp : IsPGroup p.val Aσ := by
    exact hAGp.of_equiv
      (Subgroup.subgroupOfEquivOfLe (H := AG) (K := section10Msigma M) hAG_le_msigma).symm
  have hAGcomm : IsMulCommutative AG := by
    let : IsMulCommutative A := hAcomm
    simpa [AG] using Subgroup.map_isMulCommutative (f := M.subtype) (H := A)
  have hAσcomm : IsMulCommutative Aσ := by
    let : IsMulCommutative AG := hAGcomm
    exact Subgroup.subgroupOf_isMulCommutative (H := AG) (K := section10Msigma M)
  have hAG_gen_eq : generatorRank AG = generatorRank A := by
    rw [generatorRank_eq_group_rank, generatorRank_eq_group_rank]
    exact Group.rank_congr
      (Subgroup.equivMapOfInjective (f := M.subtype) A M.subtype_injective).symm
  have hAσ_gen_eq : generatorRank Aσ = generatorRank AG := by
    rw [generatorRank_eq_group_rank, generatorRank_eq_group_rank]
    exact Group.rank_congr
      (Subgroup.subgroupOfEquivOfLe (H := AG) (K := section10Msigma M) hAG_le_msigma)
  have hAσgen : 3 ≤ generatorRank Aσ := by
    simpa [hAσ_gen_eq, hAG_gen_eq] using hAgen
  have hprimeRank_msigma : 3 ≤ primeRank p.val (section10Msigma M) := by
    rw [primeRank]
    refine le_csSup ?_ ?_
    · refine ⟨Nat.card (section10Msigma M), ?_⟩
      intro n hn
      rcases hn with ⟨B, _hBp, _hBcomm, hnB⟩
      exact hnB.trans <|
        (section10_generatorRank_le_natCard_pre B).trans (Subgroup.card_le_card_group B)
    · exact ⟨Aσ, hAσp, hAσcomm, hAσgen⟩
  exact hprimeRank_msigma.trans
    (section10_primeRank_le_groupRank_sylow_pre (G := section10Msigma M) P)

/-- Corollary 10.9(a)(2). -/
public theorem CFSG.corollary_10_9_a_2
    {M X : Subgroup G} {p q : Nat.Primes}
    (hM : M ∈ section9MaximalSubgroups G) (hpM : p ∈ subgroupPrimeSet M)
    (hqM : q ∈ subgroupPrimeSet M) (hpβ : p ∉ section10BetaPrimes M)
    (hqβ : q ∉ section10BetaPrimes M) (hpq : p ≠ q) (hXle : X ≤ M)
    (hXq : IsPGroup q.val X) (hXhyp : X ≤ ambientDerivedSubgroup M ∨ p.val < q.val)
    (hpα : p ∈ section10AlphaPrimes M) :
    subgroupCentralizerIn M X ∈ section9UniqueSubgroups G := by
  classical
  have hpσ : p ∈ section10SigmaPrimes M := section10_alpha_subset_sigma hM hpα
  obtain ⟨Pσ, hPσcent⟩ :=
    corollary_10_9_a_1
      (G := G) (M := M) (X := X) (p := p) (q := q)
      hM hpM hqM hpβ hqβ hpq hXle hXq hXhyp
  let PG : Subgroup G := section10AmbientSylowSubgroup (section10Msigma M) Pσ
  have hPG_le_CM : PG ≤ subgroupCentralizerIn M X := by
    intro y hy
    constructor
    · rcases Subgroup.mem_map.mp hy with ⟨z, _hzP, rfl⟩
      rcases z.property with ⟨m, _hm, hmz⟩
      change (z : G) ∈ M
      rw [← hmz]
      exact m.property
    · exact hPσcent hy
  have hPσ_rank : 3 ≤ groupRank (Pσ : Subgroup (section10Msigma M)) :=
    section10_msigma_sylow_groupRank_ge_three_of_mem_alpha hM hpα Pσ
  have hPG_rank : 3 ≤ groupRank PG := by
    let ePG : (Pσ : Subgroup (section10Msigma M)) ≃* PG :=
      Subgroup.equivMapOfInjective
        (Pσ : Subgroup (section10Msigma M)) (section10Msigma M).subtype
        (section10Msigma M).subtype_injective
    exact hPσ_rank.trans
      (section10_groupRank_le_of_equiv_pre
        (R := PG) (S := (Pσ : Subgroup (section10Msigma M))) ePG.symm)
  have hCM_large : 3 ≤ groupRank (subgroupCentralizerIn M X) :=
    hPG_rank.trans (section10_groupRank_le_of_le hPG_le_CM)
  exact theorem_9_6
    (K := subgroupCentralizerIn M X)
    (section10_subgroupCentralizerIn_maximal_proper hM)
    (by omega) (Or.inl hCM_large)
