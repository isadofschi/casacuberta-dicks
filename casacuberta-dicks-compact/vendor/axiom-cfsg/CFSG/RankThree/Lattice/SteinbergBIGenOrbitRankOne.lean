/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/Lattice/SteinbergBIGenOrbitRankOne.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedOrbitParameters
public import CFSG.LieType.Chevalley.GraphFixedOrbitParametrization
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.KernelComponentLength
public import CFSG.LieType.Chevalley.KernelComponentRoots
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OrthogonalFixedOrbitMaps
public import CFSG.LieType.Chevalley.OrthogonalFixedOrbitRankOne
public import CFSG.LieType.Chevalley.OrthogonalFoldedWeyl
public import CFSG.LieType.Chevalley.OrthogonalSemilinearFixedRootData
public import CFSG.LieType.Chevalley.OrthogonalUnionBruhat
public import CFSG.LieType.Chevalley.RankOneGaussian
public import CFSG.LieType.Chevalley.RootCharacterKernelProduct
public import CFSG.LieType.Chevalley.RootOps.Check
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SignKernelSimpleWeyl
public import CFSG.LieType.Chevalley.ToralCentralizerQuotient
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOne
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.Universal.RootData
public import CFSG.LinearAlgebra.LinearGroups.Elations
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.Lattice.SteinbergBIGenFixedRootData
public import CFSG.RankThree.Lattice.SteinbergBIGenFoldedWeyl
public import CFSG.RankThree.Lattice.SteinbergBIGenOrbitMaps
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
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

