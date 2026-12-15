/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/SE/Section10Lemma106.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Proposition84
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma101
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma103
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma104
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CoprimeHall
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Existence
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
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ClassFunction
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
# Section 10, Lemma 10.6

This file freezes the source prime set and subgroup notation for Lemma 10.6,
and supplies the group-theoretic complement-extension glue used by its final
assembly.
-/

noncomputable section

namespace CFSG.BenderSuzuki

open PFchapter1section1
open scoped Pointwise commutatorElement

universe u

/-- The set of primes `pi` from source Lemma 10.6. -/
@[expose] public def lemma106Pi
    {X : Type u} [Group X] [Finite X]
    {M W D E V : Subgroup X} {t : X}
    (d : Lemma101Conclusion M W D E V t) : Set Nat.Primes :=
  {r | r.val ∣ Nat.card D ∧ r.val ≠ d.choice.p ∧
    ¬ r.val ∣ Nat.card (Subgroup.closure (peterfalviKSet D t))}

/-- The source subgroup `H = K[A,P]` from Lemma 10.6. -/
@[expose] public def lemma106H
    {X : Type u} [Group X] [Finite X]
    {M W D E V : Subgroup X} {t : X}
    (d : Lemma101Conclusion M W D E V t) : Subgroup X :=
  Subgroup.closure (peterfalviKSet D t) ⊔
    ⁅d.choice.initial.A1, d.choice.P⁆

/-- The conclusions of source Lemma 10.6. -/
public structure Lemma106Conclusion
    {X : Type u} [Group X] [Finite X]
    (M W D E V : Subgroup X) (t : X)
    (d : Lemma101Conclusion M W D E V t) : Prop where
  C_hall_D :
    IsHallSubgroup (lemma106Pi d) ((lemma104C d).subgroupOf D)
  centralizer_kernel_sup_A1 :
    subgroupCentralizerIn
        (Subgroup.closure (peterfalviKSet D t) ⊔ d.choice.initial.A1)
        d.choice.P =
      lemma104C d
  normal_complement :
    IsNormalComplementIn D (lemma104C d)
      (lemma106H d ⊔ d.choice.P)
  kernel_commutator_inf_V :
    lemma106H d ⊓ V = ⁅d.choice.initial.A1, d.choice.P⁆

/-- The normalizer factorization `N_D(P)=CP`, together with `N cap P=1`,
identifies the centralizer of `P` in `N` with `C`. -/
public theorem lemma106_subgroupCentralizerIn_eq_of_normalizer_factorization
    {X : Type*} [Group X]
    {D N C P : Subgroup X}
    (hNleD : N ≤ D) (hCleN : C ≤ N)
    (hNdisjP : Disjoint N P)
    (hfactor : (normalizerIn D P : Set X) =
      (C : Set X) * (P : Set X))
    (hCcentralP : C ≤ Subgroup.centralizer (P : Set X)) :
    subgroupCentralizerIn N P = C := by
  apply le_antisymm
  · intro x hx
    have hxnorm : x ∈ normalizerIn D P :=
      ⟨hNleD hx.1, centralizer_le_normalizer P hx.2⟩
    have hxfactor : x ∈ (C : Set X) * (P : Set X) := by
      rw [← hfactor]
      exact hxnorm
    rcases Set.mem_mul.mp hxfactor with ⟨c, hc, p, hp, hcp⟩
    have hpN : p ∈ N := by
      have hpEq : p = c⁻¹ * x := by
        calc
          p = c⁻¹ * (c * p) := by simp
          _ = c⁻¹ * x := by rw [hcp]
      rw [hpEq]
      exact N.mul_mem (N.inv_mem (hCleN hc)) hx.1
    have hpone : p = 1 :=
      (Subgroup.disjoint_def.mp hNdisjP (x := p)) hpN hp
    have hcx : c = x := by simpa [hpone] using hcp
    simpa [← hcx] using hc
  · intro x hx
    exact ⟨hCleN hx, hCcentralP hx⟩

