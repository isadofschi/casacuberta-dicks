/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/PFsection8/PFsection8_17.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.theorem_10_2_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection16.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection16.theorem_16_II
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection9.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_10
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_11
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_8
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_10
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_5_to_10
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_8
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_8
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection8.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection8.PFsection8_11
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection8.PFsection8_15
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection8.SourceTypePBridge
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Order
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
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
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

noncomputable section

namespace CFSG.Section8

universe v
universe w
universe u


/-- Peterfalvi `(8.18)`. -/


private theorem theorem_8_17_subgroupPrimeSet_section10Msigma_eq
    {G : Type u} [Group G] [Finite G] [IsMinCE G]
    {M : Subgroup G}
    (hM : M ∈ section9MaximalSubgroups G) :
    subgroupPrimeSet (section10Msigma M) = section10SigmaPrimes M := by
  classical
  ext p
  constructor
  · intro hp
    exact (section10_msigma_isHall (G := G) hM).p_in_pi_of_p_dvd_card p (by
      simpa [subgroupPrimeSet] using hp)
  · intro hpσ
    have hpMset : p ∈ subgroupPrimeSet M := by
      exact (show p ∈ subgroupPrimeSet M ∧
        ∃ P : Sylow p.val M,
          Subgroup.normalizer (section10AmbientSylowSubgroup M P : Set G) ≤ M from by
          simpa [section10SigmaPrimes] using hpσ).1
    have hpM : p.val ∣ Nat.card M := by
      simpa [subgroupPrimeSet] using hpMset
    have hKHall : IsHallSubgroup (section10SigmaPrimes M) (section10MsigmaSubgroup M) :=
      section10_msigmaSubgroup_isHall (G := G) hM
    have hprod :
        p.val ∣ (section10MsigmaSubgroup M).index *
          Nat.card (section10MsigmaSubgroup M) := by
      simpa [Subgroup.index_mul_card (H := section10MsigmaSubgroup M)] using hpM
    rcases p.property.dvd_or_dvd hprod with hpidx | hpcard
    · exact False.elim ((hKHall.p_in_pi_of_p_dvd_index p hpidx) hpσ)
    · have hcard_eq : Nat.card (section10Msigma M) =
          Nat.card (section10MsigmaSubgroup M) := by
        simpa [section10Msigma] using
          (Subgroup.card_map_of_injective
            (K := section10MsigmaSubgroup M) (f := M.subtype) M.subtype_injective)
      exact by
        simpa [subgroupPrimeSet, hcard_eq] using hpcard

/-- In PF `(8.10)` source notation, the prime support of `M_s` is the BG
`sigma(M)` prime set. -/
public theorem theorem_8_17_subgroupPrimeSet_msigma_eq
    {G : Type u} [Group G] [Finite G] [IsMinCE G]
    {M MF Ms : Subgroup G}
    {A A0 A1 : Set G}
    (hNotation : notation_8_10_source_data M MF Ms A A0 A1) :
    subgroupPrimeSet Ms = section10SigmaPrimes M := by
  rcases hNotation with ⟨hM, hMF, hMs, _hA1, _hCases⟩
  rw [theorem_8_11_msChoiceSource_eq_msigma (G := G) hM hMF hMs]
  exact theorem_8_17_subgroupPrimeSet_section10Msigma_eq (G := G) hM


