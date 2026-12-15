/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentInitial/OrthogonalSplitCoverLift.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.GL83LieDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ComponentInitial.BinarySymplecticSixCoverCore
public import CFSG.LocalAnalysis.ComponentInitial.LinearCoverRoots
public import CFSG.LocalAnalysis.ComponentInitial.LinearFieldFourRoots
public import CFSG.LocalAnalysis.ComponentInitial.LinearFlagElation
public import CFSG.LocalAnalysis.ComponentInitial.MatrixExtensionAlternating
public import CFSG.LocalAnalysis.ComponentInitial.MatrixExtensionBasic
public import CFSG.LocalAnalysis.ComponentInitial.MatrixExtensionSymmetric
public import CFSG.Open.GLADefs
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.Classical2.CentralLiftCommutator
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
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
public import Mathlib.Algebra.BigOperators.Ring.Nat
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
public import Mathlib.Algebra.Group.End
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
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.End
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
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Pow.NNReal
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.CategoryTheory.Action.Concrete
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Set.Card.Arithmetic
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
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.Geometry.Euclidean.Volume.Basic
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
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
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
public import Mathlib.LinearAlgebra.Basis.Fin
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.BilinearForm.Properties
public import Mathlib.LinearAlgebra.BilinearMap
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
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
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
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.QuadraticForm.Basic
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Star
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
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
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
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
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Measurability.Init
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.FixedPointCandidate
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Candidate
public import TauCeti.GroupTheory.SpecificGroups.CFSG.TypeA.Agreement
public import TauCeti.LinearAlgebra.BilinearForm.Isometry
public import TauCeti.LinearAlgebra.BilinearForm.SymplecticBasis
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Basic
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection

public section

namespace CFSG.LocalAnalysis.ComponentInitial.OrthogonalSplit

open Subgroup BinarySymplecticSix
open scoped commutatorElement Pointwise

