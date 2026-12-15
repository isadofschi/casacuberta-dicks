/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/PFsection8/PFsection8_11.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.theorem_10_1_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.theorem_10_2_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection11.lemma_11_1_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_1_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection15.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection15.corollary_15_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection15.corollary_15_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection16.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection16.proposition_16_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection16.theorem_16_I
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_8
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection8.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection8.PFsection8_8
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


/-- Peterfalvi `(8.12)`. -/


private theorem theorem_8_11_hall_subgroupPrimeSet_of_hall
    {G : Type u} [Group G] [Finite G]
    {π : Set Nat.Primes} {H : Subgroup G}
    (hHall : IsHallSubgroup π H) :
    IsHallSubgroup (subgroupPrimeSet H) H := by
  refine isHallSubgroup_of (G := G) (π := subgroupPrimeSet H) (H := H) ?_ ?_
  · intro p hp
    simpa [subgroupPrimeSet] using hp
  · intro p hpH hpidx
    have hpπ : p ∈ π := hHall.p_in_pi_of_p_dvd_card p (by
      simpa [subgroupPrimeSet] using hpH)
    exact (hHall.p_in_pi_of_p_dvd_index p hpidx) hpπ

private theorem theorem_8_11_ambientSylow_prime_dvd_card
    {G : Type u} [Group G] [Finite G]
    {H : Subgroup G} {p : Nat.Primes} (P : Sylow p.val H)
    (hPne : section10AmbientSylowSubgroup H P ≠ ⊥) :
    p.val ∣ Nat.card H := by
  classical
  have : Fact p.val.Prime := ⟨p.property⟩
  have hPgroup : IsPGroup p.val (section10AmbientSylowSubgroup H P) :=
    section11_ambientSylow_isPGroup H P
  rcases hPgroup.card_eq_or_dvd with hcard | hp
  · exact False.elim (hPne ((Subgroup.card_eq_one).1 hcard))
  · exact hp.trans (Subgroup.card_dvd_of_le (section11_ambientSylow_le H P))

private theorem theorem_8_11_normalizer_le_of_eq_msigma
    {G : Type u} [Group G] [Finite G] [IsMinCE G]
    {M Ms : Subgroup G}
    (hM : M ∈ section9MaximalSubgroups G)
    (hMs : Ms = section10Msigma M) :
    ∀ p : Nat.Primes, ∀ P : Sylow p.val Ms,
      section10AmbientSylowSubgroup Ms P ≠ ⊥ →
        Subgroup.normalizer (section10AmbientSylowSubgroup Ms P : Set G) ≤ M := by
  subst Ms
  intro p P hPne
  have hSigmaHall : IsHallSubgroup (section10SigmaPrimes M) (section10Msigma M) :=
    (theorem_10_2_b (G := G) hM).1
  have hpCard : p.val ∣ Nat.card (section10Msigma M) :=
    theorem_8_11_ambientSylow_prime_dvd_card (G := G) P hPne
  have hpσ : p ∈ section10SigmaPrimes M :=
    hSigmaHall.p_in_pi_of_p_dvd_card p hpCard
  rcases section11_ambientSylow_isSylow_of_hall
      (G := G) (H := M) (K := section10Msigma M)
      hSigmaHall hpσ (section11_msigma_le M) P with
    ⟨PM, hPM⟩
  intro g hg
  have hgPM :
      g ∈ Subgroup.normalizer (section10AmbientSylowSubgroup M PM : Set G) := by
    simpa [hPM] using hg
  exact section10_sigma_sylow_normalizer_le (G := G) hpσ PM hgPM

private theorem theorem_8_11_section15MFSubgroup
    {G : Type u} [Group G] [Finite G]
    {M MF : Subgroup G}
    (hMF : section16MFSubgroup M MF) :
    section15MFSubgroup M MF := by
  simpa [section16MFSubgroup, section15MFSubgroup,
    section16NilpotentNormalHallIn, section15NilpotentNormalHallIn] using hMF