private theorem theorem_8_17_tildeA1_eq_conjugates_tildeM_sourceR
    {G : Type u} [Group G] [Finite G] [IsMinCE G]
    {M MF Ms : Subgroup G}
    {A A0 A1 D tildeA tildeA0 tildeA1 : Set G}
    {R : G → Subgroup G}
    (hRep : theorem_8_17_representative_source_data M MF Ms A A0 A1 D
      tildeA tildeA0 tildeA1 R) :
    tildeA1 = section16ConjugatesOfSetBySet (section16TildeM M R) Set.univ := by
  classical
  rcases hRep with ⟨h10, h14⟩
  rcases h10 with ⟨hM, hMF, hMs, hA1, _hCases⟩
  rcases h14 with
    ⟨_hA1A, _hAA0, _hD, _hRbot, _hUnique, _hReq, _htildeA, _htildeA0, htildeA1⟩
  have hMs_eq : Ms = section10Msigma M :=
    theorem_8_11_msChoiceSource_eq_msigma (G := G) hM hMF hMs
  ext y
  constructor
  · intro hy
    rw [htildeA1] at hy
    rcases hy with ⟨a, haA1, x, hxLeft, g, hg, rfl⟩
    rcases hxLeft with ⟨r, hr, rfl⟩
    have haMs_ne : a ∈ Ms ∧ a ≠ 1 := by
      simpa [hA1, a1Set, section16NonidentityElements] using haA1
    have haSigma : a ∈ section10Msigma M := by
      simpa [hMs_eq] using haMs_ne.1
    refine ⟨a * r, ?_, g, hg, rfl⟩
    exact ⟨a, haSigma, haMs_ne.2, r, hr, rfl⟩
  · intro hy
    rcases hy with ⟨x, hxTilde, g, hg, rfl⟩
    rcases hxTilde with ⟨a, haSigma, hane, r, hr, rfl⟩
    rw [htildeA1]
    have haMs : a ∈ Ms := by
      simpa [hMs_eq] using haSigma
    have haA1 : a ∈ A1 := by
      simpa [hA1, a1Set, section16NonidentityElements] using And.intro haMs hane
    refine ⟨a, haA1, a * r, ?_, g, hg, rfl⟩
    exact ⟨r, hr, rfl⟩

private theorem theorem_8_17_representativeR_eq_section14R_on_A1
    {G : Type u} [Group G] [Finite G] [IsMinCE G]
    {M MF Ms : Subgroup G}
    {A A0 A1 D tildeA tildeA0 tildeA1 : Set G}
    {R : G → Subgroup G}
    (hRep : theorem_8_17_representative_source_data M MF Ms A A0 A1 D
      tildeA tildeA0 tildeA1 R) :
    ∀ a : G, a ∈ A1 → R a = section14R a := by
  classical
  rcases hRep with ⟨h10, h14⟩
  rcases h10 with ⟨hM, hMF, hMs, hA1, _hCases⟩
  rcases h14 with
    ⟨hA1A, hAA0, hD, hRbot, hUnique, hReq, _htildeA, _htildeA0, _htildeA1⟩
  have hMs_eq : Ms = section10Msigma M :=
    theorem_8_11_msChoiceSource_eq_msigma (G := G) hM hMF hMs
  intro a haA1
  have haMs_ne : a ∈ Ms ∧ a ≠ 1 := by
    simpa [hA1, a1Set, section16NonidentityElements] using haA1
  have haSigma : a ∈ section10Msigma M := by
    simpa [hMs_eq] using haMs_ne.1
  have haA0 : a ∈ A0 := hAA0 (hA1A haA1)
  by_cases hCGM : Subgroup.centralizer ({a} : Set G) ≤ M
  · have haA0diff : a ∈ A0 \ D := by
      refine ⟨haA0, ?_⟩
      intro haD
      have haD' : a ∈ section8DSet M A0 := by
        simpa [hD] using haD
      exact haD'.2 hCGM
    have hRbot_a : R a = (⊥ : Subgroup G) := hRbot a haA0diff
    have h14bot : section14R a = (⊥ : Subgroup G) :=
      section16_section14R_eq_bot_of_centralizer_le_public
        (G := G) hM haSigma haMs_ne.2 hCGM
    exact hRbot_a.trans h14bot.symm
  · have haD : a ∈ D := by
      rw [hD]
      exact ⟨haA0, hCGM⟩
    rcases hUnique a haD with ⟨L, hLmem, hLuniq⟩
    have hNpack :=
      section16_section14N_data_of_not_centralizer_le
        (G := G) hM haSigma haMs_ne.2 hCGM
    have hN_eq_L : section14N a = L := hLuniq (section14N a) hNpack.1
    have hSet :
        section9MaximalSubgroupsContaining (Subgroup.centralizer ({a} : Set G)) = {L} := by
      ext N
      constructor
      · intro hNmem
        have hNL : N = L := hLuniq N hNmem
        simp [hNL]
      · intro hNmem
        have hNL : N = L := by
          simpa using hNmem
        simpa [hNL] using hLmem
    have hLF : section16MFSubgroup L (section10Msigma L) := by
      simpa [hN_eq_L] using hNpack.2.2
    have hR_eq : R a = elementCentralizerIn (section10Msigma L) a :=
      hReq a haD L (section10Msigma L) hSet hLF
    have h14_eq : section14R a = elementCentralizerIn (section10Msigma L) a := by
      simpa [hN_eq_L] using hNpack.2.1
    exact hR_eq.trans h14_eq.symm

