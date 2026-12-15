/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ProperTwoGeneratedCore/LocalCriterionGeometryZStarFactorization.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Adapters.Involutions
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ComponentClassification.OddCore
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionGeometry
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionGeometryEmbedding
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionGeometryZStar
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.LocalEmbeddingConsequences
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.LocalEmbeddingDatum
public import CFSG.LocalAnalysis.ZStar
public import CFSG.LocalAnalysis.ZStar.AbstractStepV
public import CFSG.LocalAnalysis.ZStar.BrauerBlockLift
public import CFSG.LocalAnalysis.ZStar.BrauerCoefficientFormula
public import CFSG.LocalAnalysis.ZStar.BrauerPrincipal
public import CFSG.LocalAnalysis.ZStar.BrauerProjection
public import CFSG.LocalAnalysis.ZStar.BrauerSuzukiFinal
public import CFSG.LocalAnalysis.ZStar.CentralizerInduction
public import CFSG.LocalAnalysis.ZStar.ClassProductValue
public import CFSG.LocalAnalysis.ZStar.ClassSums
public import CFSG.LocalAnalysis.ZStar.ComponentFourierSpectral
public import CFSG.LocalAnalysis.ZStar.ComponentIntegralLattice
public import CFSG.LocalAnalysis.ZStar.ComponentResidueFourier
public import CFSG.LocalAnalysis.ZStar.DihedralCentralizer
public import CFSG.LocalAnalysis.ZStar.Helpers
public import CFSG.LocalAnalysis.ZStar.ModularBrauerQuotient
public import CFSG.LocalAnalysis.ZStar.OddNormalBlock
public import CFSG.LocalAnalysis.ZStar.OddRootResidue
public import CFSG.LocalAnalysis.ZStar.PrincipalBlockCharacterStability
public import CFSG.LocalAnalysis.ZStar.PrincipalBlockFourierStability
public import CFSG.LocalAnalysis.ZStar.PrincipalRegularPower
public import CFSG.LocalAnalysis.ZStar.RegularBrauerQuotient
public import CFSG.LocalAnalysis.ZStar.RegularIdempotent
public import CFSG.LocalAnalysis.ZStar.TwoAdicStepVII
public import CFSG.LocalAnalysis.ZStar.WedderburnCharacters
public import CFSG.Open.FusionDefs
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Isaacs.VII.lemma_7_7
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Suzuki.VI.proposition_2_9
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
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
public import Mathlib
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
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
public import Mathlib.Algebra.Group.Equiv.Finite
public import Mathlib.Algebra.Group.Equiv.TypeTags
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
public import Mathlib.Algebra.GroupWithZero.Basic
public import Mathlib.Algebra.GroupWithZero.Submonoid.CancelMulZero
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
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Real
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.Normed.Field.Instances
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Finsupp.Pointwise
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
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
public import Mathlib.Geometry.Euclidean.Altitude
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Quotient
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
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
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.NumberTheory.Padics.Complex
public import Mathlib.NumberTheory.Padics.RingHoms
public import Mathlib.NumberTheory.SelbergSieve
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
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Etale.Weakly
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TensorProduct.IsBaseChangeHom
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Algebra.Semigroup
public import Mathlib.Topology.Connected.Separation
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public noncomputable section

namespace CFSG.ProperTwoGeneratedCore.LocalCriterionGeometry

open CFSG.Open CFSG.BenderSuzuki CFSG.ShultStronglyClosedTI
open CFSG.BenderSuzuki.PFAppendixIII CFSG.BenderSuzuki.PFchapter1section1
open scoped Pointwise

universe u

variable {G : Type u} [Group G]

@[expose] def pairOddCore (H : Subgroup G) (beta : rightCosetSpace H) : Subgroup G :=
  (oddCore (pairPointStabilizer H beta)).map (pairPointStabilizer H beta).subtype

@[expose] def pairInvertedSet (H : Subgroup G) (beta : rightCosetSpace H) (t : G) : Set G :=
  {x | x ∈ pairOddCore H beta ∧ rightConjugateElem x t = x⁻¹}

