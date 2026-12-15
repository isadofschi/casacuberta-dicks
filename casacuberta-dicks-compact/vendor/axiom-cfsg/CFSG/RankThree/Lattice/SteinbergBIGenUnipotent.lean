/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/Lattice/SteinbergBIGenUnipotent.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroups
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.KCoreOpen
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.Kempf
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedOrbitCollection
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedSimpleComplement
public import CFSG.LieType.Chevalley.KernelComponentRoots
public import CFSG.LieType.Chevalley.LangRootRankOne
public import CFSG.LieType.Chevalley.LangRootRankOneTorus
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.MinimalBorelOvergroups
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OrthogonalFixedOrbitMaps
public import CFSG.LieType.Chevalley.OrthogonalFixedOrbitRankOne
public import CFSG.LieType.Chevalley.OrthogonalFoldedWeyl
public import CFSG.LieType.Chevalley.OrthogonalSemilinearFixedRootData
public import CFSG.LieType.Chevalley.OrthogonalSemilinearFixedUnipotent
public import CFSG.LieType.Chevalley.OrthogonalUnionBruhat
public import CFSG.LieType.Chevalley.ProductInjectivity
public import CFSG.LieType.Chevalley.RankOneGaussian
public import CFSG.LieType.Chevalley.RootCharacterKernelProduct
public import CFSG.LieType.Chevalley.RootCommutatorFamily
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.ToralCentralizerQuotient
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.RootSystem.Form
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOne
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LinearAlgebra.LinearGroups.Elations
public import CFSG.LocalAnalysis.ComponentClassification.CentralTwoKernelComponents
public import CFSG.LocalAnalysis.ComponentClassification.LocalComponents
public import CFSG.LocalAnalysis.ComponentClassification.OddKernelNormalizers
public import CFSG.LocalAnalysis.ComponentClassification.OddKernelTwoComponents
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.Lattice.SteinbergBIGenFixedRootData
public import CFSG.RankThree.Lattice.SteinbergBIGenFoldedWeyl
public import CFSG.RankThree.Lattice.SteinbergBIGenOrbitMaps
public import CFSG.RankThree.Lattice.SteinbergBIGenOrbitRankOne
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.BigOperators.Ring.Finset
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
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.MinimalAxioms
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
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.End
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Algebra.Ring.Subring.Basic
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
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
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
public import Mathlib.FieldTheory.Fixed
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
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
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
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
public import Mathlib.LinearAlgebra.Projectivization.PSL.Stabilizer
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
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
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
public import Mathlib.RingTheory.Nilpotent.Exp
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
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.RankThree.Lattice

open CFSG.LieType.Chevalley
open CFSG.Blueprint.Chevalley CFSG.LieType.Steinberg.Adjoint CFSG.LocalAnalysis.ComponentInitial

namespace GenFixedRootDatum

variable {τ : Tag} {p₀ : ℕ} [Fact p₀.Prime] {k : Type} [Field k] [CharP k p₀] [IsAlgClosed k]
  {M : Type} [CommGroup M]
  (D : GenFixedRootDatum τ p₀ k M)

theorem not_isRoot_nsmul_add_nsmul_of_mem_thetaOrbit {γ : Fin τ.rank → ℤ}
    (hγ : γ ∈ kernelRoots D.χ) {α β : Fin τ.rank → ℤ} (hα : α ∈ thetaOrbit D.θ γ)
    (hβ : β ∈ thetaOrbit D.θ γ) {a b : ℕ} (ha : 1 ≤ a) (hb : 1 ≤ b) :
    ¬IsRoot τ (a • α + b • β) :=
  D.not_isRoot_nsmul_add_nsmul_of_orthogonal (D.thetaOrbit_subset_kernelRoots hγ hα).1
    (D.thetaOrbit_subset_kernelRoots hγ hβ).1 (D.orbit_orthogonal γ hγ α hα β hβ) ha hb