theorem map_conj_fixedRootSpan {w : WeylGroup τ} {x : adjointGroup τ k}
    (hxN : (x : ModGL τ k) ∈ monomialSubgroup τ k) (hxw : weylQuotientHom τ k ⟨_, hxN⟩ = w)
    (hxF : D.F x = x) {S : Set (Fin τ.rank → ℤ)} (hS : ∀ γ ∈ S, IsRoot τ γ) :
    (D.fixedRootSpan S).map (MulAut.conj x).toMonoidHom =
      D.fixedRootSpan ((fun γ => w • γ) '' S) := by
  have h1 := map_conj_rootSpan_of_mem_monomialSubgroup hxN hS
  rw [hxw] at h1
  ext z
  constructor
  · rintro ⟨y, hy, rfl⟩
    obtain ⟨hyU, hyF⟩ := D.mem_fixedRootSpan.1 hy
    refine D.mem_fixedRootSpan.2 ⟨?_, ?_⟩
    · rw [← h1]
      exact ⟨y, hyU, rfl⟩
    · show D.F (x * y * x⁻¹) = x * y * x⁻¹
      rw [map_mul, map_mul, map_inv, hxF, hyF]
  · intro hz
    obtain ⟨hzU, hzF⟩ := D.mem_fixedRootSpan.1 hz
    rw [← h1] at hzU
    obtain ⟨y', hy', hyz⟩ := hzU
    refine ⟨x⁻¹ * z * x, D.mem_fixedRootSpan.2 ⟨?_, ?_⟩, ?_⟩
    · have e : ((x⁻¹ * z * x : adjointGroup τ k) : ModGL τ k) = y' := by
        rw [Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv, ← hyz]
        show (x : ModGL τ k)⁻¹ * ((x : ModGL τ k) * y' * (x : ModGL τ k)⁻¹) * x = y'
        group
      rw [e]
      exact hy'
    · rw [map_mul, map_mul, map_inv, hxF, hzF]
    · show x * (x⁻¹ * z * x) * x⁻¹ = z
      group

theorem exists_mulEquiv_fixedRootSpan {w : WeylGroup τ} {x : adjointGroup τ k}
    (hxN : (x : ModGL τ k) ∈ monomialSubgroup τ k) (hxw : weylQuotientHom τ k ⟨_, hxN⟩ = w)
    (hxF : D.F x = x) {S : Set (Fin τ.rank → ℤ)} (hS : ∀ γ ∈ S, IsRoot τ γ) :
    ∃ e : D.fixedRootSpan S ≃* D.fixedRootSpan ((fun γ => w • γ) '' S),
      ∀ y, (e y : adjointGroup τ k) = x * y * x⁻¹ :=
  ⟨((MulAut.conj x).subgroupMap (D.fixedRootSpan S)).trans
    (MulEquiv.subgroupCongr (D.map_conj_fixedRootSpan hxN hxw hxF hS)), fun _ => rfl⟩

end GenFixedRootDatum

namespace GenFixedRootDatum

variable {τ : Tag} {p₀ : ℕ} [Fact p₀.Prime] {k : Type} [Field k] [CharP k p₀] [IsAlgClosed k]
  {M : Type} [CommGroup M]
  (D : GenFixedRootDatum τ p₀ k M)

theorem range_orbitX {O : Set (Fin τ.rank → ℤ)} (hO : O ∈ D.orbits) :
    Set.range (D.orbitX O) = Subtype.val '' (D.fixedRootSpan O : Set (adjointGroup τ k)) := by
  ext g
  constructor
  · rintro ⟨c, rfl⟩
    exact ⟨_, D.orbitX_mem_fixedRootSpan hO c, rfl⟩
  · rintro ⟨y, hy, rfl⟩
    exact D.exists_orbitX_eq hO hy

theorem orbitN_fixed {O : Set (Fin τ.rank → ℤ)} (hO : O ∈ D.orbits) :
    D.F ⟨D.orbitN O, D.orbitMap_mem_adjointGroup O _⟩ =
      ⟨D.orbitN O, D.orbitMap_mem_adjointGroup O _⟩ :=
  D.F_orbitMap hO _ rfl

theorem orbitY_eq {O : Set (Fin τ.rank → ℤ)} (hO : O ∈ D.orbits) (c : D.orbitField O) :
    D.orbitY O c = D.orbitN O * D.orbitX O (-c) * (D.orbitN O)⁻¹ := by
  have h := congrArg (D.orbitMapHom hO) (vSL_eq c)
  rw [map_mul, map_mul, map_inv] at h
  exact h

theorem neg_image_eq {O : Set (Fin τ.rank → ℤ)} (hO : O ∈ D.orbits) :
    (fun γ => setReflection O • γ) '' O = (fun γ => -γ) '' O :=
  D.image_setReflection_self hO

theorem range_orbitY {O : Set (Fin τ.rank → ℤ)} (hO : O ∈ D.orbits) :
    Set.range (D.orbitY O) =
      Subtype.val '' (D.fixedRootSpan ((fun γ => -γ) '' O) : Set (adjointGroup τ k)) := by
  set xN : adjointGroup τ k := ⟨D.orbitN O, D.orbitMap_mem_adjointGroup O _⟩ with hxN
  have hmap := D.map_conj_fixedRootSpan (x := xN) (D.orbitN_mem_monomialSubgroup hO).1
    (D.weylQuotientHom_orbitN hO) (D.orbitN_fixed hO) (S := O)
    (fun γ hγ => D.isRoot_of_mem_orbits hO hγ)
  rw [D.neg_image_eq hO] at hmap
  rw [← hmap]
  ext g
  constructor
  · rintro ⟨c, rfl⟩
    refine ⟨xN * ⟨D.orbitX O (-c), D.orbitMap_mem_adjointGroup O _⟩ * xN⁻¹,
      ⟨_, D.orbitX_mem_fixedRootSpan hO (-c), rfl⟩, ?_⟩
    rw [D.orbitY_eq hO]
    rfl
  · rintro ⟨_, ⟨y, hy, rfl⟩, rfl⟩
    obtain ⟨c, hc⟩ := D.exists_orbitX_eq hO hy
    refine ⟨-c, ?_⟩
    rw [D.orbitY_eq hO, neg_neg, hc]
    rfl

@[expose] def IsOrbitLift (n : ModGL τ k) (w : WeylGroup τ) : Prop :=
  ∃ l, D.IsOrbitWord l ∧ orbitWordProd l = w ∧ n = (l.map D.orbitN).prod

theorem exists_isOrbitLift {w : WeylGroup τ} (hw : w ∈ D.fixedWeyl) : ∃ n, D.IsOrbitLift n w := by
  obtain ⟨l, hl, e⟩ := D.mem_fixedWeyl_iff_exists_word.1 hw
  exact ⟨_, l, hl, e, rfl⟩

theorem isOrbitLift_spec {n : ModGL τ k} {w : WeylGroup τ} (h : D.IsOrbitLift n w) :
    n ∈ D.orbitGroup ∧ (∃ hn : n ∈ monomialSubgroup τ k, weylQuotientHom τ k ⟨n, hn⟩ = w) ∧
      ∃ x : adjointGroup τ k, (x : ModGL τ k) = n ∧ D.F x = x := by
  obtain ⟨l, hl, rfl, rfl⟩ := h
  have key : ∀ l : List (Set (Fin τ.rank → ℤ)), D.IsOrbitWord l →
      (l.map D.orbitN).prod ∈ D.orbitGroup ∧ (l.map D.orbitN).prod ∈ monomialSubgroup τ k ∧
        MapsRootLines (l.map D.orbitN).prod (orbitWordProd l) ∧
          ∃ x : adjointGroup τ k, (x : ModGL τ k) = (l.map D.orbitN).prod ∧ D.F x = x := by
    intro l hl
    induction l with
    | nil =>
      refine ⟨one_mem _, one_mem _, by simpa [orbitWordProd] using mapsRootLines_one, 1, rfl,
        map_one _⟩
    | cons O l ih =>
      have hO := hl O List.mem_cons_self
      obtain ⟨h1, h2, h3, x, hx, hxF⟩ := ih fun P hP => hl P (List.mem_cons_of_mem _ hP)
      rw [List.map_cons, List.prod_cons, orbitWordProd_cons]
      refine ⟨mul_mem (D.orbitMap_mem_orbitGroup hO _) h1,
        mul_mem (D.orbitN_mem_monomialSubgroup hO).1 h2,
        (D.orbitN_mem_monomialSubgroup hO).2.mul h3,
        ⟨D.orbitN O, D.orbitMap_mem_adjointGroup O _⟩ * x, by rw [Subgroup.coe_mul, hx], ?_⟩
      rw [map_mul, D.orbitN_fixed hO, hxF]
  obtain ⟨h1, h2, h3, h4⟩ := key l hl
  exact ⟨h1, ⟨h2, weylQuotientHom_eq h3⟩, h4⟩

theorem exists_fixedWeyl_eqOn {u : WeylGroup τ}
    (hu : u ∈ Subgroup.closure ((fun β => setReflection (thetaOrbit D.θ β)) ''
      unionSimpleRoots D.χ Set.univ)) :
    ∃ u' ∈ D.fixedWeyl, ∀ γ ∈ D.roots, u • γ = u' • γ := by
  induction hu using Subgroup.closure_induction with
  | mem x hx =>
    obtain ⟨β, hβ, rfl⟩ := hx
    by_cases hβΨ : β ∈ D.roots
    · exact ⟨_, D.setReflection_mem_fixedWeyl (D.thetaOrbit_mem_orbits ⟨hβ, hβΨ⟩),
        fun _ _ => rfl⟩
    · refine ⟨1, one_mem _, fun γ hγ => ?_⟩
      obtain ⟨i, -, hβi⟩ := hβ
      have hβK : β ∈ kernelRoots D.χ := (simpleRoots_subset hβi).1
      have hfin := D.finite_thetaOrbit hβK
      show setReflection (thetaOrbit D.θ β) • γ = 1 • γ
      rw [D.setReflection_thetaOrbit_eq_list_prod hβK (Finset.nodup_toList hfin.toFinset)
        (fun δ => Finset.mem_toList.trans hfin.mem_toFinset), one_smul]
      refine reflectionWordProd_smul_of_forall_iform_eq_zero
        (fun δ hδ => (D.thetaOrbit_subset_kernelRoots hβK
          ((Finset.mem_toList.trans hfin.mem_toFinset).1 hδ)).1) fun δ hδ => ?_
      have hδO := (Finset.mem_toList.trans hfin.mem_toFinset).1 hδ
      have hδK := D.thetaOrbit_subset_kernelRoots hβK hδO
      have hδΨ : δ ∉ D.roots := fun h =>
        hβΨ (D.thetaOrbit_subset_roots h (D.mem_thetaOrbit_symm hβK hδO))
      obtain ⟨j, hj, hγj⟩ := mem_unionRoots_iff.1 hγ
      have hδc : δ ∈ componentRoots D.χ ⟦⟨δ, hδK⟩⟧ := ⟨hδK, rfl⟩
      refine iform_eq_zero_of_mem_componentRoots (fun h => hδΨ ⟨hδK, ?_⟩) hδc hγj
      rw [h]
      exact hj
  | one => exact ⟨1, one_mem _, fun _ _ => rfl⟩
  | mul x y _ _ hx hy =>
    obtain ⟨x', hx', hxe⟩ := hx
    obtain ⟨y', hy', hye⟩ := hy
    refine ⟨x' * y', mul_mem hx' hy', fun γ hγ => ?_⟩
    rw [mul_smul, mul_smul, hye γ hγ, hxe _ (smul_mem_unionRoots
      (D.mem_unionWeylGroup_of_mem_fixedWeyl hy') hγ)]
  | inv x _ hx =>
    obtain ⟨x', hx', hxe⟩ := hx
    refine ⟨x'⁻¹, inv_mem hx', fun γ hγ => ?_⟩
    have h := hxe _ (smul_mem_unionRoots (D.mem_unionWeylGroup_of_mem_fixedWeyl (inv_mem hx')) hγ)
    rw [smul_inv_smul] at h
    calc x⁻¹ • γ = x⁻¹ • (x • (x'⁻¹ • γ)) := by rw [h]
      _ = x'⁻¹ • γ := inv_smul_smul x _

theorem exists_fixedWeyl_image_eq {α : Fin τ.rank → ℤ} (hα : α ∈ D.roots) :
    ∃ w ∈ D.fixedWeyl, ∃ O ∈ D.orbits, (fun γ => w • γ) '' O = thetaOrbit D.θ α := by
  obtain ⟨u, hu, β, hβ, huα⟩ := D.orbit_reflection α hα.1
  obtain ⟨u', hu', hue⟩ := D.exists_fixedWeyl_eqOn hu
  have himg : (fun γ => u' • γ) '' thetaOrbit D.θ α = thetaOrbit D.θ β := by
    rw [← huα]
    exact Set.image_congr fun γ hγ => (hue γ (D.thetaOrbit_subset_roots hα hγ)).symm
  have hβΨ : β ∈ D.roots := by
    have h1 : β ∈ (fun γ => u' • γ) '' thetaOrbit D.θ α := by
      rw [himg]
      exact self_mem_thetaOrbit _ _
    obtain ⟨γ, hγ, rfl⟩ := h1
    exact smul_mem_unionRoots (D.mem_unionWeylGroup_of_mem_fixedWeyl hu')
      (D.thetaOrbit_subset_roots hα hγ)
  refine ⟨u'⁻¹, inv_mem hu', thetaOrbit D.θ β, D.thetaOrbit_mem_orbits ⟨hβ, hβΨ⟩, ?_⟩
  rw [← himg, Set.image_image]
  simp only [inv_smul_smul, Set.image_id']

theorem fixedRootSpan_thetaOrbit_subset_orbitGroup {α : Fin τ.rank → ℤ} (hα : α ∈ D.roots) :
    Subtype.val '' (D.fixedRootSpan (thetaOrbit D.θ α) : Set (adjointGroup τ k)) ⊆
      D.orbitGroup := by
  obtain ⟨w, hw, O, hO, hwO⟩ := D.exists_fixedWeyl_image_eq hα
  obtain ⟨n, hn⟩ := D.exists_isOrbitLift hw
  obtain ⟨hnC, ⟨hnN, hnw⟩, x, rfl, hxF⟩ := D.isOrbitLift_spec hn
  have hmap := D.map_conj_fixedRootSpan hnN hnw hxF (S := O)
    (fun γ hγ => D.isRoot_of_mem_orbits hO hγ)
  rw [hwO] at hmap
  rw [← hmap]
  rintro _ ⟨_, ⟨y, hy, rfl⟩, rfl⟩
  obtain ⟨c, hc⟩ := D.exists_orbitX_eq hO hy
  show (x : ModGL τ k) * y * (x : ModGL τ k)⁻¹ ∈ D.orbitGroup
  rw [← hc]
  exact mul_mem (mul_mem hnC (D.orbitMap_mem_orbitGroup hO _)) (inv_mem hnC)

end GenFixedRootDatum

namespace GenFixedRootDatum

variable {τ : Tag} {p₀ : ℕ} [Fact p₀.Prime] {k : Type} [Field k] [CharP k p₀] [IsAlgClosed k]
  {M : Type} [CommGroup M]
  (D : GenFixedRootDatum τ p₀ k M)

theorem exists_orbitFixedHom {O : Set (Fin τ.rank → ℤ)} (hO : O ∈ D.orbits) :
    ∃ R : SL2 (D.orbitField O) →* D.fixedGroup,
      ∀ A, (((R A : D.fixedGroup) : adjointGroup τ k) : ModGL τ k) = D.orbitMap O A :=
  ⟨D.orbitFixedHom hO, D.coe_orbitFixedHom hO⟩

theorem exists_mulEquiv_fixedRootSpan_thetaOrbit {α : Fin τ.rank → ℤ} {w : WeylGroup τ}
    {O : Set (Fin τ.rank → ℤ)} (hO : O ∈ D.orbits) (hwO : (fun γ => w • γ) '' O = thetaOrbit D.θ α)
    {n : ModGL τ k} (hn : D.IsOrbitLift n w) {x : adjointGroup τ k} (hx : (x : ModGL τ k) = n) :
    ∃ e : D.fixedRootSpan O ≃* D.fixedRootSpan (thetaOrbit D.θ α),
      ∀ y, (e y : adjointGroup τ k) = x * y * x⁻¹ := by
  subst hx
  obtain ⟨-, ⟨hN, hw⟩, x', hx', hx'F⟩ := D.isOrbitLift_spec hn
  have hxx : x' = x := Subtype.ext hx'
  subst hxx
  rw [← hwO]
  exact D.exists_mulEquiv_fixedRootSpan hN hw hx'F (fun γ hγ => D.isRoot_of_mem_orbits hO hγ)

end GenFixedRootDatum

end CFSG.RankThree.Lattice
