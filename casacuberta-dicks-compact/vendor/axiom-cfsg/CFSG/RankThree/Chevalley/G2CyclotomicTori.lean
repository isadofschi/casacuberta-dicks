/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/Chevalley/G2CyclotomicTori.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.Foundations.QuasisimpleMulEquiv
public import CFSG.GroupTheory.LocalCores.PrimeSetCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.AlgebraicGroups.AllCharacteristicLang
public import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupGL
public import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupIdeal
public import CFSG.LieType.AlgebraicGroups.ConvolutionPoints
public import CFSG.LieType.AlgebraicGroups.FrobeniusDiagramComorphism
public import CFSG.LieType.AlgebraicGroups.FrobeniusDiagramRealized
public import CFSG.LieType.AlgebraicGroups.GLCoordBialgebra
public import CFSG.LieType.AlgebraicGroups.GLCoordDomain
public import CFSG.LieType.AlgebraicGroups.GLCoordHopf
public import CFSG.LieType.AlgebraicGroups.HopfTensorPoints
public import CFSG.LieType.AlgebraicGroups.TangentSpace
public import CFSG.LieType.AlgebraicGroups.TorusAffineDomain
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldBaseChange
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedD4TorusWords
public import CFSG.LieType.Chevalley.GraphFixedF4GroupDescent
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootCharacterConjugation
public import CFSG.LieType.Chevalley.RootCommutatorFamily
public import CFSG.LieType.Chevalley.RootDiagonalTorusWords
public import CFSG.LieType.Chevalley.RootDiagonalWeylTransporter
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.ToralCentralizerBruhat
public import CFSG.LieType.Chevalley.ToralCentralizerQuotient
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOneString
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearNative
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.LayerMultiplication
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.PrimeCore
public import CFSG.LocalAnalysis.ComponentClassification.SemisimpleComponentStructure
public import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogG2EvenCalculus
public import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogG2EvenWeyl
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.RootDiagonalConjugation
public import CFSG.Open.Defs
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.Chevalley.G2F4FiniteFieldFixedMatrices
public import CFSG.RankThree.Chevalley.G2SplitPrimeToralCentralizers
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import CFSG.Timmesfeld.Orders.ExceptionalUntwisted
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Frobenius
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Ext
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.AlgebraicGeometry.Group.Affine
public import Mathlib.AlgebraicGeometry.Group.Smooth
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Digits.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Fixed
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommPiCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.Adjugate
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.MvPolynomial
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Bialgebra.Quotient
public import Mathlib.RingTheory.Etale.Kaehler
public import Mathlib.RingTheory.FiniteStability
public import Mathlib.RingTheory.FiniteType
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.HopfAlgebra.Convolution
public import Mathlib.RingTheory.HopfAlgebra.Quotient
public import Mathlib.RingTheory.HopfAlgebra.TensorProduct
public import Mathlib.RingTheory.Ideal.Quotient.Nilpotent
public import Mathlib.RingTheory.Jacobson.Ring
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.LocalRing.ResidueField.Ideal
public import Mathlib.RingTheory.Localization.Away.Basic
public import Mathlib.RingTheory.Localization.InvSubmonoid
public import Mathlib.RingTheory.MvPolynomial.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.Polynomial.Basic
public import Mathlib.RingTheory.RingHom.Etale
public import Mathlib.RingTheory.RingHom.Smooth
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.Smooth.Local
public import Mathlib.RingTheory.Spectrum.Prime.Chevalley
public import Mathlib.RingTheory.Spectrum.Prime.Jacobson
public import Mathlib.RingTheory.Spectrum.Prime.RingHom
public import Mathlib.RingTheory.Spectrum.Prime.Topology
public import Mathlib.RingTheory.TensorProduct.Free
public import Mathlib.RingTheory.TensorProduct.Nontrivial
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.JacobsonSpace
public import TauCeti.Algebra.AlgebraicGroup.FunctorOfPoints
public import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Points.Vanishing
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

namespace CFSG.RankThree.Chevalley

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LocalAnalysis.ComponentInitial
  CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley
  CFSG.ComponentClassification.UnbalancedCatalog CFSG.Timmesfeld.ExceptionalOrders
  CFSG.LieType.AlgebraicGroups

theorem T0_equations_iff {M : Type*} [CommGroup M] (q k : ℤ) (hk : k = 1 ∨ k = 2) (c₁ c₂ : M) :
    (c₁ ^ (3 - k) * c₂ ^ (3 : ℤ) = c₁ ^ q ∧ c₁⁻¹ * c₂ ^ (-k) = c₂ ^ q) ↔
      (c₁ = c₂ ^ (-(q + k)) ∧ c₂ ^ (q ^ 2 + (2 * k - 3) * q + 1) = 1) := by
  have hD : q ^ 2 + (2 * k - 3) * q + 1 = (-(q + k) * (3 - k) + 3) - (-(q + k) * q) := by
    rcases hk with rfl | rfl <;> ring
  constructor
  · rintro ⟨h1, h2⟩
    have hc₁ : c₁ = c₂ ^ (-(q + k)) := by
      have : c₁⁻¹ = c₂ ^ (q + k) := by
        rw [zpow_add, ← h2, zpow_neg, inv_mul_cancel_right]
      rw [← inv_inv c₁, this, zpow_neg]
    refine ⟨hc₁, ?_⟩
    rw [hc₁, ← zpow_mul, ← zpow_mul, ← zpow_add] at h1
    rw [hD, zpow_sub, h1, mul_inv_cancel]
  · rintro ⟨hc₁, hd⟩
    subst hc₁
    constructor
    · rw [← zpow_mul, ← zpow_mul, ← zpow_add]
      have : -(q + k) * (3 - k) + 3 = (q ^ 2 + (2 * k - 3) * q + 1) + -(q + k) * q := by
        rw [hD]; ring
      rw [this, zpow_add, hd, one_mul]
    · rw [← zpow_neg, ← zpow_add]
      congr 1
      ring