theorem native_zStar_of_isolated_involution [Finite G] {t : G} (ht : orderOf t = 2)
    (hisolated : ∀ g : G, Commute (g⁻¹ * t * g) t → g⁻¹ * t * g = t) :
    (QuotientGroup.mk t : G ⧸ oddCore G) ∈ Subgroup.center (G ⧸ oddCore G) ∧
      ∀ g : G, ∃ c ∈ Subgroup.centralizer ({t} : Set G),
        ∃ x ∈ oddCore G, g = c * x := by
  let e : G ≃* Shrink.{0} G := (Shrink.mulEquiv.{0, u} (α := G)).symm
  let : Fintype (Shrink.{0} G) := Fintype.ofFinite _
  have het : orderOf (e t) = 2 := e.orderOf_eq t |>.trans ht
  have hett : e t * e t = 1 := by
    simpa only [pow_two] using (orderOf_eq_prime_iff.mp het).1
  have heisolated : ∀ g : Shrink.{0} G,
      (g * e t * g⁻¹) * e t = e t * (g * e t * g⁻¹) → g * e t * g⁻¹ = e t := by
    intro g hcomm
    let a := e.symm g⁻¹
    have hcommG : Commute (a⁻¹ * t * a) t := by
      apply e.injective
      simpa only [map_mul, map_inv, a, map_inv, e.apply_symm_apply, inv_inv] using hcomm
    have heq := congrArg e (hisolated a hcommG)
    simpa only [map_mul, map_inv, a, e.apply_symm_apply, inv_inv] using heq
  obtain ⟨N, hNnormal, hNodd, hNcomm⟩ := CFSG.ZStar.glauberman_zStar
    (Shrink.{0} G) (e t) ((orderOf_eq_prime_iff.mp het).2) hett heisolated
  let M : Subgroup G := N.comap e.toMonoidHom
  have hMnormal : M.Normal := hNnormal.comap e.toMonoidHom
  have hModd : Odd (Nat.card M) := by
    have eM : M ≃* N :=
      { toFun := fun a => ⟨e a, a.property⟩
        invFun := fun a => ⟨e.symm a, by
          change e (e.symm a.val) ∈ N
          simpa only [e.apply_symm_apply] using a.property⟩
        left_inv := fun a => Subtype.ext (e.symm_apply_apply a.val)
        right_inv := fun a => Subtype.ext (e.apply_symm_apply a.val)
        map_mul' := fun a b => Subtype.ext (e.map_mul a b) }
    rw [Nat.card_congr eM.toEquiv]
    exact hNodd
  have hMcore : M ≤ oddCore G := le_sSup ⟨hMnormal, hModd⟩
  have hcenter : (QuotientGroup.mk t : G ⧸ oddCore G) ∈
      Subgroup.center (G ⧸ oddCore G) := by
    apply Subgroup.mem_center_iff.mpr
    intro q
    obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective q
    have hcommM : g * t * g⁻¹ * t⁻¹ ∈ M := by
      change e (g * t * g⁻¹ * t⁻¹) ∈ N
      simpa only [map_mul, map_inv] using hNcomm (e g)
    have hquot : (QuotientGroup.mk (g * t * g⁻¹ * t⁻¹) : G ⧸ oddCore G) = 1 :=
      (QuotientGroup.eq_one_iff _).mpr (hMcore hcommM)
    simp only [QuotientGroup.mk_mul, QuotientGroup.mk_inv] at hquot
    have hconj := mul_eq_one_iff_eq_inv.mp hquot
    rw [inv_inv] at hconj
    have hh := congrArg (fun x : G ⧸ oddCore G =>
      x * (QuotientGroup.mk g : G ⧸ oddCore G)) hconj
    simpa only [mul_assoc, inv_mul_cancel, mul_one] using hh
  refine ⟨hcenter, ?_⟩
  apply CFSG.Adapters.eq_centralizer_mul_oddCore
  · simpa only [pow_two] using (orderOf_eq_prime_iff.mp ht).1
  · exact hcenter

theorem odd_subgroup_eq_bot_of_card_two [Finite G]
    (hcard : Nat.card G = 2) (N : Subgroup G) (hodd : Odd (Nat.card N)) : N = ⊥ := by
  have hdiv := N.card_subgroup_dvd_card
  rw [hcard] at hdiv
  have hcardN : Nat.card N = 1 := by
    rcases (Nat.dvd_prime Nat.prime_two).mp hdiv with h | h
    · exact h
    · rw [h] at hodd
      norm_num at hodd
  exact Subgroup.card_eq_one.mp hcardN

theorem oddCore_le_index_two [Finite G] (B : Subgroup G) [B.Normal]
    (hindex : B.index = 2) : oddCore G ≤ B := by
  let q := QuotientGroup.mk' B
  have hodd : Odd (Nat.card ((oddCore G).map q)) := by
    exact (CFSG.ComponentClassification.OddCore.odd_card G).of_dvd_nat
      ((oddCore G).card_map_dvd q)
  have himage : (oddCore G).map q = ⊥ :=
    odd_subgroup_eq_bot_of_card_two hindex ((oddCore G).map q) hodd
  intro x hx
  have him := Subgroup.mem_map_of_mem q hx
  rw [himage] at him
  exact (QuotientGroup.eq_one_iff x).mp (Subgroup.mem_bot.mp him)

theorem pair_group_oddCore_eq [Finite G] {H : Subgroup G} {z t : G}
    (hz : orderOf z = 2) {beta : rightCosetSpace H}
    (hbeta : beta ≠ rightCosetMk H 1) (ht : t ∈ rightPairFlipFiber H z beta) :
    (oddCore (pairFlipGroup H beta t)).map (pairFlipGroup H beta t).subtype =
      pairOddCore H beta := by
  let B := pairPointStabilizer H beta
  let K := pairFlipGroup H beta t
  let BK := B.subgroupOf K
  let : BK.Normal := pair_stabilizer_normal hz hbeta ht
  have hcoreB : oddCore K ≤ BK := oddCore_le_index_two BK (pair_group_index_two hz hbeta ht)
  have hintersection : (oddCore BK).map BK.subtype = BK ⊓ oddCore K :=
    CFSG.ComponentClassification.OddCore.normal_intersection K BK
  rw [inf_eq_right.mpr hcoreB] at hintersection
  let e : BK ≃* B := Subgroup.subgroupOfEquivOfLe
    (pairPointStabilizer_le_pairFlipGroup H beta t)
  have hmap : (oddCore BK).map e.toMonoidHom = oddCore B :=
    CFSG.ComponentClassification.OddCore.equiv_invariant e
  have hhom : K.subtype.comp BK.subtype = B.subtype.comp e.toMonoidHom := by
    ext x
    simpa only [MonoidHom.comp_apply, Subgroup.subtype_apply, MulEquiv.coe_toMonoidHom, e] using
      (Subgroup.subgroupOfEquivOfLe_apply_coe
      (pairPointStabilizer_le_pairFlipGroup H beta t) x).symm
  change (oddCore K).map K.subtype = (oddCore B).map B.subtype
  rw [← hintersection, Subgroup.map_map, hhom, ← Subgroup.map_map, hmap]

theorem pairOddCore_le [Finite G] (H : Subgroup G) (beta : rightCosetSpace H) (t : G) :
    pairOddCore H beta ≤ pairPointStabilizer H beta ∧
      pairOddCore H beta ≤ pairFlipGroup H beta t ∧ pairOddCore H beta ≤ H := by
  have hJB : pairOddCore H beta ≤ pairPointStabilizer H beta := Subgroup.map_subtype_le _
  exact ⟨hJB, hJB.trans (pairPointStabilizer_le_pairFlipGroup H beta t),
    hJB.trans (pairPointStabilizer_le_point H beta)⟩

theorem pairOddCore_odd [Finite G] (H : Subgroup G) (beta : rightCosetSpace H) :
    Odd (Nat.card (pairOddCore H beta)) := by
  rw [pairOddCore, Subgroup.card_subtype]
  exact CFSG.ComponentClassification.OddCore.odd_card _

theorem pair_group_oddCore_subgroupOf_eq [Finite G] {H : Subgroup G} {z t : G}
    (hz : orderOf z = 2) {beta : rightCosetSpace H}
    (hbeta : beta ≠ rightCosetMk H 1) (ht : t ∈ rightPairFlipFiber H z beta) :
    oddCore (pairFlipGroup H beta t) =
      (pairOddCore H beta).subgroupOf (pairFlipGroup H beta t) := by
  rw [← pair_group_oddCore_eq hz hbeta ht]
  exact (Subgroup.comap_map_eq_self_of_injective
    (pairFlipGroup H beta t).subtype_injective _).symm

theorem pairOddCore_normal_in_pair_group [Finite G] {H : Subgroup G} {z t : G}
    (hz : orderOf z = 2) {beta : rightCosetSpace H}
    (hbeta : beta ≠ rightCosetMk H 1) (ht : t ∈ rightPairFlipFiber H z beta) :
    ((pairOddCore H beta).subgroupOf (pairFlipGroup H beta t)).Normal := by
  rw [← pair_group_oddCore_subgroupOf_eq hz hbeta ht]
  infer_instance

theorem pair_flip_zStar_factorization [Finite G]
    {H : Subgroup G} {z : G} (h : InvolutionPointLocalEmbedding H z)
    (S : Sylow 2 G) (hzS : z ∈ (S : Subgroup G))
    (hzcenter : (⟨z, hzS⟩ : (S : Subgroup G)) ∈ Subgroup.center (S : Subgroup G))
    {beta : rightCosetSpace H} (hbeta : beta ≠ rightCosetMk H 1)
    {t : G} (ht : t ∈ rightPairFlipFiber H z beta) :
    let K := pairFlipGroup H beta t
    let J := (pairOddCore H beta).subgroupOf K
    letI : J.Normal := pairOddCore_normal_in_pair_group h.distinguished_order hbeta ht
    (QuotientGroup.mk (⟨t, flip_mem_pairFlipGroup H beta t⟩ : K) : K ⧸ J) ∈
      Subgroup.center (K ⧸ J) ∧
    ∀ g ∈ K, ∃ c ∈ K ⊓ Subgroup.centralizer ({t} : Set G),
      ∃ x ∈ pairOddCore H beta, g = c * x := by
  let K := pairFlipGroup H beta t
  let J := (pairOddCore H beta).subgroupOf K
  let : J.Normal := pairOddCore_normal_in_pair_group h.distinguished_order hbeta ht
  let tK : K := ⟨t, flip_mem_pairFlipGroup H beta t⟩
  have htK : orderOf tK = 2 :=
    (Subgroup.orderOf_coe tK).symm.trans (order_two_of_mem_pointClass h.distinguished_order ht.1)
  have hisolated : ∀ g : K, Commute (g⁻¹ * tK * g) tK → g⁻¹ * tK * g = tK := by
    intro g hcomm
    have hcommG : Commute (rightConjugateElem t (g : G)) t :=
      congrArg Subtype.val hcomm.eq
    apply Subtype.ext
    exact (pair_flips_commute_iff_eq h S hzS hzcenter hbeta
      (pair_group_conjugate_flip_mem h.distinguished_order hbeta ht ht g.property) ht).mp hcommG
  obtain ⟨hcenter, hfactor⟩ := native_zStar_of_isolated_involution htK hisolated
  have hcore := pair_group_oddCore_subgroupOf_eq h.distinguished_order hbeta ht
  refine ⟨?_, ?_⟩
  · apply Subgroup.mem_center_iff.mpr
    intro q
    obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective q
    have hc := Subgroup.mem_center_iff.mp hcenter
      (QuotientGroup.mk g : K ⧸ oddCore K)
    have hmem : (g * tK)⁻¹ * (tK * g) ∈ oddCore K := by
      apply QuotientGroup.eq.mp
      simpa only [QuotientGroup.mk_mul] using hc
    have hmemJ : (g * tK)⁻¹ * (tK * g) ∈ J :=
      by
        change (g * tK)⁻¹ * (tK * g) ∈
          (pairOddCore H beta).subgroupOf (pairFlipGroup H beta t)
        exact hcore ▸ hmem
    have hcommJ : (QuotientGroup.mk (g * tK) : K ⧸ J) = QuotientGroup.mk (tK * g) :=
      QuotientGroup.eq.mpr hmemJ
    simpa only [QuotientGroup.mk_mul] using hcommJ
  · intro g hg
    obtain ⟨c, hc, x, hx, hcx⟩ := hfactor (⟨g, hg⟩ : K)
    refine ⟨c, ⟨c.property, ?_⟩, x, ?_, congrArg Subtype.val hcx⟩
    · exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
        (congrArg Subtype.val (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hc))
    · exact (pair_group_oddCore_eq h.distinguished_order hbeta ht) ▸
        Subgroup.mem_map_of_mem K.subtype hx

theorem pair_flip_fiber_eq_pair_class [Finite G]
    {H : Subgroup G} {z : G} (h : InvolutionPointLocalEmbedding H z)
    (S : Sylow 2 G) (hzS : z ∈ (S : Subgroup G))
    (hzcenter : (⟨z, hzS⟩ : (S : Subgroup G)) ∈ Subgroup.center (S : Subgroup G))
    {beta : rightCosetSpace H} (hbeta : beta ≠ rightCosetMk H 1)
    {t : G} (ht : t ∈ rightPairFlipFiber H z beta) :
    rightPairFlipFiber H z beta = conjugacyWithin (pairFlipGroup H beta t) t := by
  let K := pairFlipGroup H beta t
  let tK : K := ⟨t, flip_mem_pairFlipGroup H beta t⟩
  have htK : orderOf tK = 2 :=
    (Subgroup.orderOf_coe tK).symm.trans (order_two_of_mem_pointClass h.distinguished_order ht.1)
  have hcyclic : IsPGroup 2 (Subgroup.zpowers tK) :=
    IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, htK]; norm_num)
  obtain ⟨P, hP⟩ := hcyclic.exists_le_sylow
  have htP : tK ∈ (P : Subgroup K) := hP (Subgroup.mem_zpowers tK)
  have hcenter := (pair_flip_central_and_weakly_closed h S hzS hzcenter hbeta ht P htP).1
  ext s
  constructor
  · intro hs
    let sK : K := ⟨s, pair_flip_mem_group h.distinguished_order ht hs⟩
    have hsK : orderOf sK = 2 :=
      (Subgroup.orderOf_coe sK).symm.trans (order_two_of_mem_pointClass h.distinguished_order hs.1)
    obtain ⟨a, ha⟩ := involution_conjugate_into_sylow P hsK
    have hsa : rightConjugateElem s (a : G) ∈ rightPairFlipFiber H z beta :=
      pair_group_conjugate_flip_mem h.distinguished_order hbeta ht hs a.property
    have hcomm : Commute (rightConjugateElem s (a : G)) t := by
      exact congrArg (fun x : (P : Subgroup K) => ((x : K) : G))
        ((Subgroup.mem_center_iff.mp hcenter) (⟨a⁻¹ * sK * a, ha⟩ : (P : Subgroup K)))
    have heq := (pair_flips_commute_iff_eq h S hzS hzcenter hbeta hsa ht).mp hcomm
    refine ⟨a⁻¹, ?_⟩
    change (a : G)⁻¹⁻¹ * t * (a : G)⁻¹ = s
    rw [← heq]
    unfold rightConjugateElem
    group
  · rintro ⟨a, rfl⟩
    exact pair_group_conjugate_flip_mem h.distinguished_order hbeta ht ht a.property

