/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/SE/Section11Lemma112.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section2.proposition_2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.II1Section4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Interfaces
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Lemma83
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Proposition84
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Proposition84Sylow
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma101
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.StrongEmbeddingIntersections
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.Basic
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
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.MinimalAxioms
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Ker
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Order
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.GroupWithZero.Basic
public import Mathlib.Algebra.GroupWithZero.TransferInstance
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.End
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Period
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.Fin
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Constructions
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
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SesquilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Star
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.MulChar.Lemmas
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
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Basic
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleModule.Rank
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# Section 11, Lemma 11.2

This module proves that the Lemma 10.1 subgroup `P` is maximal among the
`N_M(P)`-invariant subgroups of `V`.  The proof restricts the checked
Proposition 8.4 normalizer factor to `N_M(P)` and invokes the existing Sylow
transfer through its normal `2`-factor.
-/

noncomputable section

namespace CFSG.BenderSuzuki

open PFAppendixIII PFchapter1section1
open scoped Pointwise

universe u

public theorem lemma112_decompose_Y
    {X : Type u} [Group X]
    {V A P Y : Subgroup X}
    (hV : (V : Set X) = (A : Set X) * (P : Set X))
    (hPY : P ≤ Y) (hYV : Y ≤ V) :
    (Y : Set X) = ((Y ⊓ A : Subgroup X) : Set X) * (P : Set X) := by
  ext x
  constructor
  · intro hxY
    have hxV : x ∈ V := hYV hxY
    change x ∈ (V : Set X) at hxV
    rw [hV] at hxV
    rcases Set.mem_mul.mp hxV with ⟨a, haA, p, hpP, hap⟩
    have hpY : p ∈ Y := hPY hpP
    have haY : a ∈ Y := by
      have haEq : a = x * p⁻¹ := by
        rw [← hap]
        simp
      rw [haEq]
      exact Y.mul_mem hxY (Y.inv_mem hpY)
    exact Set.mem_mul.mpr ⟨a, ⟨haY, haA⟩, p, hpP, hap⟩
  · rintro ⟨a, ha, p, hp, rfl⟩
    exact Y.mul_mem ha.1 (hPY hp)

public theorem lemma112_restrict_normalizer_factor
    {X : Type u} [Group X]
    {M D P Y S : Subgroup X}
    (hDM : D ≤ M)
    (hPY : P ≤ Y)
    (hNnormY : normalizerIn M P ≤ Subgroup.normalizer (Y : Set X))
    (hS : Proposition84NormalizerFactor M D Y S) :
    S ≤ normalizerIn M P ∧
      (S.subgroupOf (normalizerIn M P)).Normal ∧
      ((normalizerIn M P : Subgroup X) : Set X) =
        (S : Set X) * (normalizerIn D P : Set X) := by
  let N : Subgroup X := normalizerIn M P
  let NY : Subgroup X := normalizerIn M Y
  let NDP : Subgroup X := normalizerIn D P
  have hNleNY : N ≤ NY := by
    intro x hx
    exact ⟨hx.1, hNnormY hx⟩
  have hScentralP : S ≤ Subgroup.centralizer (P : Set X) := by
    exact hS.le_centralizer.trans (Subgroup.centralizer_le hPY)
  have hSleN : S ≤ N := by
    intro x hx
    exact ⟨hS.le_M hx, centralizer_le_normalizer P (hScentralP hx)⟩
  have hNnormalS : N ≤ Subgroup.normalizer (S : Set X) := by
    have hNYnormalS : NY ≤ Subgroup.normalizer (S : Set X) :=
      (Subgroup.normal_subgroupOf_iff_le_normalizer hS.le_normalizerIn).mp
        hS.normal_in_normalizerIn
    exact hNleNY.trans hNYnormalS
  have hSnormalN : (S.subgroupOf N).Normal :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hSleN).mpr hNnormalS
  refine ⟨hSleN, hSnormalN, ?_⟩
  ext x
  constructor
  · intro hxN
    have hxNY : x ∈ NY := hNleNY hxN
    have hxy : x ∈ (S : Set X) * (normalizerIn D Y : Set X) := by
      have hxNY' : x ∈ (normalizerIn M Y : Set X) := hxNY
      change x ∈ ((M ⊓ Subgroup.normalizer (Y : Set X) : Subgroup X) : Set X) at hxNY'
      rw [hS.normalizerIn_eq_mul] at hxNY'
      simpa [normalizerIn] using hxNY'
    rcases Set.mem_mul.mp hxy with ⟨s, hsS, d, hdDY, hsd⟩
    have hsNormP : s ∈ Subgroup.normalizer (P : Set X) :=
      centralizer_le_normalizer P (hScentralP hsS)
    have hdNormP : d ∈ Subgroup.normalizer (P : Set X) := by
      have hdEq : d = s⁻¹ * x := by
        calc
          d = s⁻¹ * (s * d) := by simp
          _ = s⁻¹ * x := by rw [hsd]
      rw [hdEq]
      exact (Subgroup.normalizer (P : Set X)).mul_mem
        ((Subgroup.normalizer (P : Set X)).inv_mem hsNormP) hxN.2
    exact Set.mem_mul.mpr ⟨s, hsS, d, ⟨hdDY.1, hdNormP⟩, hsd⟩
  · rintro ⟨s, hsS, d, hdNDP, rfl⟩
    exact N.mul_mem (hSleN hsS) ⟨hDM hdNDP.1, hdNDP.2⟩