theorem bijOn_thetaOrbit {γ : Fin τ.rank → ℤ} (hγ : γ ∈ kernelRoots D.χ) :
    Set.BijOn D.θ (toReal '' thetaOrbit D.θ γ) (toReal '' thetaOrbit D.θ γ) := by
  have hmaps : Set.MapsTo D.θ (toReal '' thetaOrbit D.θ γ) (toReal '' thetaOrbit D.θ γ) := by
    rintro _ ⟨β, ⟨m, hm⟩, rfl⟩
    have hspec := D.thetaPowVec_spec hγ (m + 1)
    refine ⟨_, hspec.2.1, ?_⟩
    rw [hspec.1, ← hm, pow_succ', Module.End.mul_apply]
  exact (Set.Finite.injOn_iff_bijOn_of_mapsTo ((D.finite_thetaOrbit hγ).image _) hmaps).1
    D.theta_injective.injOn

theorem coe_F_mem_rootSpan_thetaOrbit {γ : Fin τ.rank → ℤ} (hγ : γ ∈ kernelRoots D.χ)
    {x : adjointGroup τ k} (hx : (x : ModGL τ k) ∈ rootSpan τ k (thetaOrbit D.θ γ)) :
    (D.F x : ModGL τ k) ∈ rootSpan τ k (thetaOrbit D.θ γ) := by
  have h := D.map_rootSpan_subgroupOf (D.thetaOrbit_subset_kernelRoots hγ) (D.bijOn_thetaOrbit hγ)
  have h1 : D.F x ∈ ((rootSpan τ k (thetaOrbit D.θ γ)).subgroupOf (adjointGroup τ k)).map
      D.F.toMonoidHom := ⟨x, Subgroup.mem_subgroupOf.2 hx, rfl⟩
  rw [h] at h1
  exact Subgroup.mem_subgroupOf.1 h1

theorem exists_fixed_block_factors {S : Set (Fin τ.rank → ℤ)} (hSΨ : S ⊆ D.posRootsJ)
    (hθS : ∀ α ∈ S, thetaOrbit D.θ α ⊆ S)
    (hclosed : ∀ α ∈ S, ∀ β ∈ S, ∀ a b : ℕ, 1 ≤ a → 1 ≤ b → IsRoot τ (a • α + b • β) →
      a • α + b • β ∈ S)
    {L : List (Set (Fin τ.rank → ℤ))} (hLnd : L.Nodup)
    (hL : ∀ Q, Q ∈ L ↔ ∃ γ ∈ S, Q = thetaOrbit D.θ γ)
    {x : adjointGroup τ k} (hx : x ∈ D.fixedRootSpan S) :
    ∃ y : Set (Fin τ.rank → ℤ) → adjointGroup τ k, (∀ Q ∈ L, y Q ∈ D.fixedRootSpan Q) ∧
      x = (L.map y).prod := by
  classical
  obtain ⟨hxU, hxF⟩ := D.mem_fixedRootSpan.1 hx
  have hSK : ∀ α ∈ S, α ∈ kernelRoots D.χ := fun α hα => (hSΨ hα).1.1
  have hSpos : ∀ α ∈ S, IsRoot τ α ∧ 0 < height α := fun α hα =>
    ⟨isRoot_of_mem_unionRoots (hSΨ hα).1, (hSΨ hα).2⟩
  have hQ : ∀ Q ∈ L, ∃ γ ∈ S, Q = thetaOrbit D.θ γ := fun Q hQ' => (hL Q).1 hQ'
  set enum : Set (Fin τ.rank → ℤ) → List (Fin τ.rank → ℤ) :=
    fun Q => if h : Q.Finite then h.toFinset.toList else [] with henumdef
  have henum : ∀ Q ∈ L, (enum Q).Nodup ∧ ∀ α, α ∈ enum Q ↔ α ∈ Q := fun Q hQ' => by
    obtain ⟨γ, hγ, rfl⟩ := hQ Q hQ'
    have hfin := D.finite_thetaOrbit (hSK γ hγ)
    simp only [henumdef, dite_eq_left_of_eq_true (eq_true hfin)]
    exact ⟨Finset.nodup_toList _, fun α => Finset.mem_toList.trans hfin.mem_toFinset⟩
  have horb : ∀ Q ∈ L, ∀ α ∈ Q, thetaOrbit D.θ α = Q := fun Q hQ' α hα => by
    obtain ⟨γ, hγ, rfl⟩ := hQ Q hQ'
    exact D.thetaOrbit_eq_of_mem (hSK γ hγ) hα
  set l := L.flatMap enum with hl
  have hlnd : l.Nodup := by
    refine List.nodup_flatMap.2 ⟨fun Q hQ' => (henum Q hQ').1, ?_⟩
    refine hLnd.imp_of_mem fun hQ₁ hQ₂ hne => ?_
    rw [Function.onFun, List.disjoint_left]
    intro α h₁ h₂
    exact hne ((horb _ hQ₁ α ((henum _ hQ₁).2 α |>.1 h₁)).symm.trans
      (horb _ hQ₂ α ((henum _ hQ₂).2 α |>.1 h₂)))
  have hlmem : ∀ α, α ∈ l ↔ α ∈ S := fun α => by
    rw [hl, List.mem_flatMap]
    constructor
    · rintro ⟨Q, hQ', hα⟩
      obtain ⟨γ, hγ, rfl⟩ := hQ Q hQ'
      exact hθS γ hγ ((henum _ hQ').2 α |>.1 hα)
    · intro hα
      have hQ' : thetaOrbit D.θ α ∈ L := (hL _).2 ⟨α, hα, rfl⟩
      exact ⟨_, hQ', (henum _ hQ').2 α |>.2 (self_mem_thetaOrbit _ α)⟩
  obtain ⟨c, hc⟩ := exists_list_prod_pinnedX_eq k hSpos hclosed hlnd hlmem hxU
  have hprod : ∀ e : (Fin τ.rank → ℤ) → k, (l.map fun α => pinnedX τ k α (e α)).prod =
      (L.map fun Q => ((enum Q).map fun α => pinnedX τ k α (e α)).prod).prod := fun e => by
    rw [hl, List.map_flatMap, list_prod_flatMap]
  set y : Set (Fin τ.rank → ℤ) → adjointGroup τ k := fun Q =>
    ⟨((enum Q).map fun α => pinnedX τ k α (c α)).prod, Subgroup.list_prod_mem _ fun z hz => by
      obtain ⟨α, -, rfl⟩ := List.mem_map.1 hz
      exact pinnedX_mem_adjointGroup α (c α)⟩ with hy
  have hxy : x = (L.map y).prod := by
    apply Subtype.ext
    rw [← hc, hprod, Subgroup.val_list_prod, List.map_map]
    rfl
  have hyU : ∀ Q ∈ L, ((y Q : adjointGroup τ k) : ModGL τ k) ∈ rootSpan τ k Q := fun Q hQ' =>
    list_map_prod_pinnedX_mem_rootSpan k (fun α hα => (henum Q hQ').2 α |>.1 hα) c
  have hFy : ∀ Q ∈ L, ∃ d : (Fin τ.rank → ℤ) → k,
      ((enum Q).map fun α => pinnedX τ k α (d α)).prod = (D.F (y Q) : ModGL τ k) := by
    intro Q hQ'
    obtain ⟨γ, hγ, rfl⟩ := hQ Q hQ'
    have hγK := hSK γ hγ
    refine exists_list_prod_pinnedX_eq k (fun α hα => hSpos α (hθS γ hγ hα))
      (fun α hα β hβ a b ha hb hr =>
        absurd hr (D.not_isRoot_nsmul_add_nsmul_of_mem_thetaOrbit hγK hα hβ ha hb))
      (henum _ hQ').1 (henum _ hQ').2 (D.coe_F_mem_rootSpan_thetaOrbit hγK (hyU _ hQ'))
  choose! d hd using hFy
  set d' : (Fin τ.rank → ℤ) → k := fun α => d (thetaOrbit D.θ α) α with hd'
  have hblock : ∀ Q ∈ L, ∀ e e' : (Fin τ.rank → ℤ) → k, (∀ α ∈ Q, e α = e' α) →
      ((enum Q).map fun α => pinnedX τ k α (e α)).prod =
        ((enum Q).map fun α => pinnedX τ k α (e' α)).prod := fun Q hQ' e e' h =>
    congrArg List.prod (List.map_congr_left fun α hα => by rw [h α ((henum Q hQ').2 α |>.1 hα)])
  have hFd : ∀ Q ∈ L, ((enum Q).map fun α => pinnedX τ k α (d' α)).prod =
      (D.F (y Q) : ModGL τ k) := fun Q hQ' => by
    rw [← hd Q hQ']
    exact hblock Q hQ' _ _ fun α hα => by
      show d (thetaOrbit D.θ α) α = d Q α
      rw [horb Q hQ' α hα]
  have hFx : (D.F x : ModGL τ k) = (l.map fun α => pinnedX τ k α (d' α)).prod := by
    rw [hprod, hxy, map_list_prod, Subgroup.val_list_prod, List.map_map, List.map_map]
    exact congrArg List.prod (List.map_congr_left fun Q hQ' => (hFd Q hQ').symm)
  have hcoord := pinnedX_list_prod_injective l hlnd (fun α hα => hSpos α ((hlmem α).1 hα)) d' c
    (by rw [← hFx, hxF, hc])
  have hyF : ∀ Q ∈ L, D.F (y Q) = y Q := fun Q hQ' => Subtype.ext (by
    rw [← hFd Q hQ']
    show _ = ((enum Q).map fun α => pinnedX τ k α (c α)).prod
    exact hblock Q hQ' _ _ fun α hα => hcoord α ((hlmem α).2 (by
      obtain ⟨γ, hγ, rfl⟩ := hQ Q hQ'
      exact hθS γ hγ hα)))
  exact ⟨y, fun Q hQ' => D.mem_fixedRootSpan.2 ⟨hyU Q hQ', hyF Q hQ'⟩, hxy⟩

theorem mem_orbitGroup_of_mem_fixedRootSpan {S : Set (Fin τ.rank → ℤ)} (hSΨ : S ⊆ D.posRootsJ)
    (hθS : ∀ α ∈ S, thetaOrbit D.θ α ⊆ S)
    (hclosed : ∀ α ∈ S, ∀ β ∈ S, ∀ a b : ℕ, 1 ≤ a → 1 ≤ b → IsRoot τ (a • α + b • β) →
      a • α + b • β ∈ S)
    {x : adjointGroup τ k} (hx : x ∈ D.fixedRootSpan S) : (x : ModGL τ k) ∈ D.orbitGroup := by
  have hSfin : S.Finite := D.finite_roots.subset fun α hα => (hSΨ hα).1
  have h𝒪fin : ((thetaOrbit D.θ) '' S).Finite := hSfin.image _
  obtain ⟨y, hy, hxy⟩ := D.exists_fixed_block_factors hSΨ hθS hclosed
    (Finset.nodup_toList h𝒪fin.toFinset) (fun Q => by
      rw [Finset.mem_toList, Set.Finite.mem_toFinset]
      exact ⟨fun ⟨γ, hγ, e⟩ => ⟨γ, hγ, e.symm⟩, fun ⟨γ, hγ, e⟩ => ⟨γ, hγ, e.symm⟩⟩) hx
  rw [hxy, Subgroup.val_list_prod, List.map_map]
  refine Subgroup.list_prod_mem _ fun z hz => ?_
  obtain ⟨Q, hQ', rfl⟩ := List.mem_map.1 hz
  obtain ⟨γ, hγ, rfl⟩ := (Set.Finite.mem_toFinset h𝒪fin).1 (Finset.mem_toList.1 hQ')
  exact D.fixedRootSpan_thetaOrbit_subset_orbitGroup (hSΨ hγ).1 ⟨y _, hy _ hQ', rfl⟩

end GenFixedRootDatum

namespace GenFixedRootDatum

variable {τ : Tag} {p₀ : ℕ} [Fact p₀.Prime] {k : Type} [Field k] [CharP k p₀] [IsAlgClosed k]
  {M : Type} [CommGroup M]
  (D : GenFixedRootDatum τ p₀ k M)

omit [IsAlgClosed k] in
theorem entrywise_rootSL2 (σ : k →+* k) {β : Fin τ.rank → ℤ} (hβ : IsRoot τ β) (A : SL2 k) :
    Units.map (entrywiseHom σ) (rootSL2 τ k β A) =
      rootSL2 τ k β (Matrix.SpecialLinearGroup.map σ A) :=
  OrthogonalSemilinearFixedRootDatum.entrywise_rootSL2 σ hβ A

omit [IsAlgClosed k] in
theorem rootSpan_singleton (δ : Fin τ.rank → ℤ) : rootSpan τ k {δ} = rootSubgroup τ k δ :=
  OrthogonalSemilinearFixedRootDatum.rootSpan_singleton δ

omit [IsAlgClosed k] in
theorem map_conj_rootSubgroup_of_mem_monomialSubgroup {n : ModGL τ k}
    (hn : n ∈ monomialSubgroup τ k) {δ : Fin τ.rank → ℤ} (hδ : IsRoot τ δ) :
    (rootSubgroup τ k δ).map (MulAut.conj n).toMonoidHom =
      rootSubgroup τ k (weylQuotientHom τ k ⟨n, hn⟩ • δ) :=
  OrthogonalSemilinearFixedRootDatum.map_conj_rootSubgroup_of_mem_monomialSubgroup hn hδ

theorem rootSpanJ_le_closure :
    D.rootSpanJ ≤ Subgroup.closure (⋃ β ∈ D.simpleRootsJ, Set.range (rootSL2 τ k β)) := by
  set C := Subgroup.closure (⋃ β ∈ D.simpleRootsJ, Set.range (rootSL2 τ k β)) with hC
  have hL : ∀ β ∈ D.simpleRootsJ, rootRankOneGroup τ k β ≤ C := fun β hβ => by
    rintro _ ⟨A, rfl⟩
    exact Subgroup.subset_closure (Set.mem_biUnion hβ ⟨A, rfl⟩)
  have hroot : ∀ β ∈ D.simpleRootsJ, IsRoot τ β := fun β hβ =>
    isRoot_of_mem_unionSimpleRoots (D.mem_simpleRootsJ_iff.1 hβ)
  have hU : ∀ β ∈ D.simpleRootsJ, rootSubgroup τ k β ≤ C := fun β hβ => by
    refine le_trans ?_ (hL β hβ)
    rw [(exceptional_Lang_root_rank_one_torus_transport τ k (hroot β hβ)).1]
    exact le_sup_left
  have hstep : ∀ γ ∈ D.simpleRootsJ, ∀ δ, IsRoot τ δ → rootSubgroup τ k δ ≤ C →
      rootSubgroup τ k (rootReflection γ • δ) ≤ C := by
    intro γ hγ δ hδ hδC
    obtain ⟨hN, hw⟩ :=
      (exceptional_Lang_root_rank_one_torus_transport τ k (hroot γ hγ)).2.2.1 1
    have hnC : rootWeylSL2 τ k γ 1 ∈ C := hL γ hγ ⟨_, rfl⟩
    have h := map_conj_rootSubgroup_of_mem_monomialSubgroup hN hδ
    rw [hw] at h
    rw [← h]
    rintro _ ⟨y, hy, rfl⟩
    exact mul_mem (mul_mem hnC (hδC hy)) (inv_mem hnC)
  have hW : ∀ w ∈ D.weylJ, ∀ δ, IsRoot τ δ → rootSubgroup τ k δ ≤ C →
      rootSubgroup τ k (w • δ) ≤ C := by
    intro w hw
    induction hw using Subgroup.closure_induction'' with
    | mem x hx =>
      obtain ⟨γ, hγ, rfl⟩ := hx
      exact hstep γ hγ
    | inv_mem x hx =>
      obtain ⟨γ, hγ, rfl⟩ := hx
      rw [rootReflection_inv (hroot γ hγ)]
      exact hstep γ hγ
    | one => exact fun δ _ h => by rwa [one_smul]
    | mul x y _ _ hx hy =>
      exact fun δ hδ h => by
        rw [mul_smul]
        exact hx _ (IsRoot.smul hδ y) (hy δ hδ h)
  refine iSup₂_le fun α hα => ?_
  obtain ⟨w, hw, β, hβ, rfl⟩ := exists_smul_unionSimpleRoot hα
  have hβ' : β ∈ D.simpleRootsJ := D.mem_simpleRootsJ_iff.2 hβ
  exact hW w (D.weylJ_eq ▸ hw) β (hroot β hβ') (hU β hβ')

theorem coe_F_pow_rootSL2 {β : Fin τ.rank → ℤ} (hβ : β ∈ unionSimpleRoots D.χ Set.univ)
    (A : SL2 k) (m : ℕ) {x : adjointGroup τ k} (hx : (x : ModGL τ k) = rootSL2 τ k β A) :
    ((D.F ^ m) x : ModGL τ k) = rootSL2 τ k (thetaPowVec D.θ m β)
      (Matrix.SpecialLinearGroup.map (iterateFrobenius k p₀ (D.e * m)) A) := by
  have hβK : β ∈ kernelRoots D.χ := by
    obtain ⟨i, -, hi⟩ := hβ
    exact (simpleRoots_subset hi).1
  have hΔ : ∀ j, thetaPowVec D.θ j β ∈ unionSimpleRoots D.χ Set.univ := fun j =>
    thetaOrbit_subset_of_mapsTo D.bijOn_simpleRoots.mapsTo hβ (D.thetaPowVec_spec hβK j).2.1
  induction m with
  | zero =>
    rw [pow_zero, MulAut.one_apply, hx, D.map_frobenius_zero,
      thetaPowVec_eq (by rw [pow_zero, Module.End.one_apply])]
  | succ m ih =>
    have hθ : D.θ (toReal (thetaPowVec D.θ m β)) = toReal (thetaPowVec D.θ (m + 1) β) := by
      rw [(D.thetaPowVec_spec hβK m).1, (D.thetaPowVec_spec hβK (m + 1)).1, pow_succ',
        Module.End.mul_apply]
    rw [pow_succ', MulAut.mul_apply, D.map_rootSL2 _ (hΔ m) _ hθ _ _ ih,
      D.map_frobenius_map_frobenius]

theorem exists_F_pow_eq_entrywise :
    ∃ n, 0 < n ∧ ∀ x : adjointGroup τ k, (x : ModGL τ k) ∈ D.rootSpanJ →
      ((D.F ^ n) x : ModGL τ k) =
        Units.map (entrywiseHom (iterateFrobenius k p₀ (D.e * n))) (x : ModGL τ k) := by
  obtain ⟨n, hn, hper⟩ := D.exists_pow_eq_on_kernelRoots
  refine ⟨n, hn, fun x hx => ?_⟩
  set σ := iterateFrobenius k p₀ (D.e * n)
  have hCadj : Subgroup.closure (⋃ β ∈ D.simpleRootsJ, Set.range (rootSL2 τ k β)) ≤
      adjointGroup τ k := by
    rw [Subgroup.closure_le]
    intro g hg
    obtain ⟨β, -, A, rfl⟩ := Set.mem_iUnion₂.1 hg
    exact rootSL2_mem_adjointGroup _ _
  have key : ∀ g (hg : g ∈ Subgroup.closure (⋃ β ∈ D.simpleRootsJ, Set.range (rootSL2 τ k β))),
      ((D.F ^ n) ⟨g, hCadj hg⟩ : ModGL τ k) = Units.map (entrywiseHom σ) g := by
    intro g hg
    induction hg using Subgroup.closure_induction with
    | mem g hg =>
      obtain ⟨β, hβ, A, rfl⟩ := Set.mem_iUnion₂.1 hg
      have hβK := D.mem_kernelRoots_of_mem_simpleRootsJ hβ
      rw [D.coe_F_pow_rootSL2 hβ.1 A n rfl,
        thetaPowVec_eq (hper β hβK).symm, entrywise_rootSL2 σ
          (isRoot_of_mem_unionSimpleRoots (D.mem_simpleRootsJ_iff.1 hβ))]
    | one =>
      have h1 : (⟨1, hCadj (one_mem _)⟩ : adjointGroup τ k) = 1 := rfl
      rw [h1, map_one, map_one]
      rfl
    | mul g h hg hh ihg ihh =>
      have e : (⟨g * h, hCadj (mul_mem hg hh)⟩ : adjointGroup τ k) =
          ⟨g, hCadj hg⟩ * ⟨h, hCadj hh⟩ := rfl
      rw [e, map_mul, Subgroup.coe_mul, ihg, ihh, map_mul]
    | inv g hg ihg =>
      have e : (⟨g⁻¹, hCadj (inv_mem hg)⟩ : adjointGroup τ k) = (⟨g, hCadj hg⟩)⁻¹ := rfl
      rw [e, map_inv, Subgroup.coe_inv, ihg, map_inv]
  exact key _ (D.rootSpanJ_le_closure hx)

theorem finite_entrywise_fixed {N : ℕ} (hN : 0 < N) :
    {g : ModGL τ k | Units.map (entrywiseHom (iterateFrobenius k p₀ N)) g = g}.Finite :=
  OrthogonalSemilinearFixedRootDatum.finite_entrywise_fixed hN

theorem F_pow_eq_self {x : adjointGroup τ k} (hx : D.F x = x) (m : ℕ) : (D.F ^ m) x = x := by
  induction m with
  | zero => rfl
  | succ m ih => rw [pow_succ', MulAut.mul_apply, ih, hx]

theorem finite_fixedGroup : Finite D.fixedGroup := by
  obtain ⟨n, hn, hFn⟩ := D.exists_F_pow_eq_entrywise
  have hfin := finite_entrywise_fixed (τ := τ) (k := k) (p₀ := p₀) (N := D.e * n)
    (Nat.mul_pos D.one_le_e hn)
  have : Finite ↥{g : ModGL τ k |
      Units.map (entrywiseHom (iterateFrobenius k p₀ (D.e * n))) g = g} := hfin.to_subtype
  have hmem : ∀ x : D.fixedGroup, ((x : adjointGroup τ k) : ModGL τ k) ∈
      {g : ModGL τ k | Units.map (entrywiseHom (iterateFrobenius k p₀ (D.e * n))) g = g} := by
    rintro ⟨x, hx⟩
    obtain ⟨hxS, hxF⟩ := Subgroup.mem_inf.1 hx
    show Units.map (entrywiseHom (iterateFrobenius k p₀ (D.e * n))) (x : ModGL τ k) = x
    rw [← hFn x (Subgroup.mem_subgroupOf.1 hxS), D.F_pow_eq_self hxF]
  exact Finite.of_injective (fun x : D.fixedGroup => (⟨_, hmem x⟩ : ↥{g : ModGL τ k |
      Units.map (entrywiseHom (iterateFrobenius k p₀ (D.e * n))) g = g}))
    fun x y h => Subtype.ext (Subtype.ext (by
      have := congrArg Subtype.val h
      exact this))

end GenFixedRootDatum

end CFSG.RankThree.Lattice