theorem ker_le_of_sylow_le_map {E G : Type*} [Group E] [Group G] [Finite E]
    [Group.IsPerfect E] (η : E →* G) (hη : Function.Surjective η) (hC : η.ker ≤ Subgroup.center E)
    (h2 : IsPGroup 2 η.ker) (S : Sylow 2 G) (P₀ : Subgroup E)
    (hS : (S : Subgroup G) ≤ P₀.map η) : η.ker ≤ P₀ := by
  have hker : ∀ z, η z = 1 → z ∈ center E := fun z hz => hC hz
  have comm_eq : ∀ {a a' b b' : E}, η a = η a' → η b = η b' → ⁅a, b⁆ = ⁅a', b'⁆ :=
    fun ha hb => LinearCover.HeisenbergRoots.commutatorElement_eq_of_map_eq η hker ha hb
  obtain ⟨P, hP, hzP⟩ := LinearCover.exists_sylow_map_eq_twoPart_le η hη hC S
  have hlift : ∀ g ∈ (P : Subgroup E), ∃ p ∈ P₀, η p = η g := fun g hg => by
    have h1 : η g ∈ (P : Subgroup E).map η := mem_map_of_mem η hg
    rw [hP] at h1
    obtain ⟨p, hp, hpg⟩ := mem_map.mp (hS h1)
    exact ⟨p, hp, hpg⟩
  have hPP : ⁅(P : Subgroup E), (P : Subgroup E)⁆ ≤ P₀ := by
    rw [commutator_le]
    intro g₁ hg₁ g₂ hg₂
    obtain ⟨p₁, hp₁, h₁⟩ := hlift g₁ hg₁
    obtain ⟨p₂, hp₂, h₂⟩ := hlift g₂ hg₂
    rw [comm_eq h₁.symm h₂.symm, commutatorElement_def]
    exact mul_mem (mul_mem (mul_mem hp₁ hp₂) (inv_mem hp₁)) (inv_mem hp₂)
  intro z hz
  obtain ⟨k, hk⟩ := h2 ⟨z, hz⟩
  have hk' : z ^ 2 ^ k = 1 := congrArg Subtype.val hk
  exact hPP (hzP z hz ⟨k, hk'⟩)

theorem ker_le_of_lifts {E X : Type*} [Group E] [Group X] [Finite E] [Group.IsPerfect E]
    {θ : E →* X} (hθ : Function.Surjective θ) (hC : θ.ker ≤ Subgroup.center E)
    (h2 : IsPGroup 2 θ.ker) (C₀ : Subgroup E) (V UR : Subgroup X) (S : Sylow 2 X)
    (hS : ∀ g ∈ (S : Subgroup X), ∃ a ∈ UR, ∃ b ∈ V, g = a * b) (hVUR : UR ⊓ V = ⊥)
    (V' Ũ : Subgroup E) (hŨN : Ũ ≤ Subgroup.normalizer (V' : Set E)) (hV' : ∀ v ∈ V', θ v ∈ V)
    (hŨ : ∀ u ∈ Ũ, θ u ∈ UR) (hV'surj : ∀ b ∈ V, ∃ v ∈ V', θ v = b)
    (hŨsurj : ∀ a ∈ UR, ∃ u ∈ Ũ, θ u = a) (hV'ker : ∀ v ∈ V', θ v = 1 → v ∈ C₀)
    (hŨker : ∀ u ∈ Ũ, θ u = 1 → u ∈ C₀) : θ.ker ≤ C₀ := by
  have hP₀ : ((Ũ ⊔ V' : Subgroup E) : Set E) = (Ũ : Set E) * (V' : Set E) :=
    Subgroup.coe_mul_of_left_le_normalizer_right Ũ V' hŨN
  have hSle : (S : Subgroup X) ≤ (Ũ ⊔ V').map θ := by
    intro g hg
    obtain ⟨a, ha, b, hb, rfl⟩ := hS g hg
    obtain ⟨u, hu, rfl⟩ := hŨsurj a ha
    obtain ⟨v, hv, rfl⟩ := hV'surj b hb
    exact ⟨u * v, Subgroup.mul_mem _ (Subgroup.mem_sup_left hu) (Subgroup.mem_sup_right hv),
      map_mul θ u v⟩
  intro z hz
  have hzP := ker_le_of_sylow_le_map θ hθ hC h2 S _ hSle hz
  rw [← SetLike.mem_coe, hP₀, Set.mem_mul] at hzP
  obtain ⟨u, hu, v, hv, rfl⟩ := hzP
  have huv : θ u * θ v = 1 := by rw [← map_mul]; exact hz
  have hθu : θ u = (θ v)⁻¹ := eq_inv_of_mul_eq_one_left huv
  have hbot : θ u ∈ UR ⊓ V :=
    Subgroup.mem_inf.mpr ⟨hŨ u hu, by rw [hθu]; exact inv_mem (hV' v hv)⟩
  rw [hVUR, Subgroup.mem_bot] at hbot
  have hθv : θ v = 1 := by rw [hbot, eq_comm, inv_eq_one] at hθu; exact hθu
  exact mul_mem (hŨker u hu hbot) (hV'ker v hv hθv)

section LeviLift

variable {E X : Type*} [Group E] [Group X] (θ : E →* X) (R : Subgroup X)

@[expose] def leviLift : Subgroup E :=
  ⁅R.comap θ, R.comap θ⁆

theorem leviLift_le_comap : leviLift θ R ≤ R.comap θ :=
  Subgroup.commutator_le_self _

theorem map_leviLift (hθ : Function.Surjective θ) [Group.IsPerfect R] :
    (leviLift θ R).map θ = R := by
  rw [leviLift, Subgroup.map_commutator, Subgroup.map_comap_eq_self_of_surjective hθ,
    Subgroup.commutator_eq_self]

theorem comap_le_leviLift_sup_ker (hθ : Function.Surjective θ) [Group.IsPerfect R] :
    R.comap θ ≤ leviLift θ R ⊔ θ.ker := by
  intro x hx
  have hxR : θ x ∈ (leviLift θ R).map θ := by rw [map_leviLift θ R hθ]; exact hx
  obtain ⟨y, hy, hyx⟩ := hxR
  have hk : y⁻¹ * x ∈ θ.ker := by
    rw [MonoidHom.mem_ker, map_mul, map_inv, hyx, inv_mul_cancel]
  have := Subgroup.mul_mem_sup hy hk
  rwa [mul_inv_cancel_left] at this

theorem isPerfect_leviLift (hθ : Function.Surjective θ) (hC : θ.ker ≤ Subgroup.center E)
    [Group.IsPerfect R] : Group.IsPerfect (leviLift θ R) := by
  have h := comap_le_leviLift_sup_ker θ R hθ
  exact Subgroup.isPerfect_iff.mpr (le_antisymm (Subgroup.commutator_le_self _)
    ((Subgroup.commutator_mono h h).trans (commutator_sup_le hC)))

@[expose] def leviLiftHom : leviLift θ R →* R :=
  (θ.comp (leviLift θ R).subtype).codRestrict R fun f => leviLift_le_comap θ R f.2

theorem coe_leviLiftHom (f : leviLift θ R) : (leviLiftHom θ R f : X) = θ f :=
  rfl

theorem leviLiftHom_surjective (hθ : Function.Surjective θ) [Group.IsPerfect R] :
    Function.Surjective (leviLiftHom θ R) := by
  rintro ⟨r, hr⟩
  rw [← map_leviLift θ R hθ] at hr
  obtain ⟨f, hf, hfr⟩ := hr
  exact ⟨⟨f, hf⟩, Subtype.ext hfr⟩

theorem leviLiftHom_eq_one_iff (f : leviLift θ R) : leviLiftHom θ R f = 1 ↔ θ f = 1 :=
  ⟨fun h => congrArg Subtype.val h, fun h => Subtype.ext h⟩

theorem leviLiftHom_ker_le_center (hC : θ.ker ≤ Subgroup.center E) :
    (leviLiftHom θ R).ker ≤ Subgroup.center (leviLift θ R) := fun f hf =>
  Subgroup.mem_center_iff.mpr fun g =>
    Subtype.ext (Subgroup.mem_center_iff.mp (hC ((leviLiftHom_eq_one_iff θ R f).mp hf)) g)

theorem isPGroup_leviLiftHom_ker (h2 : IsPGroup 2 θ.ker) : IsPGroup 2 (leviLiftHom θ R).ker := by
  intro k
  obtain ⟨n, hn⟩ := h2 ⟨((k : leviLift θ R) : E), (leviLiftHom_eq_one_iff θ R k).mp k.2⟩
  refine ⟨n, Subtype.ext (Subtype.ext ?_)⟩
  have := congrArg Subtype.val hn
  simpa using this

end LeviLift

section Radical

variable {E X Γ A : Type*} [Group E] [Group X] [Group Γ] [AddGroup A] {θ : E →* X}
  (hθ : Function.Surjective θ) (hC : θ.ker ≤ Subgroup.center E) (ρ : Γ →* X)
  {τ : Multiplicative A →* X} (hτ : Function.Injective τ) {f : Γ → A → A}
  (hf : ∀ g a, ρ g * τ (Multiplicative.ofAdd a) * (ρ g)⁻¹ = τ (Multiplicative.ofAdd (f g a)))

@[expose] def preRad (θ : E →* X) (τ : Multiplicative A →* X) : Subgroup E :=
  τ.range.comap θ

@[expose] noncomputable def piRad (θ : E →* X) (hτ : Function.Injective τ) :
    preRad θ τ →* Multiplicative A :=
  (MonoidHom.ofInjective hτ).symm.toMonoidHom.comp
    ((θ.comp (preRad θ τ).subtype).codRestrict _ fun x => x.2)

theorem tau_piRad (x : preRad θ τ) : τ (piRad θ hτ x) = θ x := by
  have h := (MonoidHom.ofInjective hτ).apply_symm_apply ⟨θ x, x.2⟩
  exact congrArg Subtype.val h

theorem piRad_eq_one_iff (x : preRad θ τ) : piRad θ hτ x = 1 ↔ θ x = 1 := by
  rw [← tau_piRad hτ x]
  exact ⟨fun h => by rw [h, map_one], fun h => hτ (by rw [h, map_one])⟩

include hθ in
theorem piRad_surjective : Function.Surjective (piRad θ hτ) := by
  intro a
  obtain ⟨y, hy⟩ := hθ (τ a)
  exact ⟨⟨y, ⟨a, hy.symm⟩⟩, hτ (by rw [tau_piRad]; exact hy)⟩

include hC in
theorem piRad_ker_le_center : (piRad θ hτ).ker ≤ Subgroup.center (preRad θ τ) := fun c hc =>
  Subgroup.mem_center_iff.mpr fun g =>
    Subtype.ext (Subgroup.mem_center_iff.mp (hC ((piRad_eq_one_iff hτ c).mp hc)) g)

include hf in
theorem liftConj_mem_preRad (g : Γ) {y : E} (hy : y ∈ preRad θ τ) :
    liftConj hθ hC (ρ g) y ∈ preRad θ τ := by
  obtain ⟨a, ha⟩ := hy
  refine ⟨Multiplicative.ofAdd (f g a.toAdd), ?_⟩
  rw [← hf, map_liftConj_apply hθ hC (ρ g) y, ← ha, ofAdd_toAdd]

@[expose] noncomputable def actRad : Γ →* MulAut (preRad θ τ) :=
  restrictAct ((liftConj hθ hC).comp ρ) (preRad θ τ) fun g _ hy =>
    liftConj_mem_preRad hθ hC ρ hf g hy

theorem coe_actRad_of_map_eq {g : Γ} {u : E} (hu : θ u = ρ g) (x : preRad θ τ) :
    ((actRad hθ hC ρ hf g x : preRad θ τ) : E) = u * x * u⁻¹ := by
  change liftConj hθ hC (ρ g) x = u * x * u⁻¹
  rw [← hu, liftConj_apply, MulAut.conj_apply]

theorem piRad_actRad (g : Γ) (x : preRad θ τ) :
    (piRad θ hτ (actRad hθ hC ρ hf g x)).toAdd = f g (piRad θ hτ x).toAdd := by
  have h : τ (piRad θ hτ (actRad hθ hC ρ hf g x)) =
      τ (Multiplicative.ofAdd (f g (piRad θ hτ x).toAdd)) := by
    rw [tau_piRad, ← hf, ofAdd_toAdd, tau_piRad]
    exact map_liftConj_apply hθ hC (ρ g) x
  exact congrArg Multiplicative.toAdd (hτ h)

theorem actRad_apply_of_mem_ker (g : Γ) {c : preRad θ τ} (hc : c ∈ (piRad θ hτ).ker) :
    actRad hθ hC ρ hf g c = c :=
  Subtype.ext (liftConj_apply_of_mem_ker hθ hC (ρ g) ((piRad_eq_one_iff hτ c).mp hc))

theorem mem_normalizer_of_actRad_mem {V' : Subgroup E} (hV' : V' ≤ preRad θ τ)
    (hinv : ∀ (g : Γ) (x : preRad θ τ), (x : E) ∈ V' →
      ((actRad hθ hC ρ hf g x : preRad θ τ) : E) ∈ V') {g : Γ} {u : E} (hu : θ u = ρ g) :
    u ∈ Subgroup.normalizer (V' : Set E) := by
  rw [Subgroup.mem_normalizer_iff]
  intro y
  constructor
  · intro hy
    have := hinv g ⟨y, hV' hy⟩ hy
    rwa [coe_actRad_of_map_eq hθ hC ρ hf hu] at this
  · intro hy
    have hu' : θ u⁻¹ = ρ g⁻¹ := by rw [map_inv, map_inv, hu]
    have := hinv g⁻¹ ⟨u * y * u⁻¹, hV' hy⟩ hy
    rwa [coe_actRad_of_map_eq hθ hC ρ hf hu', show u⁻¹ * (u * y * u⁻¹) * u⁻¹⁻¹ = y by group]
      at this

end Radical

end CFSG.LocalAnalysis.ComponentInitial.OrthogonalSplit