variable {L : Type} [Field L]

theorem rootChar_G2 (c : Fin Tag.G2.rank → Lˣ) (v : Fin Tag.G2.rank → ℤ) :
    rootChar c v = c g2ia ^ v g2ia * c g2ir ^ v g2ir := by
  rw [rootChar]
  exact Fin.prod_univ_two (fun i => c i ^ v i)

theorem rootChar_pow_tuple {τ : Tag} (c : Fin τ.rank → Lˣ) (m : ℕ) (v : Fin τ.rank → ℤ) :
    rootChar (c ^ m) v = rootChar c v ^ m := by
  rw [rootChar, rootChar, ← Finset.prod_pow]
  refine Finset.prod_congr rfl fun i _ => ?_
  rw [Pi.pow_apply, ← zpow_natCast, ← zpow_mul, mul_comm, zpow_mul, zpow_natCast]

theorem entrywise_frob_rootDiagUnit {τ : Tag} (F : L →+* L) {q : ℕ}
    (hF : ∀ c, F c = c ^ q) (c : Fin τ.rank → Lˣ) :
    Units.map (entrywiseHom F) (rootDiagUnit τ c) = rootDiagUnit τ (c ^ q) := by
  refine Units.ext ?_
  rw [Units.coe_map]
  change entrywise F (rootDiag c) = rootDiag (c ^ q)
  rw [entrywise_rootDiag]
  congr 1
  funext i
  refine Units.ext ?_
  simp [hF]

theorem conj_frob_rootDiagUnit_eq_iff {τ : Tag} (F : L →+* L) {q : ℕ} (hF : ∀ c, F c = c ^ q)
    (w : WeylGroup τ) (c : Fin τ.rank → Lˣ) :
    canonicalRep (coxeterSystem τ) L w * Units.map (entrywiseHom F) (rootDiagUnit τ c) *
        (canonicalRep (coxeterSystem τ) L w)⁻¹ = rootDiagUnit τ c ↔
      ∀ v, rootChar c (w • v) = rootChar c v ^ q := by
  rw [entrywise_frob_rootDiagUnit F hF, eq_comm, rootDiagUnit_eq_conj_canonicalRep_iff]
  simp only [rootChar_pow_tuple]

theorem g2a_ia : g2a g2ia = 1 := rfl

theorem g2a_ir : g2a g2ir = 0 := rfl

theorem g2r_ia : g2r g2ia = 0 := rfl

theorem g2r_ir : g2r g2ir = 1 := rfl

theorem g2_eq_smul_add (v : Fin Tag.G2.rank → ℤ) : v = v g2ia • g2a + v g2ir • g2r := by
  funext j
  rcases fin_G2_cases j with rfl | rfl <;> simp [g2a_ia, g2a_ir, g2r_ia, g2r_ir]

theorem rootChar_g2a (c : Fin Tag.G2.rank → Lˣ) : rootChar c g2a = c g2ia := by
  rw [rootChar_G2, g2a_ia, g2a_ir, zpow_one, zpow_zero, mul_one]

theorem rootChar_g2r (c : Fin Tag.G2.rank → Lˣ) : rootChar c g2r = c g2ir := by
  rw [rootChar_G2, g2r_ia, g2r_ir, zpow_zero, zpow_one, one_mul]

theorem zpow_natCast_zpow_comm {M : Type*} [CommGroup M] (x : M) (m : ℤ) (q : ℕ) :
    (x ^ (q : ℤ)) ^ m = (x ^ m) ^ q := by
  rw [← zpow_mul, ← zpow_natCast (x ^ m), ← zpow_mul, mul_comm]

theorem forall_rootChar_iff_G2 {c : Fin Tag.G2.rank → Lˣ} {q : ℕ} {w : WeylGroup .G2} {k : ℤ}
    (hw1 : w • g2a = (3 - k) • g2a + (3 : ℤ) • g2r)
    (hw2 : w • g2r = (-1 : ℤ) • g2a + (-k) • g2r) :
    (∀ v, rootChar c (w • v) = rootChar c v ^ q) ↔
      (c g2ia ^ (3 - k) * c g2ir ^ (3 : ℤ) = c g2ia ^ (q : ℤ) ∧
        (c g2ia)⁻¹ * c g2ir ^ (-k) = c g2ir ^ (q : ℤ)) := by
  have e1 : rootChar c (w • g2a) = c g2ia ^ (3 - k) * c g2ir ^ (3 : ℤ) := by
    rw [hw1, rootChar_add, rootChar_zsmul, rootChar_zsmul, rootChar_g2a, rootChar_g2r]
  have e2 : rootChar c (w • g2r) = (c g2ia)⁻¹ * c g2ir ^ (-k) := by
    rw [hw2, rootChar_add, rootChar_zsmul, rootChar_zsmul, rootChar_g2a, rootChar_g2r,
      zpow_neg_one]
  constructor
  · intro h
    refine ⟨?_, ?_⟩
    · rw [← e1, h, rootChar_g2a, zpow_natCast]
    · rw [← e2, h, rootChar_g2r, zpow_natCast]
  · rintro ⟨h1, h2⟩ v
    conv_lhs => rw [g2_eq_smul_add v]
    conv_rhs => rw [g2_eq_smul_add v]
    rw [smul_add, smul_comm w (v g2ia), smul_comm w (v g2ir), rootChar_add, rootChar_zsmul,
      rootChar_zsmul, e1, e2, h1, h2, rootChar_add, rootChar_zsmul, rootChar_zsmul, rootChar_g2a,
      rootChar_g2r, mul_pow, zpow_natCast_zpow_comm, zpow_natCast_zpow_comm]