theorem pair_flip_fiber_eq_odd_class [Finite G]
    {H : Subgroup G} {z : G} (h : InvolutionPointLocalEmbedding H z)
    (S : Sylow 2 G) (hzS : z ∈ (S : Subgroup G))
    (hzcenter : (⟨z, hzS⟩ : (S : Subgroup G)) ∈ Subgroup.center (S : Subgroup G))
    {beta : rightCosetSpace H} (hbeta : beta ≠ rightCosetMk H 1)
    {t : G} (ht : t ∈ rightPairFlipFiber H z beta) :
    rightPairFlipFiber H z beta = conjugacyWithin (pairOddCore H beta) t := by
  have hfactor := (pair_flip_zStar_factorization h S hzS hzcenter hbeta ht).2
  have hclass := pair_flip_fiber_eq_pair_class h S hzS hzcenter hbeta ht
  ext s
  constructor
  · intro hs
    obtain ⟨a, ha⟩ := hclass ▸ hs
    obtain ⟨c, hc, x, hx, hcx⟩ := hfactor a a.property
    refine ⟨⟨x, hx⟩, ?_⟩
    have hct : c⁻¹ * t * c = t := by
      have hcomm := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hc.2
      rw [mul_assoc, ← hcomm, inv_mul_cancel_left]
    calc
      x⁻¹ * t * x = (c * x)⁻¹ * t * (c * x) := by
        calc
          x⁻¹ * t * x = x⁻¹ * (c⁻¹ * t * c) * x := by rw [hct]
          _ = (c * x)⁻¹ * t * (c * x) := by group
      _ = (a : G)⁻¹ * t * a := by rw [← hcx]
      _ = s := ha
  · rintro ⟨a, rfl⟩
    exact pair_group_conjugate_flip_mem h.distinguished_order hbeta ht ht
      ((pairOddCore_le H beta t).2.1 a.property)