/-- A normal complement `H` to `C` in `N` extends to the normal complement
`HP` in `D=N P` when `P` normalizes `H`, centralizes `C`, and is disjoint
from `N`. -/
public theorem lemma106_extend_normal_complement
    {X : Type*} [Group X]
    {D N C P H : Subgroup X}
    (hNleD : N ≤ D) (hPleD : P ≤ D)
    (hC : C ≤ N) (hH : H ≤ N)
    (hNsupP : N ⊔ P = D)
    (hPnormH : P ≤ Subgroup.normalizer (H : Set X))
    (hHnormalN : (H.subgroupOf N).Normal)
    (hCcentralP : C ≤ Subgroup.centralizer (P : Set X))
    (hcomp : IsNormalComplementIn N C H)
    (hNdisjP : Disjoint N P) :
    IsNormalComplementIn D C (H ⊔ P) := by
  let Q : Subgroup X := H ⊔ P
  have hQleD : Q ≤ D := sup_le (hH.trans hNleD) hPleD
  have hCnormalH : C ≤ Subgroup.normalizer (H : Set X) := by
    intro c hc
    exact (Subgroup.normal_subgroupOf_iff_le_normalizer hH).mp hHnormalN
      (hC hc)
  have hCnormalQ : C ≤ Subgroup.normalizer (Q : Set X) := by
    intro c hc
    apply mem_normalizer_sup_of_mem_normalizers
    · exact hCnormalH hc
    · exact centralizer_le_normalizer P (hCcentralP hc)
  have hDsupC : Q ⊔ C = D := by
    calc
      Q ⊔ C = (H ⊔ C) ⊔ P := by
        simp [Q, sup_left_comm, sup_comm]
      _ = N ⊔ P := by rw [hcomp.sup_eq]
      _ = D := hNsupP
  have hQnormalD : (Q.subgroupOf D).Normal := by
    apply (Subgroup.normal_subgroupOf_iff_le_normalizer hQleD).mpr
    rw [← hDsupC]
    exact sup_le Subgroup.le_normalizer hCnormalQ
  have hdisjQ : Disjoint Q C := by
    rw [Subgroup.disjoint_def]
    intro x hxQ hxC
    have hxQ' : x ∈ (H : Set X) * (P : Set X) := by
      rw [← Subgroup.coe_mul_of_right_le_normalizer_left H P hPnormH]
      exact hxQ
    rcases Set.mem_mul.mp hxQ' with ⟨h, hh, p, hp, hhp⟩
    have hpN : p ∈ N := by
      have hpEq : p = h⁻¹ * x := by
        calc
          p = h⁻¹ * (h * p) := by simp
          _ = h⁻¹ * x := by rw [hhp]
      rw [hpEq]
      exact N.mul_mem (N.inv_mem (hH hh)) (hC hxC)
    have hpone : (p : X) = 1 :=
      Subgroup.disjoint_def.mp hNdisjP hpN hp
    have hxeq : (h : X) = x := by simpa [hpone] using hhp
    have hhC : (h : X) ∈ C := by rw [hxeq]; exact hxC
    calc
      x = h := hxeq.symm
      _ = 1 :=
        (Subgroup.disjoint_def.mp hcomp.disjoint_D (x := h)) hh hhC
  exact {
    le_M := hQleD
    normal_in_M := hQnormalD
    sup_eq := hDsupC
    disjoint_D := hdisjQ }

