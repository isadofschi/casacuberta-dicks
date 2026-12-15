/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/Lattice/SteinbergBIGenBruhat.lean`.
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
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.KCoreOpen
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.BorelWeylIntersection
public import CFSG.LieType.Chevalley.BruhatCellFactorization
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedOrbitParameters
public import CFSG.LieType.Chevalley.GraphFixedOrbitParametrization
public import CFSG.LieType.Chevalley.GraphFixedRankOneImage
public import CFSG.LieType.Chevalley.GraphFixedRankOneScalar
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.KernelComponentLength
public import CFSG.LieType.Chevalley.KernelComponentRoots
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OrthogonalFixedOrbitMaps
public import CFSG.LieType.Chevalley.OrthogonalFixedOrbitRankOne
public import CFSG.LieType.Chevalley.OrthogonalFoldedWeyl
public import CFSG.LieType.Chevalley.OrthogonalSemilinearFixedBruhat
public import CFSG.LieType.Chevalley.OrthogonalSemilinearFixedCells
public import CFSG.LieType.Chevalley.OrthogonalSemilinearFixedRootData
public import CFSG.LieType.Chevalley.OrthogonalSemilinearFixedUnipotent
public import CFSG.LieType.Chevalley.OrthogonalUnionBruhat
public import CFSG.LieType.Chevalley.RankOneGaussian
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.ToralCentralizerQuotient
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.RootSystem.Form
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOne
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.Universal.RootData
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
public import CFSG.RankThree.Lattice.SteinbergBIGenCells
public import CFSG.RankThree.Lattice.SteinbergBIGenFixedRootData
public import CFSG.RankThree.Lattice.SteinbergBIGenFoldedWeyl
public import CFSG.RankThree.Lattice.SteinbergBIGenOrbitMaps
public import CFSG.RankThree.Lattice.SteinbergBIGenOrbitRankOne
public import CFSG.RankThree.Lattice.SteinbergBIGenUnipotent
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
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
open scoped Pointwise

namespace GenFixedRootDatum

variable {τ : Tag} {p₀ : ℕ} [Fact p₀.Prime] {k : Type} [Field k] [CharP k p₀] [IsAlgClosed k]
  {M : Type} [CommGroup M]
  (D : GenFixedRootDatum τ p₀ k M)

theorem orbitTorus_le_orbitBorel : D.orbitTorus ≤ D.orbitBorel := fun _ ht =>
  ⟨ht.1, torusGroup_le_borelGroup ht.2⟩

theorem inv_mul_mem_orbitTorus {n n' : ModGL τ k} {w : WeylGroup τ} (hn : D.IsOrbitLift n w)
    (hn' : D.IsOrbitLift n' w) : n⁻¹ * n' ∈ D.orbitTorus := by
  obtain ⟨hnC, ⟨hN, hw⟩, -⟩ := D.isOrbitLift_spec hn
  obtain ⟨hnC', ⟨hN', hw'⟩, -⟩ := D.isOrbitLift_spec hn'
  refine Subgroup.mem_inf.2 ⟨mul_mem (inv_mem hnC) hnC',
    mem_torusGroup_of_mapsRootLines_one (mul_mem (inv_mem hN) hN') ?_⟩
  have h1 := mapsRootLines_weylQuotientHom (⟨n, hN⟩ : monomialSubgroup τ k)
  have h2 := mapsRootLines_weylQuotientHom (⟨n', hN'⟩ : monomialSubgroup τ k)
  rw [hw] at h1
  rw [hw'] at h2
  simpa using h1.inv.mul h2

theorem fixedCell_eq_of_isOrbitLift {n n' : ModGL τ k} {w : WeylGroup τ}
    (hn : D.IsOrbitLift n w) (hn' : D.IsOrbitLift n' w) : D.fixedCell n = D.fixedCell n' := by
  have ht := D.orbitTorus_le_orbitBorel (D.inv_mul_mem_orbitTorus hn hn')
  ext g
  rw [mem_fixedCell, mem_fixedCell]
  constructor
  · rintro ⟨b, hb, b', hb', rfl⟩
    exact ⟨b, hb, (n⁻¹ * n')⁻¹ * b', mul_mem (inv_mem ht) hb', by group⟩
  · rintro ⟨b, hb, b', hb', rfl⟩
    exact ⟨b, hb, (n⁻¹ * n') * b', mul_mem ht hb', by group⟩

theorem isOrbitLift_orbitN {O : Set (Fin τ.rank → ℤ)} (hO : O ∈ D.orbits) :
    D.IsOrbitLift (D.orbitN O) (setReflection O) :=
  ⟨[O], fun P hP => by rw [List.mem_singleton.1 hP]; exact hO, by simp [orbitWordProd],
    by simp⟩

theorem isOrbitLift_orbitN_mul {O : Set (Fin τ.rank → ℤ)} (hO : O ∈ D.orbits) {n : ModGL τ k}
    {w : WeylGroup τ} (hn : D.IsOrbitLift n w) :
    D.IsOrbitLift (D.orbitN O * n) (setReflection O * w) := by
  obtain ⟨l, hl, hlw, rfl⟩ := hn
  exact ⟨O :: l, IsOrbitWord.cons hO hl, by rw [orbitWordProd_cons, hlw], by simp⟩

theorem orbitX_mem_orbitBorel {O : Set (Fin τ.rank → ℤ)} (hO : O ∈ D.orbits)
    (c : D.orbitField O) : D.orbitX O c ∈ D.orbitBorel :=
  ⟨D.orbitMap_mem_orbitGroup hO _, Subgroup.mem_sup_right (rootSpan_le_posUnipotent
    (fun _ hα => ⟨D.isRoot_of_mem_orbits hO hα, (D.mem_posRootsJ_of_mem_orbits hO hα).2⟩)
    (D.orbitX_mem_rootSpan hO c))⟩

theorem orbitH_mem_orbitBorel {O : Set (Fin τ.rank → ℤ)} (hO : O ∈ D.orbits)
    (t : (D.orbitField O)ˣ) : D.orbitH O t ∈ D.orbitBorel :=
  D.orbitTorus_le_orbitBorel ⟨D.orbitMap_mem_orbitGroup hO _, D.orbitH_mem_torusGroup hO t⟩

theorem orbitX_zero (O : Set (Fin τ.rank → ℤ)) : D.orbitX O 0 = 1 := by
  rw [orbitX, uSL_zero_eq_one, D.orbitMap_one]

theorem inv_conj_mem_fixedRootSpan {w : WeylGroup τ} {x : adjointGroup τ k}
    (hx : D.IsOrbitLift (x : ModGL τ k) w) (hxF : D.F x = x) {S : Set (Fin τ.rank → ℤ)}
    (hS : ∀ γ ∈ S, IsRoot τ γ) {y : adjointGroup τ k} (hy : y ∈ D.fixedRootSpan S) :
    x⁻¹ * y * x ∈ D.fixedRootSpan ((fun γ => w⁻¹ • γ) '' S) := by
  obtain ⟨-, ⟨hN, hw⟩, -⟩ := D.isOrbitLift_spec hx
  have hN' : ((x⁻¹ : adjointGroup τ k) : ModGL τ k) ∈ monomialSubgroup τ k := inv_mem hN
  have hw' : weylQuotientHom τ k ⟨_, hN'⟩ = w⁻¹ := by
    have e : (⟨_, hN'⟩ : monomialSubgroup τ k) = (⟨_, hN⟩ : monomialSubgroup τ k)⁻¹ := rfl
    rw [e, map_inv, hw]
  have hxF' : D.F x⁻¹ = x⁻¹ := by rw [map_inv, hxF]
  have hmap := D.map_conj_fixedRootSpan hN' hw' hxF' hS
  rw [← hmap]
  exact ⟨y, hy, by rw [MulEquiv.coe_toMonoidHom, MulAut.conj_apply, inv_inv]⟩

theorem fixedRootSpan_le_fixedUnipotentM {S : Set (Fin τ.rank → ℤ)} (hS : S ⊆ D.posRootsJ)
    {y : adjointGroup τ k} (hy : y ∈ D.fixedRootSpan S) : (y : ModGL τ k) ∈ D.fixedUnipotentM :=
  ⟨y, D.mem_fixedUnipotent.2 ⟨rootSpan_mono hS (D.mem_fixedRootSpan.1 hy).1,
    (D.mem_fixedRootSpan.1 hy).2⟩, rfl⟩

theorem image_subset_posRootsJ_of_not_subset {w : WeylGroup τ} (hw : w ∈ D.fixedWeyl)
    {O : Set (Fin τ.rank → ℤ)} (hO : O ∈ D.orbits)
    (h : ¬(fun γ => w • γ) '' O ⊆ negRoots D.roots) : (fun γ => w • γ) '' O ⊆ D.posRootsJ := by
  obtain ⟨β, hβ⟩ := D.nonempty_of_mem_orbits hO
  have hpos := (D.not_image_subset_negRoots_iff hw hO hβ).1 h
  rw [D.eq_thetaOrbit_of_mem_orbits hO hβ,
    D.image_smul_thetaOrbit hw (D.mem_roots_of_mem_orbits hO hβ)]
  exact D.thetaOrbit_subset_posRootsJ hpos

theorem conj_orbitX_mem_fixedUnipotentM {w : WeylGroup τ} {O : Set (Fin τ.rank → ℤ)}
    (hO : O ∈ D.orbits)
    (hpos : (fun γ => w⁻¹ • γ) '' O ⊆ D.posRootsJ) {x : adjointGroup τ k}
    (hx : D.IsOrbitLift (x : ModGL τ k) w) (hxF : D.F x = x) (c : D.orbitField O) :
    (x : ModGL τ k)⁻¹ * D.orbitX O c * x ∈ D.fixedUnipotentM := by
  have h := D.inv_conj_mem_fixedRootSpan hx hxF (fun γ hγ => D.isRoot_of_mem_orbits hO hγ)
    (D.orbitX_mem_fixedRootSpan hO c)
  exact D.fixedRootSpan_le_fixedUnipotentM hpos h

theorem conj_orbitY_mem_fixedUnipotentM {w : WeylGroup τ} {O : Set (Fin τ.rank → ℤ)}
    (hO : O ∈ D.orbits)
    (hneg : (fun γ => w⁻¹ • γ) '' O ⊆ negRoots D.roots) {x : adjointGroup τ k}
    (hx : D.IsOrbitLift (x : ModGL τ k) w) (hxF : D.F x = x) (c : D.orbitField O) :
    (x : ModGL τ k)⁻¹ * D.orbitY O c * x ∈ D.fixedUnipotentM := by
  have hY : (⟨D.orbitY O c, D.orbitMap_mem_adjointGroup O _⟩ : adjointGroup τ k) ∈
      D.fixedRootSpan ((fun γ => -γ) '' O) := by
    have h1 : D.orbitY O c ∈ Set.range (D.orbitY O) := ⟨c, rfl⟩
    rw [D.range_orbitY hO] at h1
    obtain ⟨y, hy, hye⟩ := h1
    have e : y = ⟨D.orbitY O c, D.orbitMap_mem_adjointGroup O _⟩ := Subtype.ext hye
    rwa [← e]
  have h := D.inv_conj_mem_fixedRootSpan hx hxF (S := (fun γ => -γ) '' O) (by
    rintro _ ⟨γ, hγ, rfl⟩
    exact IsRoot.neg (D.isRoot_of_mem_orbits hO hγ)) hY
  refine D.fixedRootSpan_le_fixedUnipotentM ?_ h
  rintro _ ⟨_, ⟨γ, hγ, rfl⟩, rfl⟩
  have h1 := hneg ⟨γ, hγ, rfl⟩
  show w⁻¹ • -γ ∈ D.posRootsJ
  rw [smul_neg]
  exact h1

end GenFixedRootDatum

namespace GenFixedRootDatum

variable {τ : Tag} {p₀ : ℕ} [Fact p₀.Prime] {k : Type} [Field k] [CharP k p₀] [IsAlgClosed k]
  {M : Type} [CommGroup M]
  (D : GenFixedRootDatum τ p₀ k M)

theorem fixedRootSpan_mono {S S' : Set (Fin τ.rank → ℤ)} (h : S ⊆ S') :
    D.fixedRootSpan S ≤ D.fixedRootSpan S' := fun _ hy =>
  D.mem_fixedRootSpan.2 ⟨rootSpan_mono h (D.mem_fixedRootSpan.1 hy).1, (D.mem_fixedRootSpan.1 hy).2⟩

theorem exists_fixedUnipotent_eq_mul {O : Set (Fin τ.rank → ℤ)} (hO : O ∈ D.orbits)
    {u : adjointGroup τ k} (hu : u ∈ D.fixedUnipotent) :
    ∃ u' ∈ D.fixedRootSpan (D.posRootsJ \ O), ∃ c : D.orbitField O,
      (u : ModGL τ k) = u' * D.orbitX O c := by
  classical
  have hfin : ((thetaOrbit D.θ) '' D.posRootsJ).Finite :=
    (D.finite_roots.subset (t := D.posRootsJ) fun _ h => h.1).image _
  set L₀ := (hfin.toFinset.toList).filter (fun Q => Q ≠ O) with hL₀
  have hOmem : ∃ γ ∈ D.posRootsJ, O = thetaOrbit D.θ γ :=
    ⟨orbitRoot O, D.mem_posRootsJ_of_mem_orbits hO (D.orbitRoot_mem hO),
      D.eq_thetaOrbit_orbitRoot hO⟩
  have hmemL₀ : ∀ Q, Q ∈ L₀ ↔ (∃ γ ∈ D.posRootsJ, Q = thetaOrbit D.θ γ) ∧ Q ≠ O := fun Q => by
    rw [hL₀, List.mem_filter, Finset.mem_toList, Set.Finite.mem_toFinset, decide_eq_true_iff]
    exact and_congr_left fun _ =>
      ⟨fun ⟨γ, hγ, e⟩ => ⟨γ, hγ, e.symm⟩, fun ⟨γ, hγ, e⟩ => ⟨γ, hγ, e.symm⟩⟩
  have hLnd : (L₀ ++ [O]).Nodup := by
    rw [List.nodup_append]
    refine ⟨(Finset.nodup_toList _).filter _, List.nodup_singleton O, ?_⟩
    intro Q hQ P hP hQP
    rw [List.mem_singleton] at hP
    subst hP
    exact ((hmemL₀ Q).1 hQ).2 hQP
  have hL : ∀ Q, Q ∈ L₀ ++ [O] ↔ ∃ γ ∈ D.posRootsJ, Q = thetaOrbit D.θ γ := fun Q => by
    rw [List.mem_append, List.mem_singleton, hmemL₀]
    constructor
    · rintro (⟨h, -⟩ | rfl)
      · exact h
      · exact hOmem
    · intro h
      by_cases hQO : Q = O
      · exact Or.inr hQO
      · exact Or.inl ⟨h, hQO⟩
  have hu' : u ∈ D.fixedRootSpan D.posRootsJ := D.mem_fixedRootSpan.2 (D.mem_fixedUnipotent.1 hu)
  obtain ⟨y, hy, hyu⟩ := D.exists_fixed_block_factors le_rfl
    (fun _ h => D.thetaOrbit_subset_posRootsJ h) D.posRootsJ_closed hLnd hL hu'
  rw [List.map_append, List.prod_append, List.map_singleton, List.prod_singleton] at hyu
  obtain ⟨c, hc⟩ := D.exists_orbitX_eq hO (hy O (by simp))
  refine ⟨(L₀.map y).prod, Subgroup.list_prod_mem _ fun z hz => ?_, c, ?_⟩
  · obtain ⟨Q, hQ, rfl⟩ := List.mem_map.1 hz
    obtain ⟨⟨γ, hγ, rfl⟩, hQO⟩ := (hmemL₀ _).1 hQ
    refine D.fixedRootSpan_mono (S := thetaOrbit D.θ γ) (S' := D.posRootsJ \ O)
      (fun δ hδ => ⟨D.thetaOrbit_subset_posRootsJ hγ hδ, fun hδO => hQO ?_⟩)
      (hy _ (List.mem_append_left _ hQ))
    rw [D.eq_thetaOrbit_of_mem_orbits hO hδO, D.thetaOrbit_eq_of_mem hγ.1.1 hδ]
  · rw [hyu, Subgroup.coe_mul, hc]

theorem image_setReflection_posRootsJ_sdiff {O : Set (Fin τ.rank → ℤ)} (hO : O ∈ D.orbits) :
    (fun γ => setReflection O • γ) '' (D.posRootsJ \ O) = D.posRootsJ \ O := by
  apply Set.Subset.antisymm
  · rintro _ ⟨α, ⟨hα, hαO⟩, rfl⟩
    exact D.setReflection_smul_mem_posRootsJ hO hα hαO
  · intro α ⟨hα, hαO⟩
    refine ⟨setReflection O • α, D.setReflection_smul_mem_posRootsJ hO hα hαO, ?_⟩
    simp only [smul_smul, D.setReflection_mul_self hO, one_smul]

theorem conj_orbitN_mem_fixedRootSpan {O : Set (Fin τ.rank → ℤ)} (hO : O ∈ D.orbits)
    {y : adjointGroup τ k} (hy : y ∈ D.fixedRootSpan (D.posRootsJ \ O)) :
    (⟨D.orbitN O, D.orbitMap_mem_adjointGroup O _⟩ : adjointGroup τ k) * y *
      (⟨D.orbitN O, D.orbitMap_mem_adjointGroup O _⟩ : adjointGroup τ k)⁻¹ ∈
        D.fixedRootSpan (D.posRootsJ \ O) := by
  have hmap := D.map_conj_fixedRootSpan (x := ⟨D.orbitN O, D.orbitMap_mem_adjointGroup O _⟩)
    (D.orbitN_mem_monomialSubgroup hO).1 (D.weylQuotientHom_orbitN hO) (D.orbitN_fixed hO)
    (S := D.posRootsJ \ O) (fun γ hγ => isRoot_of_mem_unionRoots hγ.1.1)
  rw [D.image_setReflection_posRootsJ_sdiff hO] at hmap
  rw [← hmap]
  exact ⟨y, hy, rfl⟩

theorem conj_orbitN_mem_orbitTorus {O : Set (Fin τ.rank → ℤ)} (hO : O ∈ D.orbits)
    {t : ModGL τ k} (ht : t ∈ D.orbitTorus) :
    D.orbitN O * t * (D.orbitN O)⁻¹ ∈ D.orbitTorus := by
  have hN := D.orbitMap_mem_orbitGroup hO WSL
  refine Subgroup.mem_inf.2 ⟨mul_mem (mul_mem hN (Subgroup.mem_inf.1 ht).1) (inv_mem hN), ?_⟩
  exact (Subgroup.mem_normalizer_iff.1 (D.orbitN_mem_normalizer hO) t).1 (Subgroup.mem_inf.1 ht).2

theorem exists_of_mem_fixedCell_mul {O : Set (Fin τ.rank → ℤ)} (hO : O ∈ D.orbits)
    {n : ModGL τ k} {g : ModGL τ k} (hg : g ∈ D.fixedCell (D.orbitN O) * D.fixedCell n) :
    ∃ b ∈ D.orbitBorel, ∃ c : D.orbitField O, ∃ b' ∈ D.orbitBorel,
      g = b * D.orbitN O * D.orbitX O c * n * b' := by
  obtain ⟨g₁, hg₁, g₂, hg₂, rfl⟩ := hg
  obtain ⟨b₁, hb₁, b₂, hb₂, rfl⟩ := D.mem_fixedCell.1 hg₁
  obtain ⟨b₃, hb₃, b₄, hb₄, rfl⟩ := D.mem_fixedCell.1 hg₂
  have hb : b₂ * b₃ ∈ (D.orbitTorus : Set (ModGL τ k)) * (D.fixedUnipotentM : Set (ModGL τ k)) := by
    rw [← D.coe_orbitBorel_eq_mul]
    exact mul_mem hb₂ hb₃
  obtain ⟨t, ht, _, ⟨u, hu, rfl⟩, htu⟩ := hb
  obtain ⟨u', hu', c, huc⟩ := D.exists_fixedUnipotent_eq_mul hO hu
  set xN : adjointGroup τ k := ⟨D.orbitN O, D.orbitMap_mem_adjointGroup O _⟩ with hxN
  have h1 := D.conj_orbitN_mem_fixedRootSpan hO hu'
  have h2 : ((xN * u' * xN⁻¹ : adjointGroup τ k) : ModGL τ k) ∈ D.orbitBorel :=
    D.fixedUnipotentM_le_orbitBorel (D.fixedRootSpan_le_fixedUnipotentM
      (S := D.posRootsJ \ O) (fun _ hα => hα.1) h1)
  have h3 := D.orbitTorus_le_orbitBorel (D.conj_orbitN_mem_orbitTorus hO ht)
  refine ⟨b₁ * (D.orbitN O * t * (D.orbitN O)⁻¹) *
      ((xN * u' * xN⁻¹ : adjointGroup τ k) : ModGL τ k), mul_mem (mul_mem hb₁ h3) h2, c, b₄, hb₄,
    ?_⟩
  have e : b₂ * b₃ = t * u' * D.orbitX O c := by
    have htu' : t * (u : ModGL τ k) = b₂ * b₃ := htu
    rw [← htu', huc, mul_assoc]
  calc b₁ * D.orbitN O * b₂ * (b₃ * n * b₄) = b₁ * D.orbitN O * (b₂ * b₃) * n * b₄ := by group
    _ = b₁ * D.orbitN O * (t * u' * D.orbitX O c) * n * b₄ := by rw [e]
    _ = _ := by
      simp only [hxN, Subgroup.coe_mul, Subgroup.coe_inv]
      group

end GenFixedRootDatum

namespace GenFixedRootDatum

variable {τ : Tag} {p₀ : ℕ} [Fact p₀.Prime] {k : Type} [Field k] [CharP k p₀] [IsAlgClosed k]
  {M : Type} [CommGroup M]
  (D : GenFixedRootDatum τ p₀ k M)

theorem orbitN_mul_orbitX {O : Set (Fin τ.rank → ℤ)} (hO : O ∈ D.orbits) {c : D.orbitField O}
    (hc : c ≠ 0) :
    D.orbitN O * D.orbitX O c =
      D.orbitX O (-c⁻¹) * D.orbitH O (-(Units.mk0 c hc)⁻¹) * D.orbitY O c⁻¹ := by
  rw [orbitN, orbitX, ← D.orbitMap_mul hO, WSL_mul_uSL_eq hc, D.orbitMap_mul hO,
    D.orbitMap_mul hO]
  rfl

theorem fixedCell_subset_fixedCell_mul {O : Set (Fin τ.rank → ℤ)} {n : ModGL τ k} :
    D.fixedCell (D.orbitN O * n) ⊆ D.fixedCell (D.orbitN O) * D.fixedCell n := by
  intro g hg
  obtain ⟨b, hb, b', hb', rfl⟩ := D.mem_fixedCell.1 hg
  exact ⟨b * D.orbitN O * 1, D.mem_fixedCell.2 ⟨b, hb, 1, one_mem _, rfl⟩, 1 * n * b',
    D.mem_fixedCell.2 ⟨1, one_mem _, b', hb', rfl⟩, by group⟩

theorem fixedCell_orbitN_mul_fixedCell {O : Set (Fin τ.rank → ℤ)} (hO : O ∈ D.orbits)
    {w : WeylGroup τ} (hw : w ∈ D.fixedWeyl) {n : ModGL τ k} (hn : D.IsOrbitLift n w) :
    (D.foldedLength (setReflection O * w) = D.foldedLength w + 1 →
      D.fixedCell (D.orbitN O) * D.fixedCell n = D.fixedCell (D.orbitN O * n)) ∧
    (D.foldedLength (setReflection O * w) ≠ D.foldedLength w + 1 →
      D.fixedCell (D.orbitN O) * D.fixedCell n = D.fixedCell (D.orbitN O * n) ∪ D.fixedCell n) := by
  obtain ⟨hnC, -, x, hx, hxF⟩ := D.isOrbitLift_spec hn
  subst hx
  have hw' := inv_mem hw
  have htest := D.foldedLength_setReflection_mul hO hw
  refine ⟨fun hlen => ?_, fun hlen => ?_⟩
  ·
    have hnot : ¬(fun γ => w⁻¹ • γ) '' O ⊆ negRoots D.roots := fun h => by
      have := htest.1.2 h
      omega
    have hpos := D.image_subset_posRootsJ_of_not_subset hw' hO hnot
    refine Set.Subset.antisymm (fun g hg => ?_) D.fixedCell_subset_fixedCell_mul
    obtain ⟨b, hb, c, b', hb', rfl⟩ := D.exists_of_mem_fixedCell_mul hO hg
    have hu := D.fixedUnipotentM_le_orbitBorel (D.conj_orbitX_mem_fixedUnipotentM hO hpos hn hxF c)
    refine D.mem_fixedCell.2 ⟨b, hb, ((x : ModGL τ k)⁻¹ * D.orbitX O c * x) * b',
      mul_mem hu hb', by group⟩
  ·
    have hneg : (fun γ => w⁻¹ • γ) '' O ⊆ negRoots D.roots := by
      by_contra h
      exact hlen (htest.2 h)
    have hcell : ∀ b ∈ D.orbitBorel, ∀ (c : D.orbitField O) (hc : c ≠ 0), ∀ b' ∈ D.orbitBorel,
        b * D.orbitN O * D.orbitX O c * x * b' ∈ D.fixedCell x := by
      intro b hb c hc b' hb'
      have hu := D.fixedUnipotentM_le_orbitBorel
        (D.conj_orbitY_mem_fixedUnipotentM hO hneg hn hxF c⁻¹)
      refine D.mem_fixedCell.2 ⟨b * D.orbitX O (-c⁻¹) * D.orbitH O (-(Units.mk0 c hc)⁻¹),
        mul_mem (mul_mem hb (D.orbitX_mem_orbitBorel hO _)) (D.orbitH_mem_orbitBorel hO _),
        ((x : ModGL τ k)⁻¹ * D.orbitY O c⁻¹ * x) * b', mul_mem hu hb', ?_⟩
      rw [mul_assoc b (D.orbitN O), D.orbitN_mul_orbitX hO hc]
      group
    refine Set.Subset.antisymm (fun g hg => ?_) (Set.union_subset D.fixedCell_subset_fixedCell_mul
      fun g hg => ?_)
    · obtain ⟨b, hb, c, b', hb', rfl⟩ := D.exists_of_mem_fixedCell_mul hO hg
      by_cases hc : c = 0
      · left
        rw [hc, D.orbitX_zero, mul_one]
        exact D.mem_fixedCell.2 ⟨b, hb, b', hb', by group⟩
      · exact Or.inr (hcell b hb c hc b' hb')
    ·
      obtain ⟨b, hb, b', hb', rfl⟩ := D.mem_fixedCell.1 hg
      have h1 : (1 : D.orbitField O) ≠ 0 := one_ne_zero
      obtain ⟨b₀, hb₀, b₀', hb₀', e₀⟩ := D.mem_fixedCell.1 (hcell 1 (one_mem _) 1 h1 1 (one_mem _))
      refine ⟨b * b₀⁻¹ * D.orbitN O * D.orbitX O 1,
        D.mem_fixedCell.2 ⟨b * b₀⁻¹, mul_mem hb (inv_mem hb₀), D.orbitX O 1,
          D.orbitX_mem_orbitBorel hO 1, by group⟩,
        x * (b₀'⁻¹ * b'), D.mem_fixedCell.2 ⟨1, one_mem _, b₀'⁻¹ * b', mul_mem (inv_mem hb₀') hb',
          by group⟩, ?_⟩
      have e₂ : D.orbitN O * D.orbitX O 1 * (x : ModGL τ k) = b₀ * x * b₀' := by
        rw [e₀]
        group
      calc b * b₀⁻¹ * D.orbitN O * D.orbitX O 1 * (x * (b₀'⁻¹ * b'))
          = b * b₀⁻¹ * (D.orbitN O * D.orbitX O 1 * x) * b₀'⁻¹ * b' := by group
        _ = b * b₀⁻¹ * (b₀ * x * b₀') * b₀'⁻¹ * b' := by rw [e₂]
        _ = b * x * b' := by group

end GenFixedRootDatum

namespace GenFixedRootDatum

variable {τ : Tag} {p₀ : ℕ} [Fact p₀.Prime] {k : Type} [Field k] [CharP k p₀] [IsAlgClosed k]
  {M : Type} [CommGroup M]
  (D : GenFixedRootDatum τ p₀ k M)

theorem fixedUnipotentM_le_unipotentJ : D.fixedUnipotentM ≤ unionUnipotent k D.χ D.J := by
  rintro _ ⟨u, hu, rfl⟩
  exact (D.mem_fixedUnipotent.1 hu).1

theorem isNilpotent_fixedUnipotentM : Group.IsNilpotent D.fixedUnipotentM := by
  have := isNilpotent_unionUnipotent (K := k) (χ := D.χ) (J := D.J)
  refine Subgroup.isNilpotent_of_ker_le_center
    (Subgroup.inclusion D.fixedUnipotentM_le_unipotentJ) ?_
  rw [(MonoidHom.ker_eq_bot_iff _).2 (Subgroup.inclusion_injective _)]
  exact bot_le

theorem finite_orbitGroup : Finite D.orbitGroup := by
  have := D.finite_fixedGroup
  refine Finite.of_injective (fun c : D.orbitGroup => (⟨_, D.orbitGroupC_le_fixedGroup
    (D.mk_mem_orbitGroupC c.2)⟩ : D.fixedGroup)) fun c c' h => Subtype.ext ?_
  have := congrArg (fun z : D.fixedGroup => ((z : adjointGroup τ k) : ModGL τ k)) h
  exact this

end GenFixedRootDatum

end CFSG.RankThree.Lattice