theorem inverted_odd_element_mul_involution_conjugate [Finite G]
    (J : Subgroup G) (hJodd : Odd (Nat.card J)) {t x : G}
    (ht : t * t = 1) (hx : x ∈ J)
    (hinverted : t⁻¹ * x * t = x⁻¹) :
    x * t ∈ conjugacyWithin J t := by
  have hodd : Odd (orderOf x) := by
    apply hJodd.of_dvd_nat
    simpa only [Subgroup.orderOf_mk] using (orderOf_dvd_natCard (⟨x, hx⟩ : J))
  obtain ⟨k, hk⟩ := hodd
  let n := x ^ (k + 1)
  have hnJ : n ∈ J := J.pow_mem hx _
  have hnn : n * n = x := by
    change x ^ (k + 1) * x ^ (k + 1) = x
    rw [← pow_add, show k + 1 + (k + 1) = orderOf x + 1 by omega,
      pow_succ, pow_orderOf_eq_one, one_mul]
  have htinverse : t⁻¹ = t := inv_eq_of_mul_eq_one_right ht
  have htnt : t⁻¹ * n * t = n⁻¹ := by
    change t⁻¹ * x ^ (k + 1) * t = (x ^ (k + 1))⁻¹
    calc
      t⁻¹ * x ^ (k + 1) * t = (t⁻¹ * x * t) ^ (k + 1) := by
        simpa only [inv_inv] using (conj_pow (a := t⁻¹) (b := x) (i := k + 1)).symm
      _ = (x⁻¹) ^ (k + 1) := by rw [hinverted]
      _ = (x ^ (k + 1))⁻¹ := inv_pow _ _
  have htn : t * n = n⁻¹ * t := by
    have hh := congrArg (fun a : G => a * t) htnt
    simpa only [htinverse, mul_assoc, ht, mul_one] using hh
  refine ⟨⟨n⁻¹, J.inv_mem hnJ⟩, ?_⟩
  change n⁻¹⁻¹ * t * n⁻¹ = x * t
  rw [inv_inv, ← hnn]
  calc
    n * t * n⁻¹ = n * n * (t * n) * n⁻¹ := by rw [htn]; group
    _ = n * n * t := by group