public theorem lemma_11_2
    {X : Type u} [Group X] [Finite X]
    {M W : Subgroup X} {t : X}
    (hM : IsStronglyEmbedded M)
    (_ht : IsInvolution t) (htM : t ∉ M)
    (d83 : Lemma83Data M t)
    (h84 : Proposition84Statement M t d83.u)
    (d : Lemma101Conclusion M W
      (M ⊓ rightConjugate M t)
      (W ⊓ (M ⊓ rightConjugate M t))
      (peterfalviV (M ⊓ rightConjugate M t) t) t) :
    ∀ Y : Subgroup X,
      d.choice.P ≤ Y →
      Y ≤ peterfalviV (M ⊓ rightConjugate M t) t →
      normalizerIn M d.choice.P ≤ Subgroup.normalizer (Y : Set X) →
      Y = d.choice.P := by
  classical
  let D : Subgroup X := M ⊓ rightConjugate M t
  let V : Subgroup X := peterfalviV D t
  let P : Subgroup X := d.choice.P
  let A : Subgroup X := d.choice.initial.A1
  let N : Subgroup X := normalizerIn M P
  intro Y hPY hYV hNnormY
  by_contra hYneP
  have hPYlt : P < Y := lt_of_le_of_ne hPY (Ne.symm hYneP)
  let B : Subgroup X := Y ⊓ A
  have hYprod : (Y : Set X) = (B : Set X) * (P : Set X) := by
    simpa [B, V, A, P] using
      lemma112_decompose_Y d.V_eq_mul hPY hYV
  have hBne : B ≠ ⊥ := by
    intro hBbot
    have hYP : Y = P := by
      apply SetLike.coe_injective
      simpa [hBbot] using hYprod
    exact hYneP hYP
  have hAV : A ≤ V := by
    dsimp [A, V]
    rw [d.choice.initial.A1_eq]
    exact inf_le_left
  have hYnormA : Y ≤ Subgroup.normalizer (A : Set X) := by
    exact hYV.trans
      ((Subgroup.normal_subgroupOf_iff_le_normalizer hAV).mp
        d.choice.initial.A1_normal_V)
  have hYnormB : Y ≤ Subgroup.normalizer (B : Set X) := by
    intro y hy
    exact Subgroup.inf_normalizer_le_normalizer_inf
      ⟨Subgroup.le_normalizer hy, hYnormA hy⟩
  have hBnormalY : (B.subgroupOf Y).Normal :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer inf_le_left).mpr hYnormB
  have hBA : B ≤ A := inf_le_right
  obtain ⟨j, hjI, hjCY0, hjne⟩ := d.choice.Y_nontrivial_centralizer
  have hjJ : j ∈ d.choice.initial.J := by
    change j ∈ (d.choice.initial.J : Set X)
    rw [d.choice.initial.J_eq_centralizer]
    exact ⟨hjI, hjCY0⟩
  have hjCB : j ∈ Subgroup.centralizer (B : Set X) := by
    rw [Subgroup.mem_centralizer_iff]
    intro b hbB
    have hbA : b ∈ A := hBA hbB
    change b ∈ d.choice.initial.A1 at hbA
    rw [d.choice.initial.A1_eq] at hbA
    exact (Subgroup.mem_centralizer_iff.mp hbA.2 j hjJ).symm
  have hIB : HasNontrivialPeterfalviNormalizer D t B :=
    ⟨j, by simpa [D] using hjI, centralizer_le_normalizer B hjCB, hjne⟩
  have hYVsource : Y ≤ D ⊓ Subgroup.centralizer ({t} : Set X) := by
    simpa [V, D, peterfalviV] using hYV
  obtain ⟨S, hS⟩ := h84.exists_factor_of_normal d83
    (by simpa [D] using hYVsource) hBne inf_le_left hBnormalY
    (by simpa [D] using hIB)
  have hNnormY' : normalizerIn M P ≤ Subgroup.normalizer (Y : Set X) := by
    simpa [P, N] using hNnormY
  obtain ⟨hSleN, hSnormalN, hNfactor⟩ :=
    lemma112_restrict_normalizer_factor (M := M) (D := D)
      (P := P) (Y := Y) (S := S) inf_le_left hPY hNnormY' hS
  have hDodd : Odd (Nat.card D) := by
    simpa [D] using hM.inf_rightConjugate_card_odd htM
  have hPD : P ≤ D := by
    exact d.choice.P_le_V.trans (show V ≤ D from inf_le_left)
  have hpodd : Odd d.choice.p := by
    apply hDodd.of_dvd_nat
    rw [← d.P_card]
    exact Subgroup.card_dvd_of_le hPD
  let : Fact d.choice.p.Prime := ⟨d.choice.p_prime⟩
  obtain ⟨PD, hPDmap⟩ := d.P_sylow_D
  obtain ⟨PM, hPMmap⟩ := exists_sylow_of_two_factor
    hpodd (show D ≤ M from inf_le_left) hPD hDodd
    (by simpa [P, N] using hSleN) hS.isPGroup_two
    (by simpa [P, N] using hSnormalN)
    (by simpa [P, N] using hNfactor) PD hPDmap.symm
  have hPsylM : theorem4bIsSylowSubgroupOf d.choice.p P M :=
    ⟨PM, hPMmap.symm⟩
  have hPcomm : P ≤ Subgroup.centralizer (P : Set X) := by
    let : IsMulCommutative P :=
      (isCyclic_of_prime_card (by simpa [P] using d.P_card)).isMulCommutative
    intro x hx
    rw [Subgroup.mem_centralizer_iff]
    intro y hy
    exact congrArg Subtype.val
      ((IsMulCommutative.is_comm (M := P)).comm
        (⟨x, hx⟩ : P) (⟨y, hy⟩ : P)).symm
  have hNDPcentral : normalizerIn D P ≤
      Subgroup.centralizer (P : Set X) := by
    rw [d.normalizer_factorization.1]
    exact sup_le inf_le_right hPcomm
  have hScentralP : S ≤ Subgroup.centralizer (P : Set X) :=
    hS.le_centralizer.trans (Subgroup.centralizer_le hPY)
  have hNcentral : N ≤ Subgroup.centralizer (P : Set X) := by
    intro x hxN
    have hxProd : x ∈ (S : Set X) * (normalizerIn D P : Set X) := by
      rw [← hNfactor]
      simpa [N] using hxN
    rcases Set.mem_mul.mp hxProd with ⟨s, hs, q, hq, hsq⟩
    rw [← hsq]
    exact (Subgroup.centralizer (P : Set X)).mul_mem
      (hScentralP hs) (hNDPcentral hq)
  have hNeqC : N = M ⊓ Subgroup.centralizer (P : Set X) := by
    apply le_antisymm
    · intro x hx
      exact ⟨hx.1, hNcentral hx⟩
    · intro x hx
      exact ⟨hx.1, centralizer_le_normalizer P hx.2⟩
  have hgrowth := d.normalizer_growth_if_sylow_M hPsylM
  change M ⊓ Subgroup.centralizer (P : Set X) < N at hgrowth
  rw [← hNeqC] at hgrowth
  exact (lt_irrefl N) hgrowth

end CFSG.BenderSuzuki