private theorem theorem_8_17_tildeM_representativeR_eq_section14R
    {G : Type u} [Group G] [Finite G] [IsMinCE G]
    {M MF Ms : Subgroup G}
    {A A0 A1 D tildeA tildeA0 tildeA1 : Set G}
    {R : G → Subgroup G}
    (hRep : theorem_8_17_representative_source_data M MF Ms A A0 A1 D
      tildeA tildeA0 tildeA1 R)
    (hR : ∀ a : G, a ∈ A1 → R a = section14R a) :
    section16TildeM M R =
      section16TildeM M (fun x : G => section14R x) := by
  classical
  rcases hRep with ⟨h10, _h14⟩
  rcases h10 with ⟨hM, hMF, hMs, hA1, _hCases⟩
  have hMs_eq : Ms = section10Msigma M :=
    theorem_8_11_msChoiceSource_eq_msigma (G := G) hM hMF hMs
  ext y
  constructor
  · intro hy
    rcases hy with ⟨a, haSigma, hane, r, hr, rfl⟩
    have haMs : a ∈ Ms := by
      simpa [hMs_eq] using haSigma
    have haA1 : a ∈ A1 := by
      simpa [hA1, a1Set, section16NonidentityElements] using And.intro haMs hane
    refine ⟨a, haSigma, hane, r, ?_, rfl⟩
    simpa [hR a haA1] using hr
  · intro hy
    rcases hy with ⟨a, haSigma, hane, r, hr, rfl⟩
    have haMs : a ∈ Ms := by
      simpa [hMs_eq] using haSigma
    have haA1 : a ∈ A1 := by
      simpa [hA1, a1Set, section16NonidentityElements] using And.intro haMs hane
    refine ⟨a, haSigma, hane, r, ?_, rfl⟩
    simpa [hR a haA1] using hr

private theorem theorem_8_17_tildeA1_eq_conjugates_tildeM_section14R
    {G : Type u} [Group G] [Finite G] [IsMinCE G]
    {M MF Ms : Subgroup G}
    {A A0 A1 D tildeA tildeA0 tildeA1 : Set G}
    {R : G → Subgroup G}
    (hRep : theorem_8_17_representative_source_data M MF Ms A A0 A1 D
      tildeA tildeA0 tildeA1 R) :
    tildeA1 =
      section16ConjugatesOfSetBySet
        (section16TildeM M (fun x : G => section14R x)) Set.univ := by
  have hR : ∀ a : G, a ∈ A1 → R a = section14R a :=
    theorem_8_17_representativeR_eq_section14R_on_A1 (G := G) hRep
  calc
    tildeA1 = section16ConjugatesOfSetBySet (section16TildeM M R) Set.univ := by
      exact theorem_8_17_tildeA1_eq_conjugates_tildeM_sourceR (G := G) hRep
    _ = section16ConjugatesOfSetBySet
          (section16TildeM M (fun x : G => section14R x)) Set.univ := by
      rw [theorem_8_17_tildeM_representativeR_eq_section14R (G := G) hRep hR]

public theorem theorem_8_17_tildeA1_eq_conjugates_tildeM_section14R_public
    {G : Type u} [Group G] [Finite G] [IsMinCE G]
    {M MF Ms : Subgroup G}
    {A A0 A1 D tildeA tildeA0 tildeA1 : Set G}
    {R : G → Subgroup G}
    (hRep : theorem_8_17_representative_source_data M MF Ms A A0 A1 D
      tildeA tildeA0 tildeA1 R) :
    tildeA1 =
      section16ConjugatesOfSetBySet
        (section16TildeM M (fun x : G => section14R x)) Set.univ :=
  theorem_8_17_tildeA1_eq_conjugates_tildeM_section14R (G := G) hRep


end CFSG.Section8