theorem smul_ne_of_G2_rot {w : WeylGroup .G2} {k : ℤ} (hk : k = 1 ∨ k = 2)
    (hw1 : w • g2a = (3 - k) • g2a + (3 : ℤ) • g2r)
    (hw2 : w • g2r = (-1 : ℤ) • g2a + (-k) • g2r) {α : Fin Tag.G2.rank → ℤ}
    (hα : IsRoot .G2 α) : w • α ≠ α ∧ w • α ≠ -α := by
  have hv : w • α = α g2ia • ((3 - k) • g2a + (3 : ℤ) • g2r) +
      α g2ir • ((-1 : ℤ) • g2a + (-k) • g2r) := by
    conv_lhs => rw [g2_eq_smul_add α]
    rw [smul_add, smul_comm w (α g2ia), smul_comm w (α g2ir), hw1, hw2]
  have hia : (w • α) g2ia = α g2ia * (3 - k) - α g2ir := by
    rw [hv]
    simp [g2a_ia, g2r_ia]
    ring
  have hir : (w • α) g2ir = 3 * α g2ia - k * α g2ir := by
    rw [hv]
    simp [g2a_ir, g2r_ir]
    ring
  have h0 : α g2ia = 0 → α g2ir = 0 → False := fun h0 h1 => hα.ne_zero (funext fun j => by
    rcases fin_G2_cases j with rfl | rfl
    · exact h0
    · exact h1)
  constructor
  · intro h
    have e0 : α g2ia * (3 - k) - α g2ir = α g2ia := by rw [← hia, h]
    have e1 : 3 * α g2ia - k * α g2ir = α g2ir := by rw [← hir, h]
    rcases hk with rfl | rfl <;> exact h0 (by linarith) (by linarith)
  · intro h
    have e0 : α g2ia * (3 - k) - α g2ir = -α g2ia := by rw [← hia, h, Pi.neg_apply]
    have e1 : 3 * α g2ia - k * α g2ir = -α g2ir := by rw [← hir, h, Pi.neg_apply]
    rcases hk with rfl | rfl <;> exact h0 (by linarith) (by linarith)

theorem g2rot_one_g2a :
    (simple .G2 g2ia * simple .G2 g2ir) • g2a = (3 - 1 : ℤ) • g2a + (3 : ℤ) • g2r := by
  rw [mul_smul, simple_smul, simple_smul]
  exact List.ofFn_injective (by decide +kernel)

theorem g2rot_one_g2r :
    (simple .G2 g2ia * simple .G2 g2ir) • g2r = (-1 : ℤ) • g2a + (-1 : ℤ) • g2r := by
  rw [mul_smul, simple_smul, simple_smul]
  exact List.ofFn_injective (by decide +kernel)

theorem g2rot_two_g2a :
    (simple .G2 g2ia * simple .G2 g2ir * (simple .G2 g2ia * simple .G2 g2ir)) • g2a =
      (3 - 2 : ℤ) • g2a + (3 : ℤ) • g2r := by
  simp only [mul_smul, simple_smul]
  exact List.ofFn_injective (by decide +kernel)

theorem g2rot_two_g2r :
    (simple .G2 g2ia * simple .G2 g2ir * (simple .G2 g2ia * simple .G2 g2ir)) • g2r =
      (-1 : ℤ) • g2a + (-2 : ℤ) • g2r := by
  simp only [mul_smul, simple_smul]
  exact List.ofFn_injective (by decide +kernel)

@[expose] def torusTupleHom (m : ℤ) : Lˣ →* (Fin Tag.G2.rank → Lˣ) where
  toFun ζ i := if i = g2ia then ζ ^ m else ζ
  map_one' := by
    funext i
    by_cases hi : i = g2ia <;> simp [hi]
  map_mul' ζ η := by
    funext i
    by_cases hi : i = g2ia <;> simp [hi, mul_zpow]

theorem torusTupleHom_ia (m : ℤ) (ζ : Lˣ) : torusTupleHom m ζ g2ia = ζ ^ m := by
  simp [torusTupleHom]

theorem torusTupleHom_ir (m : ℤ) (ζ : Lˣ) : torusTupleHom m ζ g2ir = ζ := by
  simp [torusTupleHom, g2ia, g2ir]

theorem eq_torusTupleHom_iff (m : ℤ) (c : Fin Tag.G2.rank → Lˣ) :
    c = torusTupleHom m (c g2ir) ↔ c g2ia = c g2ir ^ m := by
  constructor
  · intro h
    conv_lhs => rw [h]
    exact torusTupleHom_ia m _
  · intro h
    funext j
    rcases fin_G2_cases j with rfl | rfl
    · rw [torusTupleHom_ia, h]
    · rw [torusTupleHom_ir]

@[expose] def cyclicTorus (m : ℤ) (d : ℕ) : Subgroup (ModGL .G2 L) :=
  (rootsOfUnity d L).map ((rootDiagUnitHom .G2 L).comp (torusTupleHom m))