theorem pair_inverted_set_eq_products [Finite G]
    {H : Subgroup G} {z : G} (h : InvolutionPointLocalEmbedding H z)
    (S : Sylow 2 G) (hzS : z ∈ (S : Subgroup G))
    (hzcenter : (⟨z, hzS⟩ : (S : Subgroup G)) ∈ Subgroup.center (S : Subgroup G))
    {beta : rightCosetSpace H} (hbeta : beta ≠ rightCosetMk H 1)
    {t : G} (ht : t ∈ rightPairFlipFiber H z beta) :
    pairInvertedSet H beta t = rightPairFlipProducts H z beta t := by
  let K := pairFlipGroup H beta t
  let tK : K := ⟨t, flip_mem_pairFlipGroup H beta t⟩
  have htt : t * t = 1 := by
    simpa only [pow_two] using (orderOf_eq_prime_iff.mp
      (order_two_of_mem_pointClass h.distinguished_order ht.1)).1
  have htinverse : t⁻¹ = t := inv_eq_of_mul_eq_one_right htt
  have hcenter := (pair_flip_zStar_factorization h S hzS hzcenter hbeta ht).1
  have hclass := pair_flip_fiber_eq_odd_class h S hzS hzcenter hbeta ht
  let J := (pairOddCore H beta).subgroupOf K
  let : J.Normal := pairOddCore_normal_in_pair_group h.distinguished_order hbeta ht
  ext x
  constructor
  · rintro ⟨hxJ, hxinverted⟩
    have hxtclass : x * t ∈ conjugacyWithin (pairOddCore H beta) t :=
      inverted_odd_element_mul_involution_conjugate _ (pairOddCore_odd H beta)
        htt hxJ hxinverted
    have hxtF : x * t ∈ rightPairFlipFiber H z beta := hclass.symm ▸ hxtclass
    refine ⟨x * t, hxtF, ?_⟩
    change x * t * t = x
    rw [mul_assoc, htt, mul_one]
  · rintro ⟨s, hs, rfl⟩
    obtain ⟨a, ha⟩ := hclass ▸ hs
    let aK : K := ⟨a, (pairOddCore_le H beta t).2.1 a.property⟩
    have heq : (QuotientGroup.mk (aK⁻¹ * tK * aK) : K ⧸ J) = QuotientGroup.mk tK := by
      have hc := Subgroup.mem_center_iff.mp hcenter (QuotientGroup.mk aK : K ⧸ J)
      rw [QuotientGroup.mk_mul, QuotientGroup.mk_mul, QuotientGroup.mk_inv,
        mul_assoc, ← hc, inv_mul_cancel_left]
    have hstJ : aK⁻¹ * tK * aK * tK ∈ J := by
      apply (QuotientGroup.eq_one_iff _).mp
      rw [QuotientGroup.mk_mul, heq, ← QuotientGroup.mk_mul]
      have htKtwo : tK * tK = 1 := Subtype.ext htt
      rw [htKtwo, QuotientGroup.mk_one]
    have hsorder := order_two_of_mem_pointClass h.distinguished_order hs.1
    refine ⟨?_, ?_⟩
    · change s * t ∈ pairOddCore H beta
      have hmem : (a : G)⁻¹ * t * a * t ∈ pairOddCore H beta := hstJ
      rwa [ha] at hmem
    · change t⁻¹ * (s * t) * t = (s * t)⁻¹
      rw [mul_inv_rev, htinverse, inv_eq_self_of_orderOf_eq_two hsorder]
      simp only [mul_assoc, htt, mul_one]