private theorem theorem_8_11_mf_hall_in_ambientDerived
    {G : Type u} [Group G] [Finite G] [IsMinCE G]
    {M MF : Subgroup G}
    (hM : M ∈ section9MaximalSubgroups G)
    (hMF : section16MFSubgroup M MF) :
    IsHallSubgroup (subgroupPrimeSet MF)
      (MF.subgroupOf (ambientDerivedSubgroup M)) := by
  classical
  let D : Subgroup G := ambientDerivedSubgroup M
  have hMF15 : section15MFSubgroup M MF :=
    theorem_8_11_section15MFSubgroup (G := G) hMF
  have hMFleD : MF ≤ D := by
    simpa [D] using (corollary_15_5_c (G := G) hM hMF15).1
  rcases hMF.1 with ⟨hMFM, _hMFnormM, _hMFnil, hMFHallM⟩
  let Dsub : Subgroup M := D.subgroupOf M
  have hMFcardM : Nat.card (MF.subgroupOf M) = Nat.card MF :=
    natCard_subgroupOf_eq MF M hMFM
  have hMFcardD : Nat.card (MF.subgroupOf D) = Nat.card MF :=
    natCard_subgroupOf_eq MF D hMFleD
  have hDleM : D ≤ M := by
    simpa [D] using (section12_ambientDerivedSubgroup_le (G := G) (E := M))
  have hMFsub_le_Dsub : MF.subgroupOf M ≤ Dsub := by
    intro x hx
    exact hMFleD hx
  refine isHallSubgroup_of (G := D) (π := subgroupPrimeSet MF)
    (H := MF.subgroupOf D) ?_ ?_
  · intro p hp
    exact hMFHallM.p_in_pi_of_p_dvd_card p
      (by simpa [hMFcardM, hMFcardD] using hp)
  · intro p hpπ hpidx
    have hrel_eq :
        (MF.subgroupOf D).index = (MF.subgroupOf M).relIndex Dsub := by
      have hsub :=
        Subgroup.relIndex_subgroupOf (H := MF) (K := D) (L := M) hDleM
      simpa [Dsub, Subgroup.relIndex] using hsub.symm
    have hidx_dvd :
        (MF.subgroupOf D).index ∣ (MF.subgroupOf M).index := by
      have hrel_dvd :
          (MF.subgroupOf M).relIndex Dsub ∣ (MF.subgroupOf M).index :=
        Subgroup.relIndex_dvd_index_of_le hMFsub_le_Dsub
      simpa [hrel_eq] using hrel_dvd
    exact (hMFHallM.p_in_pi_of_p_dvd_index p (hpidx.trans hidx_dvd)) hpπ

private theorem theorem_8_11_hall_trans
    {G : Type u} [Group G] [Finite G]
    {H D : Subgroup G}
    (hHD : H ≤ D)
    (hHallHD : IsHallSubgroup (subgroupPrimeSet H) (H.subgroupOf D))
    (hHallD : IsHallSubgroup (subgroupPrimeSet D) D) :
    IsHallSubgroup (subgroupPrimeSet H) H := by
  classical
  refine isHallSubgroup_of (G := G) (π := subgroupPrimeSet H) (H := H) ?_ ?_
  · intro p hp
    simpa [subgroupPrimeSet] using hp
  · intro p hpH hpidx
    have hidx_eq : H.index = (H.subgroupOf D).index * D.index := by
      simpa [Subgroup.relIndex] using
        (Subgroup.relIndex_mul_index hHD : H.relIndex D * D.index = H.index).symm
    have hpProd : p.val ∣ (H.subgroupOf D).index * D.index := by
      simpa [hidx_eq] using hpidx
    rcases p.property.dvd_mul.mp hpProd with hpHD | hpDidx
    · exact (hHallHD.p_in_pi_of_p_dvd_index p hpHD) hpH
    · have hpHcard : p.val ∣ Nat.card H := by
        simpa [subgroupPrimeSet] using hpH
      have hpD : p ∈ subgroupPrimeSet D := by
        simpa [subgroupPrimeSet] using hpHcard.trans (Subgroup.card_dvd_of_le hHD)
      exact (hHallD.p_in_pi_of_p_dvd_index p hpDidx) hpD