/-- If the fixed-point subgroup for a coprime action is a Hall `pi`-subgroup,
then the action commutator is an invariant normal Hall `pi'`-complement.
This is the checked coprime-action content of source `(10F)`. -/
public theorem lemma106_hall_complement_action
    {G A : Type*} [Group G] [Finite G] [Group A] [Finite A]
    [MulDistribMulAction A G]
    (hsolv : Group.IsSolvable G)
    (hcop : Nat.Coprime (Nat.card A) (Nat.card G))
    (pi : Set Nat.Primes) (C : Subgroup G)
    (hHallC : IsHallSubgroup pi C)
    (hCfix : fixedPointSubgroup A G = C) :
    ∃ S : Subgroup G,
      IsHallSubgroup {p | p ∉ pi} S ∧
      IsInvariant A G S ∧
      S.IsComplement' C ∧
      S.Normal ∧
      commutatorAction (A := A) (G := G) = S := by
  classical
  let : Group.IsSolvable G := hsolv
  obtain ⟨S, hHallS, hSinv⟩ :=
    exists_isHallSubgroup_isInvariant (G := G) (A := A) hsolv hcop
      {p | p ∉ pi}
  have hcopCards : Nat.Coprime (Nat.card S) (Nat.card C) := by
    refine Nat.coprime_of_dvd ?_
    intro q hqprime hqS hqC
    let q' : Nat.Primes := ⟨q, hqprime⟩
    have hqnot : q' ∉ pi :=
      hHallS.p_in_pi_of_p_dvd_card q' hqS
    have hqyes : q' ∈ pi := hHallC.p_in_pi_of_p_dvd_card q' hqC
    exact hqnot hqyes
  have hcopIndices : Nat.Coprime S.index C.index := by
    refine Nat.coprime_of_dvd ?_
    intro q hqprime hqS hqC
    let q' : Nat.Primes := ⟨q, hqprime⟩
    have hqmem : q' ∈ pi := by
      have hqnot : q' ∉ {p : Nat.Primes | p ∉ pi} :=
        hHallS.p_in_pi_of_p_dvd_index q' hqS
      exact by_contra fun hn => hqnot hn
    have hqnotmem : q' ∉ pi :=
      hHallC.p_in_pi_of_p_dvd_index q' hqC
    exact hqnotmem hqmem
  have hcardS_dvd_Cindex : Nat.card S ∣ C.index := by
    have hdiv : Nat.card S ∣ C.index * Nat.card C := by
      simpa [Subgroup.index_mul_card] using
        (Subgroup.card_subgroup_dvd_card S)
    exact hcopCards.dvd_of_dvd_mul_right hdiv
  have hCindex_dvd_Scard : C.index ∣ Nat.card S := by
    have hdiv : C.index ∣ Nat.card S * S.index := by
      simpa [Subgroup.card_mul_index] using
        (Subgroup.index_dvd_card (H := C))
    exact hcopIndices.symm.dvd_of_dvd_mul_right hdiv
  have hcardS_eq_Cindex : Nat.card S = C.index :=
    Nat.dvd_antisymm hcardS_dvd_Cindex hCindex_dvd_Scard
  have hcard_mul : Nat.card S * Nat.card C = Nat.card G := by
    calc
      Nat.card S * Nat.card C = C.index * Nat.card C := by
        rw [hcardS_eq_Cindex]
      _ = Nat.card G := Subgroup.index_mul_card (H := C)
  have hcompSC : S.IsComplement' C :=
    Subgroup.isComplement'_of_coprime hcard_mul hcopCards
  have hCfixS : fixedPointSubgroup A S = ⊥ := by
    have hCfixSmap :
        (fixedPointSubgroup A S).map S.subtype =
          S ⊓ fixedPointSubgroup A G := by
      simpa using fixedPointSubgroup_map_subtype_eq_inf S
    have hInf : S ⊓ fixedPointSubgroup A G = ⊥ := by
      rw [hCfix, ← hcompSC.disjoint.eq_bot]
    apply (Subgroup.map_subtype_inj (H := S)).mp
    calc
      (fixedPointSubgroup A S).map S.subtype =
          S ⊓ fixedPointSubgroup A G := hCfixSmap
      _ = ⊥ := hInf
      _ = (⊥ : Subgroup S).map S.subtype := by simp
  have hcopS : Nat.Coprime (Nat.card A) (Nat.card S) :=
    Nat.Coprime.of_dvd_right (Subgroup.card_subgroup_dvd_card S) hcop
  let : IsInvariant A G S := hSinv
  have hsupS :
      fixedPointSubgroup A S ⊔ commutatorAction (A := A) (G := S) = ⊤ :=
    fixedPointSubgroup_sup_commutatorAction_eq_top_of_solvable_coprime
      (by infer_instance : Group.IsSolvable S) hcopS
  have hcommS : commutatorAction (A := A) (G := S) = ⊤ := by
    rw [hCfixS] at hsupS
    simpa using hsupS
  have hcomm_le_S : commutatorAction (A := A) (G := G) ≤ S := by
    rw [commutatorAction_eq_closure (G := G) (A := A)]
    refine (Subgroup.closure_le (K := S)).2 ?_
    intro x hx
    rcases hx with ⟨a, g, rfl⟩
    rcases (hcompSC.symm.existsUnique g).exists with
      ⟨⟨⟨c, hc⟩, ⟨s, hs⟩⟩, hcs⟩
    have hcfixed : a • c = c := by
      exact (FixedPoints.mem_subgroup (M := A) (a := (c : G))).1
        (by simpa [hCfix] using hc) a
    have hscS : s⁻¹ * (a • s) ∈ S := by
      have has : a • (s : G) ∈ S := (hSinv.invariant a s).1 hs
      exact S.mul_mem (S.inv_mem hs) has
    rw [← hcs]
    simpa [smul_mul', hcfixed, mul_assoc] using hscS
  have hcomm_ge_S : S ≤ commutatorAction (A := A) (G := G) := by
    have hmap_le :
        (commutatorAction (A := A) (G := S)).map S.subtype ≤
          commutatorAction (A := A) (G := G) := by
      rw [commutatorAction_eq_closure (G := S) (A := A),
        MonoidHom.map_closure]
      refine (Subgroup.closure_le
        (K := commutatorAction (A := A) (G := G))).2 ?_
      rintro _ ⟨x, hx, rfl⟩
      rcases hx with ⟨a, g, rfl⟩
      rw [commutatorAction_eq_closure (G := G) (A := A)]
      refine Subgroup.subset_closure ?_
      exact ⟨a, (g : G), by rfl⟩
    have htopmap :
        (commutatorAction (A := A) (G := S)).map S.subtype = S := by
      rw [hcommS]
      ext x
      simp
    rw [← htopmap]
    exact hmap_le
  have hcommEq : commutatorAction (A := A) (G := G) = S :=
    le_antisymm hcomm_le_S hcomm_ge_S
  have hSnormal : S.Normal := by
    rw [← hcommEq]
    exact commutatorAction_normal
  exact ⟨S, hHallS, hSinv, hcompSC, hSnormal, hcommEq⟩

/-- Map a normal complement in the subtype group `N` back to the ambient
group, retaining the `IsNormalComplementIn` packaging used in Sections
9--11. -/
public theorem lemma106_map_normal_complement
    {X : Type*} [Group X] {N C : Subgroup X}
    (hC : C ≤ N) (S : Subgroup N)
    (hSnormal : S.Normal)
    (hcomp : S.IsComplement' (C.subgroupOf N)) :
    IsNormalComplementIn N C (S.map N.subtype) := by
  let H : Subgroup X := S.map N.subtype
  have hHle : H ≤ N := Subgroup.map_subtype_le S
  have hHsub : H.subgroupOf N = S := by
    apply (Subgroup.map_subtype_inj (H := N)).mp
    calc
      (H.subgroupOf N).map N.subtype = H := by
        rw [Subgroup.subgroupOf_map_subtype, inf_eq_left.mpr hHle]
      _ = S.map N.subtype := rfl
  have hHnormal : (H.subgroupOf N).Normal := by
    rw [hHsub]
    exact hSnormal
  have hsup : H ⊔ C = N := by
    calc
      H ⊔ C = (S ⊔ C.subgroupOf N).map N.subtype := by
        rw [Subgroup.map_sup]
        simp [H, hC]
      _ = (⊤ : Subgroup N).map N.subtype := by rw [hcomp.sup_eq_top]
      _ = N := by
        ext x
        simp
  have hdisj : Disjoint H C := by
    rw [Subgroup.disjoint_def]
    intro x hxH hxC
    rcases Subgroup.mem_map.mp hxH with ⟨s, hs, rfl⟩
    have hsC : s ∈ C.subgroupOf N := hxC
    exact congrArg Subtype.val
      (Subgroup.disjoint_def.mp hcomp.disjoint hs hsC)
  exact {
    le_M := hHle
    normal_in_M := hHnormal
    sup_eq := hsup
    disjoint_D := hdisj }

/-- A Hall subgroup remains Hall after restricting the ambient group from
`D` to an intermediate subgroup `N`. -/
public theorem lemma106_hall_subgroupOf_between
    {X : Type*} [Group X]
    {C N D : Subgroup X} {pi : Set Nat.Primes}
    (hCN : C ≤ N) (hND : N ≤ D)
    (hHallD : IsHallSubgroup pi (C.subgroupOf D)) :
    IsHallSubgroup pi (C.subgroupOf N) := by
  let ND : Subgroup D := N.subgroupOf D
  have hCD : C ≤ D := hCN.trans hND
  have hCsub_le_Nsub : C.subgroupOf D ≤ ND := by
    intro x hx
    exact hCN hx
  refine isHallSubgroup_of (G := N) (π := pi) (H := C.subgroupOf N) ?_ ?_
  · intro p hp
    apply hHallD.p_in_pi_of_p_dvd_card p
    simpa [natCard_subgroupOf_eq C N hCN,
      natCard_subgroupOf_eq C D hCD] using hp
  · intro p hpπ hpidx
    have hrel_eq :
        (C.subgroupOf N).index = (C.subgroupOf D).relIndex ND := by
      have hsub :=
        Subgroup.relIndex_subgroupOf (H := C) (K := N) (L := D) hND
      simpa [ND, Subgroup.relIndex] using hsub.symm
    have hidx_dvd : (C.subgroupOf N).index ∣ (C.subgroupOf D).index := by
      have hrel_dvd :
          (C.subgroupOf D).relIndex ND ∣ (C.subgroupOf D).index :=
        Subgroup.relIndex_dvd_index_of_le hCsub_le_Nsub
      simpa [hrel_eq] using hrel_dvd
    exact (hHallD.p_in_pi_of_p_dvd_index p (hpidx.trans hidx_dvd)) hpπ

/-- The source commutator calculation
`[K A, P] = K [A, P]` when `P` normalizes `K` and `[K, P] = K`. -/
public theorem lemma106_commutator_sup_eq
    {X : Type*} [Group X] {K A P : Subgroup X}
    (hAnormK : A ≤ Subgroup.normalizer (K : Set X))
    (hPnormK : P ≤ Subgroup.normalizer (K : Set X))
    (hKcomm : ⁅K, P⁆ = K) :
    ⁅K ⊔ A, P⁆ = K ⊔ ⁅A, P⁆ := by
  apply le_antisymm
  · rw [Subgroup.commutator_le]
    intro x hx p hp
    have hxprod : x ∈ (K : Set X) * (A : Set X) := by
      rw [← Subgroup.coe_mul_of_right_le_normalizer_left K A hAnormK]
      exact hx
    rcases Set.mem_mul.mp hxprod with ⟨k, hk, a, ha, hka⟩
    have hAP : ⁅a, p⁆ ∈ ⁅A, P⁆ :=
      Subgroup.commutator_mem_commutator ha hp
    have hKP : ⁅k, p⁆ ∈ K := by
      have hconj : p * k⁻¹ * p⁻¹ ∈ K :=
        (Subgroup.mem_normalizer_iff.mp (hPnormK hp) k⁻¹).1
          (K.inv_mem hk)
      simpa [commutatorElement_def, mul_assoc] using K.mul_mem hk hconj
    have hkH : k ∈ K ⊔ ⁅A, P⁆ :=
      (show K ≤ K ⊔ ⁅A, P⁆ from le_sup_left) hk
    have hAPH : ⁅a, p⁆ ∈ K ⊔ ⁅A, P⁆ :=
      (show ⁅A, P⁆ ≤ K ⊔ ⁅A, P⁆ from le_sup_right) hAP
    have hkinvH : k⁻¹ ∈ K ⊔ ⁅A, P⁆ :=
      (show K ≤ K ⊔ ⁅A, P⁆ from le_sup_left) (K.inv_mem hk)
    have hKPH : ⁅k, p⁆ ∈ K ⊔ ⁅A, P⁆ :=
      (show K ≤ K ⊔ ⁅A, P⁆ from le_sup_left) hKP
    have hfirst : k * ⁅a, p⁆ ∈ K ⊔ ⁅A, P⁆ :=
      (K ⊔ ⁅A, P⁆).mul_mem hkH hAPH
    have hsecond : k * ⁅a, p⁆ * k⁻¹ ∈ K ⊔ ⁅A, P⁆ :=
      (K ⊔ ⁅A, P⁆).mul_mem hfirst hkinvH
    rw [← hka, commutator_mul_left]
    exact (K ⊔ ⁅A, P⁆).mul_mem hsecond hKPH
  · have hKcomm_le : ⁅K, P⁆ ≤ ⁅K ⊔ A, P⁆ :=
      Subgroup.commutator_mono
        (show K ≤ K ⊔ A from le_sup_left)
        (show P ≤ P from le_rfl)
    have hKle : K ≤ ⁅K ⊔ A, P⁆ := by
      calc
        K = ⁅K, P⁆ := hKcomm.symm
        _ ≤ ⁅K ⊔ A, P⁆ := hKcomm_le
    have hAle : ⁅A, P⁆ ≤ ⁅K ⊔ A, P⁆ :=
      Subgroup.commutator_mono
        (show A ≤ K ⊔ A from le_sup_right)
        (show P ≤ P from le_rfl)
    exact sup_le hKle hAle

/-- A solvable coprime action with trivial fixed subgroup makes the whole
acted-on subgroup equal to its action commutator. -/
public theorem lemma106_eq_commutator_of_coprime_fixedPointFree
    {X : Type*} [Group X] [Finite X]
    (R P : Subgroup X)
    (hPnormR : P ≤ Subgroup.normalizer (R : Set X))
    (hsolvR : Group.IsSolvable R)
    (hcop : Nat.Coprime (Nat.card P) (Nat.card R))
    (hcentral : subgroupCentralizerIn R P = ⊥) :
    R = ⁅R, P⁆ := by
  let : Subgroup.Normalizes P R := ⟨hPnormR⟩
  let Cfix : Subgroup R := fixedPointSubgroup P R
  let Ccomm : Subgroup R := commutatorAction (A := P) (G := R)
  have hfix : Cfix = ⊥ := by
    simpa [Cfix, hcentral] using
      fixedPointSubgroup_subgroup_conj_eq_subgroupCentralizerIn
        R P hPnormR
  have hsup : Cfix ⊔ Ccomm = ⊤ :=
    fixedPointSubgroup_sup_commutatorAction_eq_top_of_solvable_coprime
      hsolvR hcop
  have hcomm : Ccomm = ⊤ := by
    rw [hfix] at hsup
    simpa [Ccomm] using hsup
  have hmap : Ccomm.map R.subtype = ⁅R, P⁆ :=
    commutatorAction_subgroup_conj_map_eq_commutator R P hPnormR
  calc
    R = (⊤ : Subgroup R).map R.subtype := by
      ext x
      simp
    _ = Ccomm.map R.subtype := by rw [hcomm]
    _ = ⁅R, P⁆ := hmap

/-- If `V = A P`, `P` normalizes `A`, and `P` is abelian, then
`[V,P]=[A,P]`. -/
public theorem lemma106_commutator_sup_right_eq
    {X : Type*} [Group X]
    {A P V : Subgroup X}
    (hVeq : V = A ⊔ P)
    (hPnormA : P ≤ Subgroup.normalizer (A : Set X))
    (hPcomm : P ≤ Subgroup.centralizer (P : Set X)) :
    ⁅V, P⁆ = ⁅A, P⁆ := by
  apply le_antisymm
  · rw [Subgroup.commutator_le]
    intro x hx p hp
    have hxprod : x ∈ (A : Set X) * (P : Set X) := by
      rw [← Subgroup.coe_mul_of_right_le_normalizer_left A P hPnormA]
      rw [← hVeq]
      exact hx
    rcases Set.mem_mul.mp hxprod with ⟨a, ha, s, hs, has⟩
    rw [← has, commutator_mul_left]
    have hsp : ⁅s, p⁆ = 1 := by
      have hps : p * s = s * p :=
        Subgroup.mem_centralizer_iff.mp (hPcomm hs) p hp
      exact commutatorElement_eq_one_iff_commute.mpr hps.symm
    simp [hsp]
    exact Subgroup.commutator_mem_commutator ha hp
  · exact Subgroup.commutator_mono
      (by rw [hVeq]; exact le_sup_left) le_rfl

end CFSG.BenderSuzuki
