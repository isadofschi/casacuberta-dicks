/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section4/SecondCaseLinearOmegaConjugation.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CriticalSubgroupLemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_11
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem3_2
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.S4SubgroupClassification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.PSubgroupInfNormalNilpotentLePCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseLinearEquationEightDefs
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.Algebra.Defs
public import Mathlib.Algebra.Algebra.Equiv
public import Mathlib.Algebra.Algebra.Hom
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.IsField
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.End
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Commute.Units
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Equiv.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Hom.Defs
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
public import Mathlib.Algebra.Group.Units.Equiv
public import Mathlib.Algebra.Module.Defs
public import Mathlib.Algebra.Module.Equiv.Defs
public import Mathlib.Algebra.Module.LinearMap.Basic
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.Submodule.Basic
public import Mathlib.Algebra.Module.Submodule.Lattice
public import Mathlib.Algebra.Module.Submodule.Range
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.Degree.IsMonicOfDegree
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.QuadraticAlgebra.Basic
public import Mathlib.Algebra.Ring.Defs
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.MeanInequalities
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
public import Mathlib.Data.Set.Finite.Lemmas
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Galois.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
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
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.Support
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dimension.FreeAndStrongRankCondition
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Pi
public import Mathlib.LinearAlgebra.Projection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.LegendreSymbol.QuadraticChar.Basic
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Disjoint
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
public import Mathlib.RingTheory.AdjoinRoot
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.PrincipalIdealDomain
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG
open scoped Pointwise commutatorElement
noncomputable section
namespace CFSG.GorensteinWalter
universe u
variable {G : Type u} [Group G] [Finite G]
variable (c : CentralizerSetup G) (w : SecondCaseWitness c)
variable (d : SecondCaseComponentData w)
variable (od : SecondCaseLinearOmegaData c w d)

private theorem F_le_FU : od.F ≤ c.FU := by
  intro f hf
  rw [od.F_fixed] at hf
  exact hf.1.1

private theorem K0_le_K : od.K0 ≤ od.K := by
  rw [od.K0_eq]
  exact inf_le_right

private theorem K0_le_M : od.K0 ≤ w.M := by
  intro x hx
  have hxK : x ∈ od.K := K0_le_K c w d od hx
  have hxI : x ∈ invertedElements (c.U ⊓ w.M) (od.s : G) := by
    rw [← od.K_inverted]
    exact hxK
  exact hxI.1.2

private theorem K0_sup_F_comm : ⁅od.K0, od.F⁆ = ⊥ := by
  apply le_bot_iff.mp
  rw [Subgroup.commutator_le]
  intro k hk f hf
  have hkE : (k : G) ∈ d.E := od.K_le_E (K0_le_K c w d od hk)
  have hcent : (f : G) ∈ Subgroup.centralizer (d.E : Set G) := od.F_centralizes_E hf
  have hcomm : (f : G) * (k : G) = (k : G) * (f : G) :=
    (Subgroup.mem_centralizer_iff.mp hcent (k : G) hkE).symm
  rw [commutatorElement_def, ← hcomm]
  exact Subgroup.mem_bot.mpr (by group)
 
