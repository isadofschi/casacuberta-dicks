/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ProperTwoGeneratedCore/LocalCriterionOddCoreCover.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Adapters.Involutions
public import CFSG.Assembly.Defs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ComponentClassification.OddCore
public import CFSG.LocalAnalysis.LargeEvenClassification.CommutingElementaryProduct
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionGeometryZStar
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.NormalFourGeometry
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.BaerTrick
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.PrimeComplementCore
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.LocalEmbeddingConsequences
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.LocalEmbeddingDatum
public import CFSG.LocalAnalysis.SignalizerFunctor.Maximality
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
public import CFSG.LocalAnalysis.ZStar.PrincipalBlockCandidate
public import CFSG.LocalAnalysis.ZStar.PrincipalBlockCharacterStability
public import CFSG.LocalAnalysis.ZStar.PrincipalBlockFourierStability
public import CFSG.LocalAnalysis.ZStar.PrincipalRegularPower
public import CFSG.LocalAnalysis.ZStar.RegularBrauerQuotient
public import CFSG.LocalAnalysis.ZStar.RegularIdempotent
public import CFSG.LocalAnalysis.ZStar.TwoAdicStepVII
public import CFSG.LocalAnalysis.ZStar.WedderburnCharacters
public import CFSG.Open.FusionDefs
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.X.ConjugationFamily
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Isaacs.VII.lemma_7_7
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Suzuki.VI.proposition_2_9
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Core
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
public import Mathlib.Algebra.Group.Nat.Even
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
public import Mathlib.Algebra.Module.StablyFree.Basic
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
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Order.Star.Real
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Algebra.Ring.Subring.Basic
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
public import Mathlib.Data.Nat.Factorization.Basic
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
public import Mathlib.Order.Lattice.Nat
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
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Monotonicity.Lemmas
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
public import Mathlib.Topology.Order.Hom.Esakia
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public noncomputable section

namespace CFSG.ProperTwoGeneratedCore

open CFSG.Open CFSG.ShultStronglyClosedTI CFSG.BenderSuzuki
open CFSG.SignalizerFunctor.Helpers CFSG.LargeEvenClassification.Helpers
open CFSG.BenderSuzuki.PFAppendixIII CFSG.BenderSuzuki.PFchapter1section1

variable {G : Type*} [Group G] [Finite G]