private theorem theorem_8_11_conclusion_of_MF_eq_msigma
    {G : Type u} [Group G] [Finite G] [IsMinCE G]
    {M MF Ms : Subgroup G}
    (hM : M ∈ section9MaximalSubgroups G)
    (hMF_eq : MF = section10Msigma M)
    (hMs : Ms = MF) :
    (∀ p : Nat.Primes, ∀ P : Sylow p.val Ms,
        section10AmbientSylowSubgroup Ms P ≠ ⊥ →
          Subgroup.normalizer (section10AmbientSylowSubgroup Ms P : Set G) ≤ M) ∧
      IsHallSubgroup (subgroupPrimeSet MF) MF ∧
        IsHallSubgroup (subgroupPrimeSet Ms) Ms := by
  have hMs_eq_sigma : Ms = section10Msigma M := by
    rw [hMs, hMF_eq]
  have hSigmaHall : IsHallSubgroup (section10SigmaPrimes M) (section10Msigma M) :=
    (theorem_10_2_b (G := G) hM).1
  refine ⟨theorem_8_11_normalizer_le_of_eq_msigma (G := G) hM hMs_eq_sigma,
    ?_, ?_⟩
  · rw [hMF_eq]
    exact theorem_8_11_hall_subgroupPrimeSet_of_hall (G := G) hSigmaHall
  · rw [hMs_eq_sigma]
    exact theorem_8_11_hall_subgroupPrimeSet_of_hall (G := G) hSigmaHall

private theorem theorem_8_11_conclusion_of_derived_eq_msigma
    {G : Type u} [Group G] [Finite G] [IsMinCE G]
    {M MF Ms : Subgroup G}
    (hM : M ∈ section9MaximalSubgroups G)
    (hMF : section16MFSubgroup M MF)
    (hD_eq : ambientDerivedSubgroup M = section10Msigma M)
    (hMs : Ms = ambientDerivedSubgroup M) :
    (∀ p : Nat.Primes, ∀ P : Sylow p.val Ms,
        section10AmbientSylowSubgroup Ms P ≠ ⊥ →
          Subgroup.normalizer (section10AmbientSylowSubgroup Ms P : Set G) ≤ M) ∧
      IsHallSubgroup (subgroupPrimeSet MF) MF ∧
        IsHallSubgroup (subgroupPrimeSet Ms) Ms := by
  have hMs_eq_sigma : Ms = section10Msigma M := by
    rw [hMs, hD_eq]
  have hSigmaHall : IsHallSubgroup (section10SigmaPrimes M) (section10Msigma M) :=
    (theorem_10_2_b (G := G) hM).1
  have hDHall : IsHallSubgroup (subgroupPrimeSet (ambientDerivedSubgroup M))
      (ambientDerivedSubgroup M) := by
    rw [hD_eq]
    exact theorem_8_11_hall_subgroupPrimeSet_of_hall (G := G) hSigmaHall
  have hMF15 : section15MFSubgroup M MF :=
    theorem_8_11_section15MFSubgroup (G := G) hMF
  have hMFleD : MF ≤ ambientDerivedSubgroup M :=
    (corollary_15_5_c (G := G) hM hMF15).1
  have hMFHallD : IsHallSubgroup (subgroupPrimeSet MF)
      (MF.subgroupOf (ambientDerivedSubgroup M)) :=
    theorem_8_11_mf_hall_in_ambientDerived (G := G) hM hMF
  refine ⟨theorem_8_11_normalizer_le_of_eq_msigma (G := G) hM hMs_eq_sigma,
    ?_, ?_⟩
  · exact theorem_8_11_hall_trans (G := G) hMFleD hMFHallD hDHall
  · rw [hMs_eq_sigma]
    exact theorem_8_11_hall_subgroupPrimeSet_of_hall (G := G) hSigmaHall

public theorem theorem_8_11_msChoice_eq_msigma
    {G : Type u} [Group G] [Finite G] [IsMinCE G]
    {M MF Ms : Subgroup G}
    (hM : M ∈ section9MaximalSubgroups G)
    (hMF : section16MFSubgroup M MF)
    (hMs : msChoice M MF Ms) :
    Ms = section10Msigma M := by
  classical
  rcases section15_exists_KUData_for_maximal (G := G) (M := M) hM with
    ⟨K, U, hKU15⟩
  have hKU : section16KUData M K U := by
    simpa [section16KUData] using hKU15
  rcases proposition_16_1 (G := G) (M := M) (MF := MF) (K := K) (U := U)
      hM hMF hKU with
    ⟨hIiff, _hIIiff, hIIIIViff, _hViff, hDeriff, hMFiff⟩
  rcases hMs with hEarly | hLate
  · rcases hEarly with ⟨hType, hMs_eq⟩
    have hMF_eq : MF = section10Msigma M := hMFiff.mpr hType
    rw [hMs_eq, hMF_eq]
  · rcases hLate with ⟨hType, hMs_eq⟩
    have hCase : section16CaseP1 K U ∧ MF ≠ section10Msigma M :=
      hIIIIViff.mp hType
    have hnotTypeI : ¬ section16TypeI M MF := by
      intro hTypeI
      have hCaseF : section16CaseF K U := hIiff.mp hTypeI
      exact hCase.1.1 hCaseF.1
    have hD_eq_U_sigma : ambientDerivedSubgroup M = U ⊔ section10Msigma M :=
      hDeriff.mpr hnotTypeI
    have hD_eq_sigma : ambientDerivedSubgroup M = section10Msigma M := by
      calc
        ambientDerivedSubgroup M = U ⊔ section10Msigma M := hD_eq_U_sigma
        _ = section10Msigma M := by simp [hCase.1.2]
    rw [hMs_eq, hD_eq_sigma]