theorem pair_inverted_set_card [Finite G]
    {H : Subgroup G} {z : G} (h : InvolutionPointLocalEmbedding H z)
    (S : Sylow 2 G) (hzS : z ∈ (S : Subgroup G))
    (hzcenter : (⟨z, hzS⟩ : (S : Subgroup G)) ∈ Subgroup.center (S : Subgroup G))
    {beta : rightCosetSpace H} (hbeta : beta ≠ rightCosetMk H 1)
    {t : G} (ht : t ∈ rightPairFlipFiber H z beta) :
    Nat.card (pairInvertedSet H beta t) = Nat.card (conjugacyWithin H z) := by
  rw [pair_inverted_set_eq_products h S hzS hzcenter hbeta ht,
    rightPairFlipProducts, Nat.card_image_of_injective (fun _ _ hh => mul_right_cancel hh)]
  exact (involution_point_uniform_pair_flips h beta hbeta).1

theorem point_subgroup_eq_centralizer_mul_inverted_set [Finite G]
    {H : Subgroup G} {z : G} (h : InvolutionPointLocalEmbedding H z)
    (S : Sylow 2 G) (hzS : z ∈ (S : Subgroup G))
    (hzcenter : (⟨z, hzS⟩ : (S : Subgroup G)) ∈ Subgroup.center (S : Subgroup G))
    {beta : rightCosetSpace H} (hbeta : beta ≠ rightCosetMk H 1)
    {t : G} (ht : t ∈ rightPairFlipFiber H z beta) :
    (H : Set G) = (Subgroup.centralizer ({z} : Set G) : Set G) *
      pairInvertedSet H beta t := by
  have hI := pair_inverted_set_eq_products h S hzS hzcenter hbeta ht
  have htransversal := ((involution_point_uniform_pair_flips h beta hbeta).2.2 t ht).2
  ext g
  constructor
  · intro hg
    obtain ⟨x, hxcoset, _⟩ := htransversal (⟨g, hg⟩ : H)
    have hxg : (x : G) * g⁻¹ ∈ Subgroup.centralizer ({z} : Set G) :=
      (mem_rightCoset_iff
        (s := (Subgroup.centralizer ({z} : Set G) : Set G)) g).mp hxcoset
    have hginverse : g * (x : G)⁻¹ ∈ Subgroup.centralizer ({z} : Set G) := by
      simpa only [mul_inv_rev, inv_inv] using
        (Subgroup.centralizer ({z} : Set G)).inv_mem hxg
    exact Set.mem_mul.mpr ⟨g * (x : G)⁻¹, hginverse, x, hI.symm ▸ x.property,
      by group⟩
  · intro hg
    obtain ⟨c, hc, x, hx, rfl⟩ := Set.mem_mul.mp hg
    exact H.mul_mem (point_centralizer_le h hc)
      ((pairOddCore_le H beta t).2.2 hx.1)