omit [Finite G] in
theorem involution_zpowers_elements {z a : G} (hz : orderOf z = 2)
    (ha : a ∈ Subgroup.zpowers z) : a = 1 ∨ a = z := by
  have hzneq : z ≠ 1 := by
    intro heq
    simp [heq] at hz
  have hcard : Nat.card (Subgroup.zpowers z) = 2 :=
    (Nat.card_zpowers z).trans hz
  obtain ⟨other, _, hunique⟩ :=
    (Nat.card_eq_two_iff' (1 : Subgroup.zpowers z)).mp hcard
  have hzinternal : (⟨z, Subgroup.mem_zpowers z⟩ : Subgroup.zpowers z) ≠ 1 :=
    fun heq => hzneq (congrArg Subtype.val heq)
  by_cases hone : (⟨a, ha⟩ : Subgroup.zpowers z) = 1
  · exact Or.inl (congrArg Subtype.val hone)
  · exact Or.inr (congrArg Subtype.val
      ((hunique _ hone).trans (hunique _ hzinternal).symm))

theorem commuting_distinct_involutions_four_group {z w : G}
    (hz : orderOf z = 2) (hw : orderOf w = 2)
    (hzw : Commute z w) (hne : w ≠ z) :
    IsElemAbelian 2 (Subgroup.zpowers z ⊔ Subgroup.zpowers w) ∧
      Nat.card (Subgroup.zpowers z ⊔ Subgroup.zpowers w : Subgroup G) = 4 ∧
      ∀ a ∈ (Subgroup.zpowers z ⊔ Subgroup.zpowers w : Subgroup G),
        a = 1 ∨ a = z ∨ a = w ∨ a = z * w := by
  let Z := Subgroup.zpowers z
  let W := Subgroup.zpowers w
  have hwneq : w ≠ 1 := by
    intro heq
    simp [heq] at hw
  have hwZ : w ∉ Z := by
    intro hwmem
    exact (involution_zpowers_elements hz hwmem).elim hwneq hne
  have hcommute : Z ≤ Subgroup.centralizer (W : Set G) := by
    intro a ha
    apply Subgroup.mem_centralizer_iff.mpr
    intro b hb
    rcases involution_zpowers_elements hz ha with rfl | rfl
    · simp
    · rcases involution_zpowers_elements hw hb with rfl | rfl
      · simp
      · exact hzw.symm.eq
  obtain ⟨A, hZA, hWA, hA, hcard, hAjoin⟩ :=
    commuting_disjoint_elementary_product (prime := 2)
      (firstRank := 1) (secondRank := 1) Z W
      (involution_zpowers_elementary z hz) (involution_zpowers_elementary w hw)
      ((Nat.card_zpowers z).trans hz) ((Nat.card_zpowers w).trans hw)
      hcommute (involution_zpowers_disjoint Z w hw hwZ)
  have hAeq : A = Z ⊔ W := le_antisymm hAjoin (sup_le hZA hWA)
  rw [hAeq] at hA hcard
  refine ⟨hA, by simpa using hcard, ?_⟩
  have hcomm : ∀ a : Z, ∀ b : W, Commute (Z.subtype a) (W.subtype b) := by
    intro a b
    exact (Subgroup.mem_centralizer_iff.mp (hcommute a.property)
      b b.property).symm
  let f := Z.subtype.noncommCoprod W.subtype hcomm
  have hrange : f.range = Z ⊔ W := by
    simpa only [Subgroup.subtype_range] using
      MonoidHom.noncommCoprod_range Z.subtype W.subtype hcomm
  intro a ha
  rw [← hrange] at ha
  obtain ⟨pair, rfl⟩ := ha
  change (pair.1 : G) * (pair.2 : G) = 1 ∨
    (pair.1 : G) * (pair.2 : G) = z ∨
    (pair.1 : G) * (pair.2 : G) = w ∨
    (pair.1 : G) * (pair.2 : G) = z * w
  rcases involution_zpowers_elements hz pair.1.property with hfirst | hfirst
  · rcases involution_zpowers_elements hw pair.2.property with hsecond | hsecond
    · exact Or.inl (by rw [hfirst, hsecond, one_mul])
    · exact Or.inr (Or.inr (Or.inl (by rw [hfirst, hsecond, one_mul])))
  · rcases involution_zpowers_elements hw pair.2.property with hsecond | hsecond
    · exact Or.inr (Or.inl (by rw [hfirst, hsecond, mul_one]))
    · exact Or.inr (Or.inr (Or.inr (by rw [hfirst, hsecond])))

omit [Finite G] in
theorem local_point_class_centralizer_le {H : Subgroup G} {z w : G}
    (h : InvolutionPointLocalEmbedding H z)
    (hw : w ∈ involutionPointClass z) (hwH : w ∈ H) :
    Subgroup.centralizer ({w} : Set G) ≤ H := by
  obtain ⟨a, rfl⟩ := hw
  have haH := (pointClass_conjugate_mem_iff h a).mp hwH
  intro g hg
  have hcomm := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hg
  have hfix : g⁻¹ * rightConjugateElem z a * g = rightConjugateElem z a := by
    rw [mul_assoc, ← hcomm, inv_mul_cancel_left]
  have hfixedmem : g⁻¹ * rightConjugateElem z a * g ∈ H := by
    rw [hfix]
    exact hwH
  have hag : rightConjugateElem z (a * g) ∈ H := by
    simpa only [rightConjugateElem, mul_inv_rev, mul_assoc] using hfixedmem
  have hagH := (pointClass_conjugate_mem_iff h (a * g)).mp hag
  simpa only [inv_mul_cancel_left] using H.mul_mem (H.inv_mem haH) hagH

theorem local_point_commuting_product_centralizer_le {H : Subgroup G} {z w : G}
    (h : InvolutionPointLocalEmbedding H z)
    (hw : w ∈ involutionPointClass z) (hzw : Commute z w) (hne : w ≠ z) :
    Subgroup.centralizer ({z * w} : Set G) ≤ H := by
  have hzsq : z * z = 1 := by
    simpa only [pow_two] using (orderOf_eq_prime_iff.mp h.distinguished_order).1
  have hworder := order_two_of_mem_pointClass h.distinguished_order hw
  have hwsq : w * w = 1 := by
    simpa only [pow_two] using (orderOf_eq_prime_iff.mp hworder).1
  have hproductneq : z * w ≠ 1 := by
    intro heq
    apply hne
    have heq' := congrArg (fun a : G => z * a) heq
    simpa only [← mul_assoc, hzsq, one_mul, mul_one] using heq'
  have hproductorder : orderOf (z * w) = 2 := by
    apply orderOf_eq_prime_iff.mpr
    refine ⟨?_, hproductneq⟩
    rw [hzw.mul_pow, pow_two, pow_two, hzsq, hwsq, one_mul]
  by_contra hescape
  have hnot := involution_point_product_not_mem h hproductorder
    ((Commute.refl z).mul_left hzw.symm) hescape
  have heq : (z * w) * z = w := by
    rw [mul_assoc, ← hzw.eq, ← mul_assoc, hzsq, one_mul]
  exact hnot (heq.symm ▸ hw)

theorem local_point_odd_subgroup_le_of_commuting_class
    {H : Subgroup G} {z w : G} (h : InvolutionPointLocalEmbedding H z)
    (hw : w ∈ involutionPointClass z) (hzw : Commute z w) (hne : w ≠ z)
    (X : Subgroup G) (hXodd : Odd (Nat.card X))
    (hnormalizes : Subgroup.zpowers z ⊔ Subgroup.zpowers w ≤
      Subgroup.normalizer (X : Set G)) : X ≤ H := by
  let A := Subgroup.zpowers z ⊔ Subgroup.zpowers w
  obtain ⟨hA, hAcard, hcases⟩ := commuting_distinct_involutions_four_group
    h.distinguished_order (order_two_of_mem_pointClass h.distinguished_order hw)
    hzw hne
  have hwH : w ∈ H := point_centralizer_le h
    (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hzw.symm)
  have hwcentralizer := local_point_class_centralizer_le h hw hwH
  have hproductcentralizer := local_point_commuting_product_centralizer_le h hw hzw hne
  rw [← elementary_abelian_centralizer_generation 2 1 Nat.prime_two A X hA
    (by simpa using hAcard.ge) hnormalizes (Nat.coprime_two_left.mpr hXodd)]
  apply iSup_le
  intro U
  apply iSup_le
  intro hU
  have hUcard : Nat.card U = 2 := by simpa using hU.2
  obtain ⟨a, ha⟩ := exists_prime_orderOf_dvd_card' (G := U) 2
    (by simp only [hUcard, dvd_refl])
  have haG : orderOf (a : G) = 2 := (Subgroup.orderOf_coe a).trans ha
  have haneq : (a : G) ≠ 1 := by
    intro heq
    simp [heq] at haG
  have haA : (a : G) ∈ A := hU.1 a.property
  have hcentralizer : Subgroup.centralizer (U : Set G) ≤
      Subgroup.centralizer ({(a : G)} : Set G) := by
    apply Subgroup.centralizer_le
    exact Set.singleton_subset_iff.mpr a.property
  apply (inf_le_right.trans hcentralizer).trans
  rcases hcases (a : G) haA with hone | hz | hw | hproduct
  · exact False.elim (haneq hone)
  · rw [hz]
    exact point_centralizer_le h
  · rw [hw]
    exact hwcentralizer
  · rw [hproduct]
    exact hproductcentralizer

theorem local_point_isolated_of_odd_normal_cover {H : Subgroup G} {z : G}
    (h : InvolutionPointLocalEmbedding H z) (X : Subgroup G) [X.Normal]
    (hXodd : Odd (Nat.card X)) (hcover : H ⊔ X = ⊤)
    {w : G} (hw : w ∈ involutionPointClass z) (hcomm : Commute w z) : w = z := by
  by_contra hne
  have hXH := local_point_odd_subgroup_le_of_commuting_class h hw hcomm.symm hne
    X hXodd (by rw [Subgroup.normalizer_eq_top]; exact le_top)
  have htop : (⊤ : Subgroup G) ≤ H := by
    rw [← hcover]
    exact sup_le le_rfl hXH
  exact h.proper (top_le_iff.mp htop)

theorem local_point_isolated_of_odd_core_cover {H : Subgroup G} {z : G}
    (h : InvolutionPointLocalEmbedding H z) (hcover : H ⊔ oddCore G = ⊤)
    {w : G} (hw : w ∈ involutionPointClass z) (hcomm : Commute w z) : w = z := by
  exact local_point_isolated_of_odd_normal_cover h (oddCore G)
    (CFSG.ComponentClassification.OddCore.odd_card G) hcover hw hcomm

theorem local_point_odd_core_cover_central_weakly_closed
    {H : Subgroup G} {z : G} (h : InvolutionPointLocalEmbedding H z)
    (hcover : H ⊔ oddCore G = ⊤)
    (S : Sylow 2 G) (hzS : z ∈ (S : Subgroup G)) :
    (⟨z, hzS⟩ : (S : Subgroup G)) ∈ Subgroup.center (S : Subgroup G) ∧
      ∀ g : G, g⁻¹ * z * g ∈ (S : Subgroup G) → g⁻¹ * z * g = z := by
  let zS : (S : Subgroup G) := ⟨z, hzS⟩
  have hcenter : zS ∈ Subgroup.center (S : Subgroup G) := by
    apply LocalCriterionGeometry.central_of_no_distinct_commuting_conjugate S.isPGroup zS
    intro g hcomm
    apply Subtype.ext
    apply local_point_isolated_of_odd_core_cover h hcover
      (show g.val⁻¹ * z * g.val ∈ involutionPointClass z from ⟨g.val, rfl⟩)
    exact congrArg Subtype.val hcomm.eq
  refine ⟨hcenter, ?_⟩
  intro g hg
  apply local_point_isolated_of_odd_core_cover h hcover
    (show g⁻¹ * z * g ∈ involutionPointClass z from ⟨g, rfl⟩)
  exact congrArg Subtype.val ((Subgroup.mem_center_iff.mp hcenter)
    (⟨g⁻¹ * z * g, hg⟩ : (S : Subgroup G)))

theorem local_point_odd_core_cover_sylow_class_inter
    {H : Subgroup G} {z : G} (h : InvolutionPointLocalEmbedding H z)
    (hcover : H ⊔ oddCore G = ⊤)
    (S : Sylow 2 G) (hzS : z ∈ (S : Subgroup G)) :
    involutionPointClass z ∩ (S : Set G) = {z} := by
  obtain ⟨_, hweak⟩ := local_point_odd_core_cover_central_weakly_closed h hcover S hzS
  ext w
  constructor
  · rintro ⟨⟨g, rfl⟩, hg⟩
    exact Set.mem_singleton_iff.mpr (hweak g hg)
  · intro hw
    have heq := Set.mem_singleton_iff.mp hw
    subst w
    exact ⟨distinguished_mem_pointClass z, hzS⟩

theorem local_point_odd_core_cover_zStar {G : Type} [Group G] [Finite G]
    {H : Subgroup G} {z : G} (h : InvolutionPointLocalEmbedding H z)
    (hcover : H ⊔ oddCore G = ⊤) :
    (∀ g : G, ∃ c ∈ Subgroup.centralizer ({z} : Set G),
      ∃ x ∈ oddCore G, g = c * x) ∧
      (QuotientGroup.mk z : G ⧸ oddCore G) ∈ Subgroup.center (G ⧸ oddCore G) := by
  have htwo : IsPGroup 2 (Subgroup.zpowers z) :=
    IsPGroup.of_card (n := 1)
      (by simpa only [Nat.card_zpowers, pow_one] using h.distinguished_order)
  obtain ⟨S, hS⟩ := htwo.exists_le_sylow
  have hzS := hS (Subgroup.mem_zpowers z)
  obtain ⟨hcentral, hweak⟩ :=
    local_point_odd_core_cover_central_weakly_closed h hcover S hzS
  exact CFSG.Adapters.glauberman_zStar S ⟨z, hzS⟩ hcentral
    (by simpa only [Subgroup.orderOf_mk] using h.distinguished_order) hweak

theorem local_involution_point_embedding_odd_core_cover_Zstar
    {G : Type} [Group G] [Finite G] {H : Subgroup G} {z : G}
    (h : InvolutionPointLocalEmbedding H z) (hcover : H ⊔ oddCore G = ⊤) :
    (∀ w ∈ involutionPointClass z, Commute w z → w = z) ∧
      (∀ (S : Sylow 2 G) (hzS : z ∈ (S : Subgroup G)),
        (⟨z, hzS⟩ : (S : Subgroup G)) ∈ Subgroup.center (S : Subgroup G) ∧
          involutionPointClass z ∩ (S : Set G) = {z}) ∧
      (QuotientGroup.mk z : G ⧸ oddCore G) ∈ Subgroup.center (G ⧸ oddCore G) ∧
      (∀ g : G, ∃ c ∈ Subgroup.centralizer ({z} : Set G),
        ∃ x ∈ oddCore G, g = c * x) := by
  obtain ⟨hfactor, hcentral⟩ := local_point_odd_core_cover_zStar h hcover
  refine ⟨fun _ hw hc => local_point_isolated_of_odd_core_cover h hcover hw hc,
    ?_, hcentral, hfactor⟩
  intro S hzS
  exact ⟨(local_point_odd_core_cover_central_weakly_closed h hcover S hzS).1,
    local_point_odd_core_cover_sylow_class_inter h hcover S hzS⟩

end CFSG.ProperTwoGeneratedCore