theorem injective_torus_map (m : ℤ) :
    Function.Injective ((rootDiagUnitHom .G2 L).comp (torusTupleHom (L := L) m)) := by
  intro ζ η h
  have h' := rootDiagUnit_injective h
  have := congrFun h' g2ir
  simpa [torusTupleHom_ir] using this

theorem rootDiagUnit_mem_cyclicTorus_iff (m : ℤ) (d : ℕ) (c : Fin Tag.G2.rank → Lˣ) :
    rootDiagUnit .G2 c ∈ cyclicTorus m d ↔ c g2ia = c g2ir ^ m ∧ c g2ir ^ d = 1 := by
  constructor
  · rintro ⟨ζ, hζ, h⟩
    have hc : torusTupleHom m ζ = c := rootDiagUnit_injective h
    rw [← hc, torusTupleHom_ia, torusTupleHom_ir]
    exact ⟨rfl, (mem_rootsOfUnity d ζ).1 hζ⟩
  · rintro ⟨h1, h2⟩
    refine ⟨c g2ir, (mem_rootsOfUnity d _).2 h2, ?_⟩
    change rootDiagUnit .G2 (torusTupleHom m (c g2ir)) = rootDiagUnit .G2 c
    rw [← (eq_torusTupleHom_iff m c).2 h1]

theorem cyclicTorus_le_torusGroup (m : ℤ) (d : ℕ) :
    cyclicTorus (L := L) m d ≤ torusGroup .G2 L := by
  obtain ⟨⟨B, hB, -⟩, hdiag⟩ := G2_F4_root_character_diagonals_inner .G2 (Or.inl rfl) L
  rintro _ ⟨ζ, -, rfl⟩
  exact (hdiag B hB _).2.1

theorem torusGroup_le_adjointGroup_G2 {M : Type} [Field M] :
    torusGroup .G2 M ≤ adjointGroup .G2 M := by
  refine (Subgroup.closure_le _).2 ?_
  rintro _ ⟨⟨i, t⟩, rfl⟩
  exact torusElt_mem_adjointGroup i t

theorem map_conj_centralizer_singleton_eq {G : Type*} [Group G] (g x : G) :
    (Subgroup.centralizer {x}).map (MulAut.conj g).toMonoidHom =
      Subgroup.centralizer {g * x * g⁻¹} := by
  ext y
  simp only [Subgroup.mem_map, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq, MulEquiv.coe_toMonoidHom,
    MulAut.conj_apply]
  constructor
  · rintro ⟨z, hz, rfl⟩
    calc g * z * g⁻¹ * (g * x * g⁻¹) = g * (z * x) * g⁻¹ := by group
      _ = g * (x * z) * g⁻¹ := by rw [hz]
      _ = g * x * g⁻¹ * (g * z * g⁻¹) := by group
  · intro hy
    refine ⟨g⁻¹ * y * g, ?_, by group⟩
    calc g⁻¹ * y * g * x = g⁻¹ * (y * (g * x * g⁻¹)) * g := by group
      _ = g⁻¹ * ((g * x * g⁻¹) * y) * g := by rw [hy]
      _ = x * (g⁻¹ * y * g) := by group