theorem pair_group_eq_centralizer_mul_odd_core [Finite G]
    {H : Subgroup G} {z : G} (h : InvolutionPointLocalEmbedding H z)
    (S : Sylow 2 G) (hzS : z ∈ (S : Subgroup G))
    (hzcenter : (⟨z, hzS⟩ : (S : Subgroup G)) ∈ Subgroup.center (S : Subgroup G))
    {beta : rightCosetSpace H} (hbeta : beta ≠ rightCosetMk H 1)
    {t : G} (ht : t ∈ rightPairFlipFiber H z beta) :
    (pairFlipGroup H beta t : Set G) =
      (pairFlipGroup H beta t ⊓ Subgroup.centralizer ({t} : Set G) : Set G) *
        (pairOddCore H beta : Set G) := by
  ext g
  constructor
  · intro hg
    obtain ⟨c, hc, x, hx, hcx⟩ :=
      (pair_flip_zStar_factorization h S hzS hzcenter hbeta ht).2 g hg
    exact Set.mem_mul.mpr ⟨c, hc, x, hx, hcx.symm⟩
  · intro hg
    obtain ⟨c, hc, x, hx, rfl⟩ := Set.mem_mul.mp hg
    exact (pairFlipGroup H beta t).mul_mem hc.1 ((pairOddCore_le H beta t).2.1 hx)