private theorem F_order_p_eq_P :
    {x : G | x ∈ od.F ∧ x ^ od.p = 1} = (od.P : Set G) := by
  classical
  let S : Set G := {x : G | x ∈ od.F ∧ x ^ od.p = 1}
  let : Fintype (↥od.F) := Fintype.ofFinite (↥od.F)
  let : IsCyclic (↥od.F) := od.F_cyclic
  have hp_pos : 0 < od.p := od.hp_prime.pos
  have hPsubS : (od.P : Set G) ⊆ S := by
    intro x hx
    exact ⟨od.P_le_F hx,
      (orderOf_dvd_iff_pow_eq_one (x := x) (n := od.p)).mp (by
        simpa [od.P_card] using (Subgroup.orderOf_dvd_natCard od.P hx))⟩
  have hScard : Nat.card {x : G // x ∈ S} = od.p := by
    apply le_antisymm
    · let e : {x : G // x ∈ S} ≃ {a : (↥od.F) // a ^ od.p = 1} :=
        { toFun := fun x => ⟨⟨x.1, x.2.1⟩, by
            apply Subtype.ext
            simpa using x.2.2⟩
          invFun := fun a => ⟨(a.1 : G), ⟨a.1.2, by
            exact congrArg Subtype.val a.2⟩⟩
          left_inv := by intro x; rfl
          right_inv := by intro a; rfl }
      calc
        Nat.card {x : G // x ∈ S} = Nat.card {a : (↥od.F) // a ^ od.p = 1} := Nat.card_congr e
        _ = Fintype.card {a : (↥od.F) // a ^ od.p = 1} := by rw [Nat.card_eq_fintype_card]
        _ ≤ od.p := by
          simpa [Fintype.card_subtype] using
            (IsCyclic.card_pow_eq_one_le (α := (↥od.F)) (n := od.p) hp_pos)
    · have hle : Nat.card od.P ≤ Nat.card {x : G // x ∈ S} :=
        Nat.card_le_card_of_injective (fun x : od.P => ⟨(x : G), hPsubS x.2⟩) (by
          intro a b h
          simpa using congrArg Subtype.val h)
      simpa [od.P_card] using hle
  have hcard : Nat.card {x : G // x ∈ S} ≤ Nat.card {x : G // x ∈ (od.P : Set G)} := by
    exact le_of_eq (by
      change Nat.card {x : G // x ∈ S} = Nat.card (↥od.P)
      rw [hScard, od.P_card])
  let : Fintype (↥od.P) := Fintype.ofFinite (↥od.P)
  exact (Set.eq_of_subset_of_card_le hPsubS (by
    rw [← Nat.card_eq_fintype_card, ← Nat.card_eq_fintype_card]
    exact hcard)).symm

private theorem K0_order_p_eq_P0 :
    {x : G | x ∈ od.K0 ∧ x ^ od.p = 1} = (od.P0 : Set G) := by
  classical
  let S : Set G := {x : G | x ∈ od.K0 ∧ x ^ od.p = 1}
  let : Fintype (↥od.K0) := Fintype.ofFinite (↥od.K0)
  let : IsCyclic (↥od.K) := od.K_cyclic
  let : IsCyclic (↥od.K0) := Subgroup.isCyclic_of_le (K0_le_K c w d od)
  have hp_pos : 0 < od.p := od.hp_prime.pos
  have hP0subS : (od.P0 : Set G) ⊆ S := by
    intro x hx
    exact ⟨od.P0_le_K0 hx,
      (orderOf_dvd_iff_pow_eq_one (x := x) (n := od.p)).mp (by
        simpa [od.P0_card] using (Subgroup.orderOf_dvd_natCard od.P0 hx))⟩
  have hScard : Nat.card {x : G // x ∈ S} = od.p := by
    apply le_antisymm
    · let e : {x : G // x ∈ S} ≃ {a : (↥od.K0) // a ^ od.p = 1} :=
        { toFun := fun x => ⟨⟨x.1, x.2.1⟩, by
            apply Subtype.ext
            simpa using x.2.2⟩
          invFun := fun a => ⟨(a.1 : G), ⟨a.1.2, by
            exact congrArg Subtype.val a.2⟩⟩
          left_inv := by intro x; rfl
          right_inv := by intro a; rfl }
      calc
        Nat.card {x : G // x ∈ S} = Nat.card {a : (↥od.K0) // a ^ od.p = 1} := Nat.card_congr e
        _ = Fintype.card {a : (↥od.K0) // a ^ od.p = 1} := by rw [Nat.card_eq_fintype_card]
        _ ≤ od.p := by
          simpa [Fintype.card_subtype] using
            (IsCyclic.card_pow_eq_one_le (α := (↥od.K0)) (n := od.p) hp_pos)
    · have hle : Nat.card od.P0 ≤ Nat.card {x : G // x ∈ S} :=
        Nat.card_le_card_of_injective (fun x : od.P0 => ⟨(x : G), hP0subS x.2⟩) (by
          intro a b h
          simpa using congrArg Subtype.val h)
      simpa [od.P0_card] using hle
  have hcard : Nat.card {x : G // x ∈ S} ≤ Nat.card {x : G // x ∈ (od.P0 : Set G)} := by
    exact le_of_eq (by
      change Nat.card {x : G // x ∈ S} = Nat.card (↥od.P0)
      rw [hScard, od.P0_card])
  let : Fintype (↥od.P0) := Fintype.ofFinite (↥od.P0)
  exact (Set.eq_of_subset_of_card_le hP0subS (by
    rw [← Nat.card_eq_fintype_card, ← Nat.card_eq_fintype_card]
    exact hcard)).symm

private theorem pow_one_of_sup_le_A :
    ∀ x : G, x ∈ od.K0 ⊔ od.F → x ^ od.p = 1 → x ∈ od.A := by
  intro x hx hxp
  have hcentF : od.F ≤ Subgroup.centralizer (od.K0 : Set G) := by
    intro f hf
    rw [Subgroup.mem_centralizer_iff]
    intro k hk
    exact (Subgroup.mem_centralizer_iff.mp (od.F_centralizes_E hf))
      (k : G) (od.K_le_E (K0_le_K c w d od hk))
  have hF_norm_K0 : od.F ≤ Subgroup.normalizer (od.K0 : Set G) := by
    intro f hf
    exact Subgroup.centralizer_le_normalizer (od.K0 : Set G) (hcentF hf)
  have hx' : x ∈ (od.K0 : Set G) * (od.F : Set G) := by
    rw [← Subgroup.coe_mul_of_right_le_normalizer_left od.K0 od.F hF_norm_K0]
    exact hx
  rcases Set.mem_mul.mp hx' with ⟨k, hk, f, hf, hxeq⟩
  have hcomm1 : ⁅k, f⁆ = 1 := by
    have hmem : ⁅k, f⁆ ∈ ⁅od.K0, od.F⁆ :=
      Subgroup.commutator_mem_commutator hk hf
    rw [K0_sup_F_comm c w d od] at hmem
    exact Subgroup.mem_bot.mp hmem
  have hcomm : Commute (k : G) (f : G) :=
    (commutatorElement_eq_one_iff_commute).mp hcomm1
  have hpow : (k * f) ^ od.p = (k : G) ^ od.p * (f : G) ^ od.p := hcomm.mul_pow od.p
  have hkfpow : (k : G) ^ od.p * (f : G) ^ od.p = 1 := by
    rw [← hpow]
    simpa [hxeq] using hxp
  have hkp_mem_K0 : (k : G) ^ od.p ∈ od.K0 := od.K0.pow_mem hk od.p
  have hkp_mem_F : (k : G) ^ od.p ∈ od.F := by
    rw [eq_inv_of_mul_eq_one_left hkfpow]
    exact od.F.inv_mem (od.F.pow_mem hf od.p)
  have hkp_one : (k : G) ^ od.p = 1 := by
    have hmem : (k : G) ^ od.p ∈ od.K0 ⊓ od.F := ⟨hkp_mem_K0, hkp_mem_F⟩
    have hmem' : (k : G) ^ od.p ∈ od.F ⊓ od.K0 := by simpa [inf_comm] using hmem
    have hbot : (k : G) ^ od.p ∈ (⊥ : Subgroup G) := by
      rw [secondCase_linear_omega_F_cap_K0 c w d od] at hmem'
      exact hmem'
    exact Subgroup.mem_bot.mp hbot
  have hfp_one : (f : G) ^ od.p = 1 := by
    have hfp_inv : (f : G) ^ od.p = ((k : G) ^ od.p)⁻¹ :=
      eq_inv_of_mul_eq_one_right hkfpow
    rw [hfp_inv, hkp_one]
    simp
  have hk_mem_P0 : k ∈ od.P0 := by
    have hkS : (k : G) ∈ {x : G | x ∈ od.K0 ∧ x ^ od.p = 1} := ⟨hk, hkp_one⟩
    rw [K0_order_p_eq_P0 c w d od] at hkS
    exact hkS
  have hf_mem_P : f ∈ od.P := by
    have hfS : (f : G) ∈ {x : G | x ∈ od.F ∧ x ^ od.p = 1} := ⟨hf, hfp_one⟩
    rw [F_order_p_eq_P c w d od] at hfS
    exact hfS
  have hxA : k * f ∈ od.P0 ⊔ od.P :=
    (od.P0 ⊔ od.P).mul_mem
      (Subgroup.mem_sup_left hk_mem_P0) (Subgroup.mem_sup_right hf_mem_P)
  rw [od.A_eq]
  rw [← hxeq]
  simpa [sup_comm] using hxA

private theorem P_le_pCore :
    od.P ≤ (pCore od.p (↥c.U)).map c.U.subtype := by
  let : Fact od.p.Prime := ⟨od.hp_prime⟩
  have hPleU : od.P ≤ c.U := (od.P_le_F.trans (F_le_FU c w d od)).trans (fittingSubgroupOf_le c.U)
  let P' : Subgroup (↥c.U) := od.P.subgroupOf c.U
  have hPcard' : Nat.card P' = od.p :=
    (Nat.card_congr (Subgroup.subgroupOfEquivOfLe hPleU).toEquiv).trans od.P_card
  have hP'p : IsPGroup od.p (↥P') := by
    refine IsPGroup.of_card (n := 1) ?_
    simpa [pow_one] using hPcard'
  have hP'leF : P' ≤ fittingSubgroup (↥c.U) := by
    intro x hx
    change (x : G) ∈ od.P at hx
    have hxG : (x : G) ∈ c.FU := (F_le_FU c w d od) (od.P_le_F hx)
    rw [show c.FU = (fittingSubgroup (↥c.U)).map c.U.subtype by rfl] at hxG
    rcases Subgroup.mem_map.mp hxG with ⟨y, hy, hEq⟩
    have hxy : y = x := Subtype.ext hEq
    rw [← hxy]
    exact hy
  have hFnormal : (fittingSubgroup (↥c.U)).Normal := inferInstance
  have hFnil : Group.IsNilpotent (↥(fittingSubgroup (↥c.U))) := by infer_instance
  have hcore : P' ⊓ fittingSubgroup (↥c.U) ≤ pCore od.p (↥c.U) :=
    pSubgroup_inf_normal_nilpotent_le_pCore P' (fittingSubgroup (↥c.U)) od.p od.hp_prime
      hP'p hFnormal hFnil
  have hP'core : P' ≤ pCore od.p (↥c.U) := by
    intro x hx
    exact hcore ⟨hx, hP'leF hx⟩
  intro x hx
  have hxP' : (⟨x, hPleU hx⟩ : ↥c.U) ∈ P' := Subgroup.mem_subgroupOf.mpr hx
  have hxcore := hP'core hxP'
  exact Subgroup.mem_map.mpr ⟨(⟨x, hPleU hx⟩ : ↥c.U), hxcore, rfl⟩
private theorem QG_exponent : Monoid.exponent (od.Q.map c.U.subtype) = od.p := by
  let eQ : od.Q ≃* od.Q.map c.U.subtype :=
    Subgroup.equivMapOfInjective od.Q c.U.subtype c.U.subtype_injective
  exact (Monoid.exponent_eq_of_mulEquiv eQ).symm.trans od.Q_exponent

private theorem normalizer_le_A :
    (Subgroup.normalizer (od.P : Set G)) ⊓ (od.Q.map c.U.subtype) ≤ od.A := by
  intro x hx
  have hxQ : x ∈ od.Q.map c.U.subtype := hx.2
  have hxU : x ∈ c.U := by
    rcases Subgroup.mem_map.mp hxQ with ⟨q, hq, rfl⟩
    exact q.2
  have hxNU : x ∈ normalizerIn c.U od.P := ⟨hxU, hx.1⟩
  have hxM : x ∈ w.M := by
    rw [secondCase_linear_omega_NU_P_eq_U_inter_M c w d od] at hxNU
    exact hxNU.2
  have hxFU : x ∈ c.FU := secondCase_linear_omega_QG_le_FU c w d od hxQ
  have hxKF : x ∈ od.K0 ⊔ od.F := by
    rw [od.FU_inter_M_eq]
    exact ⟨hxFU, hxM⟩
  have hxpow : x ^ od.p = 1 := by
    have hqpow : (⟨x, hxQ⟩ : od.Q.map c.U.subtype) ^ od.p = 1 :=
      (Monoid.exponent_dvd_iff_forall_pow_eq_one (G := od.Q.map c.U.subtype)
        (n := od.p)).mp (by rw [QG_exponent c w d od]) ⟨x, hxQ⟩
    exact congrArg Subtype.val hqpow
  exact pow_one_of_sup_le_A c w d od x hxKF hxpow

private theorem center_pCore_ambient_centralizer
    {OpU : Subgroup (↥c.U)}
    (z : G)
    (hz : z ∈ ((Subgroup.center OpU).map OpU.subtype).map c.U.subtype) :
    z ∈ Subgroup.centralizer ((OpU.map c.U.subtype : Subgroup G) : Set G) := by
  intro y hy
  rcases Subgroup.mem_map.mp hz with ⟨z1, hz1, hz1eq⟩
  rcases Subgroup.mem_map.mp hz1 with ⟨z0, hz0, hz0eq⟩
  rcases Subgroup.mem_map.mp hy with ⟨y0, hy0, hy0eq⟩
  let yO : OpU := ⟨y0, hy0⟩
  have hzy : z0 * yO = yO * z0 := (Subgroup.mem_center_iff.mp hz0) yO |>.symm
  have hzyG := congrArg (fun t : OpU => (t : G)) hzy
  have hzEq : (z0 : G) = z := by
    calc
      (z0 : G) = (z1 : G) := congrArg Subtype.val hz0eq
      _ = z := hz1eq
  have hyEq : (y0 : G) = y := hy0eq
  rw [← hzEq, ← hyEq]
  simpa [yO] using hzyG.symm

private theorem conj_le_A :
    ∀ q : G, q ∈ od.Q.map c.U.subtype → ∀ p : G, p ∈ od.P →
      q * p * q⁻¹ ∈ od.A := by
  intro q hq p hp
  let : Fact od.p.Prime := ⟨od.hp_prime⟩
  let OpU : Subgroup (↥c.U) := pCore od.p (↥c.U)
  rcases Subgroup.mem_map.mp hq with ⟨q0, hq0, hqeq⟩
  rcases Subgroup.mem_map.mp (od.Q_le_upperCentralSeries_two hq0) with ⟨z, hz, hzq⟩
  have hqOp : q ∈ OpU.map c.U.subtype := by
    refine Subgroup.mem_map.mpr ⟨(z : OpU), ?_, ?_⟩
    · simp [OpU]
    · calc
        c.U.subtype (z : OpU) = c.U.subtype q0 := by simpa using hzq
        _ = q := hqeq
  have hpCore : p ∈ OpU.map c.U.subtype := P_le_pCore c w d od hp
  rcases Subgroup.mem_map.mp hpCore with ⟨p0, hp0, hpeq⟩
  let p0O : OpU := ⟨p0, by simpa [OpU] using hp0⟩
  have hz' : (z : OpU) ∈ Subgroup.upperCentralSeries OpU 2 := by
    simpa [OpU] using hz
  have hcomm_le : ⁅Subgroup.upperCentralSeries OpU 2, ⊤⁆ ≤ Subgroup.center OpU :=
    commutator_le_center_of_le_upperCentralSeries_two
      (Subgroup.upperCentralSeries OpU 2) le_rfl
  have hcomm_center : ⁅(z : OpU), p0O⁆ ∈ Subgroup.center OpU := by
    apply hcomm_le
    exact Subgroup.commutator_mem_commutator hz' (Subgroup.mem_top p0O)
  have hqpZ : ⁅q, p⁆ ∈ ((Subgroup.center OpU).map OpU.subtype).map c.U.subtype := by
    refine Subgroup.mem_map.mpr ⟨OpU.subtype ⁅(z : OpU), p0O⁆, ?_, ?_⟩
    · exact Subgroup.mem_map.mpr ⟨⁅(z : OpU), p0O⁆, hcomm_center, rfl⟩
    · change c.U.subtype (OpU.subtype ⁅(z : OpU), p0O⁆) = ⁅q, p⁆
      rw [map_commutatorElement]
      change ⁅(z : G), (p0O : G)⁆ = ⁅q, p⁆
      have hzG : (z : G) = q := by
        calc
          (z : G) = c.U.subtype q0 := by simpa using hzq
          _ = q := hqeq
      have hpG : (p0O : G) = p := by simpa [p0O] using hpeq
      simp [hzG, hpG]
  have hqpZ_le : ⁅q, p⁆ ∈ OpU.map c.U.subtype := by
    rcases Subgroup.mem_map.mp hqpZ with ⟨y, hy, hEq⟩
    rcases Subgroup.mem_map.mp hy with ⟨z0, hz0, hzEq⟩
    refine Subgroup.mem_map.mpr ⟨z0, z0.2, ?_⟩
    calc
      c.U.subtype z0 = c.U.subtype y := congrArg c.U.subtype hzEq
      _ = ⁅q, p⁆ := hEq
  have hqp_cent := center_pCore_ambient_centralizer (c := c) (z := ⁅q, p⁆) hqpZ
  have hqp_N : ⁅q, p⁆ ∈ Subgroup.normalizer (od.P : Set G) := by
    rw [Subgroup.mem_normalizer_iff]
    intro p1
    constructor
    · intro hp1
      have hp1core : p1 ∈ OpU.map c.U.subtype := P_le_pCore c w d od hp1
      have hc : ⁅q, p⁆ * p1 = p1 * ⁅q, p⁆ :=
        (Subgroup.mem_centralizer_iff.mp hqp_cent p1 hp1core).symm
      have heq : ⁅q, p⁆ * p1 * ⁅q, p⁆⁻¹ = p1 := by rw [hc]; group
      rw [heq]
      exact hp1
    · intro hconj
      have hzcore : ⁅q, p⁆ ∈ OpU.map c.U.subtype := hqpZ_le
      have hconjcore : ⁅q, p⁆ * p1 * ⁅q, p⁆⁻¹ ∈ OpU.map c.U.subtype :=
        P_le_pCore c w d od hconj
      have hp1core : p1 ∈ OpU.map c.U.subtype := by
        rcases Subgroup.mem_map.mp hzcore with ⟨z0, hz0, hzEq⟩
        rcases Subgroup.mem_map.mp hconjcore with ⟨c0, hc0, hcEq⟩
        have hm0 : z0⁻¹ * c0 * z0 ∈ OpU :=
          OpU.mul_mem (OpU.mul_mem (OpU.inv_mem hz0) hc0) hz0
        refine Subgroup.mem_map.mpr ⟨z0⁻¹ * c0 * z0, hm0, ?_⟩
        calc
          c.U.subtype (z0⁻¹ * c0 * z0) =
              (c.U.subtype z0)⁻¹ * (c.U.subtype c0) * c.U.subtype z0 := by rfl
          _ = ⁅q, p⁆⁻¹ * (⁅q, p⁆ * p1 * ⁅q, p⁆⁻¹) * ⁅q, p⁆ := by
            rw [hzEq, hcEq]
          _ = p1 := by group
      have hc : ⁅q, p⁆ * p1 = p1 * ⁅q, p⁆ :=
        (Subgroup.mem_centralizer_iff.mp hqp_cent p1 hp1core).symm
      have heq : ⁅q, p⁆ * p1 * ⁅q, p⁆⁻¹ = p1 := by rw [hc]; group
      rw [← heq]
      exact hconj
  have hqp_pow : ⁅q, p⁆ ^ od.p = 1 := by
    have hcomm_q : Commute ⁅q, p⁆ q :=
      (Subgroup.mem_centralizer_iff.mp hqp_cent q hqOp).symm
    have hqpow : q ^ od.p = 1 := by
      have hqg : (⟨q, hq⟩ : od.Q.map c.U.subtype) ^ od.p = 1 :=
        (Monoid.exponent_dvd_iff_forall_pow_eq_one (G := od.Q.map c.U.subtype)
          (n := od.p)).mp (by rw [QG_exponent c w d od]) ⟨q, hq⟩
      exact congrArg Subtype.val hqg
    exact commutator_pow_eq_one_of_pow_eq_one_of_commute hcomm_q hqpow
  have hqpU : ⁅q, p⁆ ∈ c.U := by
    rcases Subgroup.mem_map.mp hqpZ_le with ⟨y, hy, hEq⟩
    have hyU : (y : G) ∈ c.U := by
      exact y.2
    rw [← hEq]
    exact hyU
  have hqp_NU : ⁅q, p⁆ ∈ normalizerIn c.U od.P := ⟨hqpU, hqp_N⟩
  have hqp_M : ⁅q, p⁆ ∈ w.M := by
    rw [secondCase_linear_omega_NU_P_eq_U_inter_M c w d od] at hqp_NU
    exact hqp_NU.2
  have hqpFU : ⁅q, p⁆ ∈ c.FU := by
    rcases Subgroup.mem_map.mp hqpZ_le with ⟨y, hy, hEq⟩
    exact Subgroup.mem_map.mpr ⟨y, (pCore_le_fitting (G := ↥c.U) od.p) hy, hEq⟩
  have hqp_KF : ⁅q, p⁆ ∈ od.K0 ⊔ od.F := by
    rw [od.FU_inter_M_eq]
    exact ⟨hqpFU, hqp_M⟩
  have hqp_A : ⁅q, p⁆ ∈ od.A :=
    pow_one_of_sup_le_A c w d od _ hqp_KF hqp_pow
  have hpA : p ∈ od.A := by
    rw [od.A_eq]
    exact Subgroup.mem_sup_left hp
  rw [show q * p * q⁻¹ = ⁅q, p⁆ * p by rw [commutatorElement_def]; group]
  exact od.A.mul_mem hqp_A hpA


/-- The shared linear omega conjugation controls: the `Q`-normalizer of `P`
lies in `A`, and conjugation by `Q` sends `P` into `A`. -/
public theorem secondCase_linear_omega_conjugation_control
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (w : SecondCaseWitness c)
    (d : SecondCaseComponentData w)
    (od : SecondCaseLinearOmegaData c w d) :
    (Subgroup.normalizer (od.P : Set G)) ⊓ (od.Q.map c.U.subtype) ≤ od.A ∧
      (∀ q : G, q ∈ od.Q.map c.U.subtype → ∀ p : G, p ∈ od.P →
        q * p * q⁻¹ ∈ od.A) := by
  exact ⟨normalizer_le_A c w d od, conj_le_A c w d od⟩

end CFSG.GorensteinWalter