public theorem theorem_8_11_of_msChoice
    {G : Type u} [Group G] [Finite G] [IsMinCE G]
    {M MF Ms : Subgroup G}
    (hM : M ∈ section9MaximalSubgroups G)
    (hMF : section16MFSubgroup M MF)
    (hMs : msChoice M MF Ms) :
    (∀ p : Nat.Primes, ∀ P : Sylow p.val Ms,
        section10AmbientSylowSubgroup Ms P ≠ ⊥ →
          Subgroup.normalizer (section10AmbientSylowSubgroup Ms P : Set G) ≤ M) ∧
      IsHallSubgroup (subgroupPrimeSet MF) MF ∧
        IsHallSubgroup (subgroupPrimeSet Ms) Ms := by
  classical
  rcases section15_exists_KUData_for_maximal (G := G) (M := M) hM with
    ⟨K, U, hKU15⟩
  have hKU : section16KUData M K U := by
    simpa [section16KUData] using hKU15
  rcases proposition_16_1 (G := G) (M := M) (MF := MF) (K := K) (U := U)
      hM hMF hKU with
    ⟨hIiff, _hIIiff, hIIIIViff, _hViff, hDeriff, hMFiff⟩
  rcases hMs with hEarly | hLate
  · rcases hEarly with ⟨hType, hMs_eq⟩
    have hMF_eq : MF = section10Msigma M := hMFiff.mpr hType
    exact theorem_8_11_conclusion_of_MF_eq_msigma (G := G) hM hMF_eq hMs_eq
  · rcases hLate with ⟨hType, hMs_eq⟩
    have hCase : section16CaseP1 K U ∧ MF ≠ section10Msigma M :=
      hIIIIViff.mp hType
    have hnotTypeI : ¬ section16TypeI M MF := by
      intro hTypeI
      have hCaseF : section16CaseF K U := hIiff.mp hTypeI
      exact hCase.1.1 hCaseF.1
    have hD_eq_U_sigma : ambientDerivedSubgroup M = U ⊔ section10Msigma M :=
      hDeriff.mpr hnotTypeI
    have hD_eq_sigma : ambientDerivedSubgroup M = section10Msigma M := by
      calc
        ambientDerivedSubgroup M = U ⊔ section10Msigma M := hD_eq_U_sigma
        _ = section10Msigma M := by simp [hCase.1.2]
    exact theorem_8_11_conclusion_of_derived_eq_msigma
      (G := G) hM hMF hD_eq_sigma hMs_eq