theorem involution_point_pair_flip_zStar_factorization [Finite G]
    {H : Subgroup G} {z : G} (h : InvolutionPointLocalEmbedding H z)
    (S : Sylow 2 G) (hzS : z ∈ (S : Subgroup G))
    (hzcenter : (⟨z, hzS⟩ : (S : Subgroup G)) ∈ Subgroup.center (S : Subgroup G))
    (beta : rightCosetSpace H) (hbeta : beta ≠ rightCosetMk H 1)
    (t : G) (ht : t ∈ rightPairFlipFiber H z beta) :
    let B := pairPointStabilizer H beta
    let K := pairFlipGroup H beta t
    let J := pairOddCore H beta
    let JK := J.subgroupOf K
    letI : JK.Normal := pairOddCore_normal_in_pair_group h.distinguished_order hbeta ht
    (B.subgroupOf K).Normal ∧ B.relIndex K = 2 ∧
      (oddCore K).map K.subtype = J ∧
      (QuotientGroup.mk (⟨t, flip_mem_pairFlipGroup H beta t⟩ : K) : K ⧸ JK) ∈
        Subgroup.center (K ⧸ JK) ∧
      (K : Set G) = (K ⊓ Subgroup.centralizer ({t} : Set G) : Set G) * (J : Set G) ∧
      rightPairFlipFiber H z beta = conjugacyWithin K t ∧
      rightPairFlipFiber H z beta = conjugacyWithin J t ∧
      pairInvertedSet H beta t = rightPairFlipProducts H z beta t ∧
      Nat.card (pairInvertedSet H beta t) = Nat.card (conjugacyWithin H z) ∧
      (H : Set G) = (Subgroup.centralizer ({z} : Set G) : Set G) *
        pairInvertedSet H beta t := by
  exact ⟨pair_stabilizer_normal h.distinguished_order hbeta ht,
    pair_group_index_two h.distinguished_order hbeta ht,
    pair_group_oddCore_eq h.distinguished_order hbeta ht,
    (pair_flip_zStar_factorization h S hzS hzcenter hbeta ht).1,
    pair_group_eq_centralizer_mul_odd_core h S hzS hzcenter hbeta ht,
    pair_flip_fiber_eq_pair_class h S hzS hzcenter hbeta ht,
    pair_flip_fiber_eq_odd_class h S hzS hzcenter hbeta ht,
    pair_inverted_set_eq_products h S hzS hzcenter hbeta ht,
    pair_inverted_set_card h S hzS hzcenter hbeta ht,
    point_subgroup_eq_centralizer_mul_inverted_set h S hzS hzcenter hbeta ht⟩

end CFSG.ProperTwoGeneratedCore.LocalCriterionGeometry