theorem centralizer_le_comap_conj {L : Type} [Field L] {C : Type*} [Group C]
    (ι : C →* ModGL .G2 L) (F : L →+* L) {n g : ModGL .G2 L} (hgG : g ∈ adjointGroup .G2 L)
    (hFg : Units.map (entrywiseHom F) g = g * n)
    (hrange : ι.range = adjointGroup .G2 L ⊓ (Units.map (entrywiseHom F)).eqLocus
      (MonoidHom.id _))
    {T₀ : Subgroup (ModGL .G2 L)}
    (hchar : ∀ u ∈ torusGroup .G2 L, (n * Units.map (entrywiseHom F) u * n⁻¹ = u ↔ u ∈ T₀))
    {t : C} {c : Fin Tag.G2.rank → Lˣ} (hct : g * rootDiagUnit .G2 c * g⁻¹ = ι t)
    (hX : toralCentralizer .G2 L c = torusGroup .G2 L) :
    Subgroup.centralizer {t} ≤ (T₀.map (MulAut.conj g).toMonoidHom).comap ι := by
  intro y hy
  have hyt : t * y = y * t := Subgroup.mem_centralizer_iff.1 hy t rfl
  have hyF : ι y ∈ ι.range := ⟨y, rfl⟩
  rw [hrange] at hyF
  obtain ⟨hyG, hyFix⟩ := Subgroup.mem_inf.1 hyF
  have hyFix' : Units.map (entrywiseHom F) (ι y) = ι y := hyFix
  obtain ⟨u, hu⟩ : ∃ u, u = g⁻¹ * ι y * g := ⟨_, rfl⟩
  have huG : u ∈ adjointGroup .G2 L := hu ▸ mul_mem (mul_mem (inv_mem hgG) hyG) hgG
  have hdc : rootDiagUnit .G2 c = g⁻¹ * ι t * g := by
    rw [← hct]
    group
  have huc : u ∈ Subgroup.centralizer {rootDiagUnit .G2 c} := by
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq, hdc, hu]
    have hιyt : ι t * ι y = ι y * ι t := by rw [← map_mul, hyt, map_mul]
    calc g⁻¹ * ι y * g * (g⁻¹ * ι t * g) = g⁻¹ * (ι y * ι t) * g := by group
      _ = g⁻¹ * (ι t * ι y) * g := by rw [hιyt]
      _ = g⁻¹ * ι t * g * (g⁻¹ * ι y * g) := by group
  have huH : u ∈ torusGroup .G2 L := by
    rw [← hX]
    exact Subgroup.mem_inf.2 ⟨huG, huc⟩
  have h2 : g * u * g⁻¹ = ι y := by
    rw [hu]
    group
  have hufix : n * Units.map (entrywiseHom F) u * n⁻¹ = u := by
    have h1 : Units.map (entrywiseHom F) (g * u * g⁻¹) =
        g * (n * Units.map (entrywiseHom F) u * n⁻¹) * g⁻¹ := by
      rw [map_mul, map_mul, map_inv, hFg]
      group
    rw [h2, hyFix', ← h2] at h1
    simpa using h1.symm
  exact ⟨u, (hchar u huH).1 hufix, by
    simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
    exact h2⟩

theorem cyclotomic_core (K : Type) [Field K] [Finite K] {k : ℤ} (hk : k = 1 ∨ k = 2)
    {w : WeylGroup .G2} (hw1 : w • g2a = (3 - k) • g2a + (3 : ℤ) • g2r)
    (hw2 : w • g2r = (-1 : ℤ) • g2a + (-k) • g2r) (d : ℕ)
    (hd : (d : ℤ) = (Nat.card K : ℤ) ^ 2 + (2 * k - 3) * Nat.card K + 1) {p : ℕ} (hp : p.Prime)
    (hp3 : 3 < p) :
    ∃ T : Subgroup (adjointGroup .G2 K), IsCyclic T ∧ Nat.card T = d ∧
      ∀ t ∈ T, orderOf t = p → Subgroup.centralizer {t} = T := by
  classical
  have : Fintype K := Fintype.ofFinite K
  set q := Nat.card K with hq
  have hℓ : (ringChar K).Prime := CharP.char_is_prime K (ringChar K)
  have : Fact (ringChar K).Prime := ⟨hℓ⟩
  obtain ⟨e, -, hqe⟩ := FiniteField.card K (ringChar K)
  let L := AlgebraicClosure K
  have : CharP L (ringChar K) := charP_of_injective_algebraMap (algebraMap K L).injective _
  have : ExpChar L (ringChar K) := ExpChar.prime hℓ
  set F : L →+* L := iterateFrobenius L (ringChar K) e
  have hF : ∀ c : L, F c = c ^ q := fun c => by
    rw [iterateFrobenius_def, hq, Nat.card_eq_fintype_card, hqe]
  have hFbij : Function.Bijective F := frobenius_bijective (k := K) F hF
  obtain ⟨S, hS, hLang⟩ :=
    (exceptional_all_characteristic_field_Lang_surjectivity (ringChar K) L (e : ℕ) e.pos).1 .G2
  obtain ⟨n, hn, hnG⟩ : ∃ n, n = canonicalRep (coxeterSystem .G2) L w ∧
      n ∈ adjointGroup .G2 L := ⟨_, rfl, canonicalRep_mem_adjointGroup _ L w⟩
  obtain ⟨g₀, hg₀⟩ := hLang ⟨n, hnG⟩
  set g : ModGL .G2 L := (g₀ : ModGL .G2 L) with hgdef
  have hFg : Units.map (entrywiseHom F) g = g * n := by
    have h := congrArg Subtype.val hg₀
    simp only [Subgroup.coe_mul, Subgroup.coe_inv] at h
    rw [hS] at h
    rw [h, mul_inv_cancel_left]
  have hgG : g ∈ adjointGroup .G2 L := g₀.2
  set m : ℤ := -((q : ℤ) + k) with hm
  set T₀ := cyclicTorus (L := L) m d with hT₀
  have hT₀H : T₀ ≤ torusGroup .G2 L := cyclicTorus_le_torusGroup m d
  have hHG : torusGroup .G2 L ≤ adjointGroup .G2 L := torusGroup_le_adjointGroup_G2
  have hHcomm := (triangular_borel_structure.{0, 0} .G2 L).1
  have hchar : ∀ u ∈ torusGroup .G2 L,
      (n * Units.map (entrywiseHom F) u * n⁻¹ = u ↔ u ∈ T₀) := by
    intro u hu
    obtain ⟨c, rfl⟩ := exists_rootDiagUnit_eq_of_mem_torusGroup hu
    rw [hn, conj_frob_rootDiagUnit_eq_iff F hF w c, forall_rootChar_iff_G2 hw1 hw2,
      T0_equations_iff (q : ℤ) k hk, rootDiagUnit_mem_cyclicTorus_iff, ← hd, zpow_natCast]
  have hqK : ((q : ℕ) : K) = 0 := by
    rw [hq, Nat.card_eq_fintype_card]
    exact FiniteField.cast_card_eq_zero K
  have hdK : (d : K) = 1 := by
    have h := congrArg (Int.cast : ℤ → K) hd
    push_cast at h
    rw [h, hqK]
    ring
  have : NeZero (d : K) := ⟨by rw [hdK]; exact one_ne_zero⟩
  have : NeZero d := ⟨fun h0 => by simp [h0] at hdK⟩
  obtain ⟨ζ, hζ⟩ := HasEnoughRootsOfUnity.prim (M := L) (n := d)
  have hcardT₀ : Nat.card T₀ = d := by
    rw [hT₀, cyclicTorus, Subgroup.card_map_of_injective (injective_torus_map m),
      hζ.card_rootsOfUnity]
  have hcycT₀ : IsCyclic T₀ :=
    isCyclic_of_surjective _
      (((rootDiagUnitHom .G2 L).comp (torusTupleHom m)).subgroupMap_surjective (rootsOfUnity d L))
  set Tc := T₀.map (MulAut.conj g).toMonoidHom with hTc
  obtain ⟨ι, hι⟩ : ∃ ι : adjointGroup .G2 K →* ModGL .G2 L,
      ι = (baseChangeGL (algebraMap K L)).comp (adjointGroup .G2 K).subtype := ⟨_, rfl⟩
  have hιinj : Function.Injective ι := by
    rw [hι]
    exact (baseChangeGL_injective (τ := .G2) (algebraMap K L)).comp Subtype.val_injective
  have hrange : ι.range = adjointGroup .G2 L ⊓ (Units.map (entrywiseHom F)).eqLocus
      (MonoidHom.id _) := by
    rw [hι, MonoidHom.range_comp, Subgroup.range_subtype,
      frobenius_fixed_eq_map_of_bijective (Or.inl rfl) F hF hFbij]
  have hconjF : ∀ u : ModGL .G2 L, Units.map (entrywiseHom F) (g * u * g⁻¹) =
      g * (n * Units.map (entrywiseHom F) u * n⁻¹) * g⁻¹ := fun u => by
    rw [map_mul, map_mul, map_inv, hFg]
    group
  have hTcι : Tc ≤ ι.range := by
    rintro _ ⟨u, hu, rfl⟩
    rw [hrange]
    refine Subgroup.mem_inf.2 ⟨mul_mem (mul_mem hgG (hHG (hT₀H hu))) (inv_mem hgG), ?_⟩
    change Units.map (entrywiseHom F) (g * u * g⁻¹) = g * u * g⁻¹
    rw [hconjF, (hchar u (hT₀H hu)).2 hu]
  set T := Tc.comap ι with hT
  have eT : T ≃* T₀ :=
    ((Subgroup.equivMapOfInjective T ι hιinj).trans
      (MulEquiv.subgroupCongr (Subgroup.map_comap_eq_self hTcι))).trans
      (Subgroup.equivMapOfInjective T₀ (MulAut.conj g).toMonoidHom
        (MulAut.conj g).injective).symm
  have hcardT : Nat.card T = d := by rw [Nat.card_congr eT.toEquiv, hcardT₀]
  have hcycT : IsCyclic T := isCyclic_of_injective eT.toMonoidHom eT.injective
  have hTcomm : ∀ y ∈ T, ∀ z ∈ T, y * z = z * y := by
    intro y hy z hz
    apply hιinj
    obtain ⟨u, hu, hyu⟩ := hy
    obtain ⟨u', hu', hzu⟩ := hz
    rw [map_mul, map_mul, ← hyu, ← hzu]
    simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
    have hc := hHcomm u (hT₀H hu) u' (hT₀H hu')
    calc g * u * g⁻¹ * (g * u' * g⁻¹) = g * (u * u') * g⁻¹ := by group
      _ = g * (u' * u) * g⁻¹ := by rw [hc]
      _ = g * u' * g⁻¹ * (g * u * g⁻¹) := by group
  refine ⟨T, hcycT, hcardT, fun t ht hto => ?_⟩
  have ht' := ht
  obtain ⟨h, hh, hht⟩ := ht
  obtain ⟨c, rfl⟩ := exists_rootDiagUnit_eq_of_mem_torusGroup (hT₀H hh)
  have hoc : orderOf c = p := by
    rw [← orderOf_rootDiagUnit (K := L) (τ := .G2) c,
      ← orderOf_injective (MulAut.conj g).toMonoidHom (MulAut.conj g).injective
        (rootDiagUnit .G2 c), hht,
      orderOf_injective ι hιinj t, hto]
  have hcp : c ^ p = 1 := hoc ▸ pow_orderOf_eq_one c
  have hc1 : c ≠ 1 := fun h1 => by
    rw [h1, orderOf_one] at hoc
    exact hp.one_lt.ne hoc
  have hfix : ∀ v, rootChar c (w • v) = rootChar c v ^ q :=
    (conj_frob_rootDiagUnit_eq_iff F hF w c).1 (hn ▸ (hchar _ (hT₀H hh)).2 hh)
  have hker : rootCharKernel c = ∅ := by
    rcases rootCharKernel_G2_cases hp hp3 hcp hc1 with h0 | ⟨α, hα, hkerα⟩
    · exact h0
    · exfalso
      have hαK : α ∈ rootCharKernel c := by rw [hkerα]; exact Or.inl rfl
      have hwα : w • α ∈ rootCharKernel c :=
        ⟨IsRoot.smul hαK.1 w, by rw [hfix, hαK.2, one_pow]⟩
      rw [hkerα] at hwα
      rcases hwα with h1 | h1
      · exact (smul_ne_of_G2_rot hk hw1 hw2 hα).1 h1
      · exact (smul_ne_of_G2_rot hk hw1 hw2 hα).2 h1
  have hX : toralCentralizer .G2 L c = torusGroup .G2 L := by
    rw [toralCentralizer_eq_toralRootGroup_of_le
      (rootCharStabilizer_le_kernelReflectionGroup_G2 hp hp3 hcp hc1), toralRootGroup, hker]
    simp [rootSpan]
  refine le_antisymm (centralizer_le_comap_conj ι F hgG hFg hrange hchar hht hX) fun y hy => ?_
  rw [Subgroup.mem_centralizer_iff]
  intro z hz
  rw [Set.mem_singleton_iff] at hz
  subst hz
  exact hTcomm z ht' y hy

theorem not_dvd_index_of_card_eq (K : Type) [Field K] [Finite K] {k : ℤ} (hk : k = 1 ∨ k = 2)
    (d : ℕ) (hd : (d : ℤ) = (Nat.card K : ℤ) ^ 2 + (2 * k - 3) * Nat.card K + 1) {p : ℕ}
    (hp : p.Prime) (hp3 : 3 < p) (hpd : p ∣ d) (T : Subgroup (adjointGroup .G2 K))
    (hT : Nat.card T = d) : ¬ p ∣ T.index := by
  have : Fact p.Prime := ⟨hp⟩
  have hq1 : 1 ≤ Nat.card K := Nat.card_pos
  have hcard := T.card_mul_index
  rw [hT, card_adjointGroup_G2, CFSG.Open.ordG2] at hcard
  have hcardZ : (d : ℤ) * T.index =
      (Nat.card K : ℤ) ^ 6 * ((Nat.card K : ℤ) ^ 6 - 1) * ((Nat.card K : ℤ) ^ 2 - 1) := by
    have h6 : 1 ≤ Nat.card K ^ 6 := Nat.one_le_pow _ _ hq1
    have h2 : 1 ≤ Nat.card K ^ 2 := Nat.one_le_pow _ _ hq1
    have h := congrArg (Nat.cast : ℕ → ℤ) hcard
    push_cast [Nat.cast_sub h6, Nat.cast_sub h2] at h
    exact h
  have hd0 : (d : ℤ) ≠ 0 := by
    have hpos : (0 : ℤ) < (Nat.card K : ℤ) ^ 2 + (2 * k - 3) * Nat.card K + 1 := by
      rcases hk with rfl | rfl <;> nlinarith
    rw [hd]
    exact hpos.ne'
  have hidx : (T.index : ℤ) = (Nat.card K : ℤ) ^ 6 * ((Nat.card K : ℤ) ^ 2 - 1) ^ 2 *
      ((Nat.card K : ℤ) ^ 2 - (2 * k - 3) * Nat.card K + 1) := by
    apply mul_left_cancel₀ hd0
    rw [hcardZ, hd]
    rcases hk with rfl | rfl <;> ring
  have hpZ : Prime (p : ℤ) := Nat.prime_iff_prime_int.mp hp
  obtain ⟨Q, hQ⟩ : ∃ Q : ℤ, Q = (Nat.card K : ℤ) := ⟨_, rfl⟩
  have hpd' : (p : ℤ) ∣ Q ^ 2 + (2 * k - 3) * Q + 1 := by
    rw [hQ, ← hd]
    exact_mod_cast hpd
  intro hdvd
  have hpi : (p : ℤ) ∣ Q ^ 6 * (Q ^ 2 - 1) ^ 2 * (Q ^ 2 - (2 * k - 3) * Q + 1) := by
    rw [hQ, ← hidx]
    exact_mod_cast hdvd
  have hp1 : ¬ (p : ℤ) ∣ 1 := hpZ.not_dvd_one
  have hp2 : ¬ (p : ℤ) ∣ 2 := fun h => by
    have := Int.le_of_dvd (by norm_num) h
    omega
  have hp3' : ¬ (p : ℤ) ∣ 3 := fun h => by
    have := Int.le_of_dvd (by norm_num) h
    omega
  have hq : ¬ (p : ℤ) ∣ Q := fun h => hp1 (by
    have h' := dvd_sub hpd' (dvd_mul_of_dvd_left h (Q + (2 * k - 3)))
    rwa [show Q ^ 2 + (2 * k - 3) * Q + 1 - Q * (Q + (2 * k - 3)) = 1 by ring] at h')
  rcases hpZ.dvd_or_dvd hpi with h | h
  · rcases hpZ.dvd_or_dvd h with h | h
    · exact hq (hpZ.dvd_of_dvd_pow h)
    · have h1 := hpZ.dvd_of_dvd_pow h
      have h2 : (p : ℤ) ∣ (2 * k - 3) * Q + 2 := by
        have h' := dvd_sub hpd' h1
        rwa [show Q ^ 2 + (2 * k - 3) * Q + 1 - (Q ^ 2 - 1) = (2 * k - 3) * Q + 2 by ring] at h'
      have h3 := dvd_sub h1 (dvd_mul_of_dvd_left h2 ((2 * k - 3) * Q - 2))
      rw [show Q ^ 2 - 1 - ((2 * k - 3) * Q + 2) * ((2 * k - 3) * Q - 2) = 3 by
        rcases hk with rfl | rfl <;> ring] at h3
      exact hp3' h3
  · have h2q : (p : ℤ) ∣ 2 * ((2 * k - 3) * Q) := by
      have h' := dvd_sub hpd' h
      rwa [show Q ^ 2 + (2 * k - 3) * Q + 1 - (Q ^ 2 - (2 * k - 3) * Q + 1) =
        2 * ((2 * k - 3) * Q) by ring] at h'
    rcases hpZ.dvd_or_dvd h2q with h | h
    · exact hp2 h
    · rcases hpZ.dvd_or_dvd h with h | h
      · rcases hk with rfl | rfl
        · exact hp1 (dvd_neg.1 (by simpa using h))
        · exact hp1 (by simpa using h)
      · exact hq h

theorem odd_G2_cyclotomic_three_six_tori_and_prime_centralizers (K : Type) [Field K] [Finite K]
    (hK : Odd (Nat.card K)) (ε : ℤ) (hε : ε = -1 ∨ ε = 1) (d : ℕ)
    (hd : (d : ℤ) = (Nat.card K : ℤ) ^ 2 + ε * Nat.card K + 1) {p : ℕ} (hp : p.Prime)
    (hp3 : 3 < p) (hpd : p ∣ d) :
    ∃ T : Subgroup (adjointGroup .G2 K), IsCyclic T ∧ Nat.card T = d ∧
      (∃ S : Sylow p (adjointGroup .G2 K), (S : Subgroup (adjointGroup .G2 K)) ≤ T) ∧
      (∀ P : Subgroup (adjointGroup .G2 K), IsPGroup p P → IsCyclic P) ∧
      ∀ x : adjointGroup .G2 K, orderOf x = p →
        (∃ g : adjointGroup .G2 K, g * x * g⁻¹ ∈ T) ∧
        (∃ g : adjointGroup .G2 K,
          (Subgroup.centralizer {x}).map (MulAut.conj g).toMonoidHom = T) ∧
        IsCyclic (Subgroup.centralizer ({x} : Set (adjointGroup .G2 K))) ∧
        Nat.card (Subgroup.centralizer ({x} : Set (adjointGroup .G2 K))) = d ∧ Odd d := by
  classical
  have : Fact p.Prime := ⟨hp⟩
  have : Finite (Module.End K (RootModule .G2 K)) := Module.finite_of_finite K
  obtain ⟨T, hcyc, hcard, hcent, hidx⟩ : ∃ T : Subgroup (adjointGroup .G2 K), IsCyclic T ∧
      Nat.card T = d ∧ (∀ t ∈ T, orderOf t = p → Subgroup.centralizer {t} = T) ∧
      ¬ p ∣ T.index := by
    rcases hε with rfl | rfl
    · obtain ⟨T, h1, h2, h3⟩ := cyclotomic_core K (Or.inl rfl) g2rot_one_g2a g2rot_one_g2r d
        (by rw [hd]; ring) hp hp3
      exact ⟨T, h1, h2, h3,
        not_dvd_index_of_card_eq K (Or.inl rfl) d (by rw [hd]; ring) hp hp3 hpd T h2⟩
    · obtain ⟨T, h1, h2, h3⟩ := cyclotomic_core K (Or.inr rfl) g2rot_two_g2a g2rot_two_g2r d
        (by rw [hd]; ring) hp hp3
      exact ⟨T, h1, h2, h3,
        not_dvd_index_of_card_eq K (Or.inr rfl) d (by rw [hd]; ring) hp hp3 hpd T h2⟩
  have hdodd : Odd d := by
    obtain ⟨j, hj⟩ := hK
    rcases hε with rfl | rfl
    · refine ⟨2 * j ^ 2 + j, ?_⟩
      zify
      rw [hd, hj]
      push_cast
      ring
    · refine ⟨2 * j ^ 2 + 3 * j + 1, ?_⟩
      zify
      rw [hd, hj]
      push_cast
      ring
  have hconjT : ∀ P : Subgroup (adjointGroup .G2 K), IsPGroup p P →
      ∃ g : adjointGroup .G2 K, P.map (MulAut.conj g).toMonoidHom ≤ T := fun P hP =>
    exists_conj_map_le_of_not_dvd_index hidx hP
  refine ⟨T, hcyc, hcard, ?_, fun P hP => ?_, fun x hx => ?_⟩
  · obtain ⟨S₀⟩ : Nonempty (Sylow p T) := inferInstance
    have hS : IsPGroup p ((S₀ : Subgroup T).map T.subtype) := S₀.isPGroup.map T.subtype
    have hSi : ¬ p ∣ ((S₀ : Subgroup T).map T.subtype).index := by
      rw [Subgroup.index_map_subtype]
      exact fun h => ((Fact.out : p.Prime).dvd_mul.1 h).elim S₀.not_dvd_index hidx
    exact ⟨hS.toSylow hSi, by
      rw [IsPGroup.toSylow_coe]
      exact Subgroup.map_subtype_le _⟩
  · obtain ⟨g, hg⟩ := hconjT P hP
    exact isCyclic_of_injective
      (MonoidHom.codRestrict ((MulAut.conj g).toMonoidHom.comp P.subtype) T
        fun y => hg ⟨y, y.2, rfl⟩)
      fun y z h => Subtype.ext ((MulAut.conj g).injective (congrArg Subtype.val h))
  · have hPx : IsPGroup p (Subgroup.zpowers x) :=
      IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, hx, pow_one])
    obtain ⟨g, hg⟩ := hconjT _ hPx
    have hxT : g * x * g⁻¹ ∈ T := hg ⟨x, Subgroup.mem_zpowers x, rfl⟩
    have hto : orderOf (g * x * g⁻¹) = p := by
      rw [← MulAut.conj_apply, ← MulEquiv.coe_toMonoidHom,
        orderOf_injective _ (MulAut.conj g).injective x, hx]
    have hmap : (Subgroup.centralizer {x}).map (MulAut.conj g).toMonoidHom = T := by
      rw [map_conj_centralizer_singleton_eq, hcent _ hxT hto]
    have e : Subgroup.centralizer ({x} : Set (adjointGroup .G2 K)) ≃* T :=
      (Subgroup.equivMapOfInjective _ _ (MulAut.conj g).injective).trans
        (MulEquiv.subgroupCongr hmap)
    exact ⟨⟨g, hxT⟩, ⟨g, hmap⟩, isCyclic_of_injective e.toMonoidHom e.injective,
      by rw [Nat.card_congr e.toEquiv, hcard], hdodd⟩

end CFSG.RankThree.Chevalley