public theorem theorem_8_11_msChoice_of_source
    {G : Type u} [Group G] [Finite G] [IsMinCE G]
    {M MF Ms : Subgroup G}
    (hM : M ∈ section9MaximalSubgroups G)
    (hMF : section16MFSubgroup M MF)
    (hMs : msChoiceSource M MF Ms) :
    msChoice M MF Ms := by
  classical
  have hBG :
      section16TypeI M MF ∨ section16TypeII M MF ∨
        section16TypeIII M MF ∨ section16TypeIV M MF ∨
          section16TypeV M MF :=
    section16_type_exhaustive_of_maximal (G := G) hM hMF
  rcases hMs with hI | hII | hIII | hIV | hV
  · rcases hI with ⟨_hSrcI, hnotII, hnotIII, hnotIV, hnotV, hMs_eq⟩
    rcases hBG with hTypeI | hTypeII | hTypeIII | hTypeIV | hTypeV
    · exact Or.inl ⟨Or.inl hTypeI, hMs_eq⟩
    · exact False.elim
        (hnotII (theorem_8_8_typeII_to_source_public (G := G) hM hMF hTypeII))
    · exact False.elim
        (hnotIII (theorem_8_8_typeIII_to_source_public (G := G) hM hMF hTypeIII))
    · exact False.elim
        (hnotIV (theorem_8_8_typeIV_to_source_public (G := G) hM hMF hTypeIV))
    · exact False.elim
        (hnotV (theorem_8_8_typeV_to_source_public (G := G) hM hMF hTypeV))
  · rcases hII with ⟨hnotI, _hSrcII, hnotIII, hnotIV, hnotV, hMs_eq⟩
    rcases hBG with hTypeI | hTypeII | hTypeIII | hTypeIV | hTypeV
    · exact False.elim
        (hnotI (theorem_8_8_typeI_to_source_public (G := G) hM hMF hTypeI))
    · exact Or.inl ⟨Or.inr (Or.inl hTypeII), hMs_eq⟩
    · exact False.elim
        (hnotIII (theorem_8_8_typeIII_to_source_public (G := G) hM hMF hTypeIII))
    · exact False.elim
        (hnotIV (theorem_8_8_typeIV_to_source_public (G := G) hM hMF hTypeIV))
    · exact False.elim
        (hnotV (theorem_8_8_typeV_to_source_public (G := G) hM hMF hTypeV))
  · rcases hIII with ⟨hnotI, hnotII, _hSrcIII, hnotIV, hnotV, hMs_eq⟩
    rcases hBG with hTypeI | hTypeII | hTypeIII | hTypeIV | hTypeV
    · exact False.elim
        (hnotI (theorem_8_8_typeI_to_source_public (G := G) hM hMF hTypeI))
    · exact False.elim
        (hnotII (theorem_8_8_typeII_to_source_public (G := G) hM hMF hTypeII))
    · exact Or.inr ⟨Or.inl hTypeIII, hMs_eq⟩
    · exact False.elim
        (hnotIV (theorem_8_8_typeIV_to_source_public (G := G) hM hMF hTypeIV))
    · exact False.elim
        (hnotV (theorem_8_8_typeV_to_source_public (G := G) hM hMF hTypeV))
  · rcases hIV with ⟨hnotI, hnotII, hnotIII, _hSrcIV, hnotV, hMs_eq⟩
    rcases hBG with hTypeI | hTypeII | hTypeIII | hTypeIV | hTypeV
    · exact False.elim
        (hnotI (theorem_8_8_typeI_to_source_public (G := G) hM hMF hTypeI))
    · exact False.elim
        (hnotII (theorem_8_8_typeII_to_source_public (G := G) hM hMF hTypeII))
    · exact False.elim
        (hnotIII (theorem_8_8_typeIII_to_source_public (G := G) hM hMF hTypeIII))
    · exact Or.inr ⟨Or.inr hTypeIV, hMs_eq⟩
    · exact False.elim
        (hnotV (theorem_8_8_typeV_to_source_public (G := G) hM hMF hTypeV))
  · rcases hV with ⟨hnotI, hnotII, hnotIII, hnotIV, _hSrcV, hMs_eq⟩
    rcases hBG with hTypeI | hTypeII | hTypeIII | hTypeIV | hTypeV
    · exact False.elim
        (hnotI (theorem_8_8_typeI_to_source_public (G := G) hM hMF hTypeI))
    · exact False.elim
        (hnotII (theorem_8_8_typeII_to_source_public (G := G) hM hMF hTypeII))
    · exact False.elim
        (hnotIII (theorem_8_8_typeIII_to_source_public (G := G) hM hMF hTypeIII))
    · exact False.elim
        (hnotIV (theorem_8_8_typeIV_to_source_public (G := G) hM hMF hTypeIV))
    · exact Or.inl ⟨Or.inr (Or.inr hTypeV), hMs_eq⟩

public theorem theorem_8_11_msChoiceSource_eq_msigma
    {G : Type u} [Group G] [Finite G] [IsMinCE G]
    {M MF Ms : Subgroup G}
    (hM : M ∈ section9MaximalSubgroups G)
    (hMF : section16MFSubgroup M MF)
    (hMs : msChoiceSource M MF Ms) :
    Ms = section10Msigma M := by
  exact theorem_8_11_msChoice_eq_msigma (G := G) hM hMF
    (theorem_8_11_msChoice_of_source (G := G) hM hMF hMs)


end CFSG.Section8
