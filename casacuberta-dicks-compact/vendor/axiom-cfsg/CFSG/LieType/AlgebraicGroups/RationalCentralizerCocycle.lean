/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/AlgebraicGroups/RationalCentralizerCocycle.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.KCoreOpen
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.LocalCores.PrimeSetCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupGL
public import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupIdeal
public import CFSG.LieType.AlgebraicGroups.ConvolutionPoints
public import CFSG.LieType.AlgebraicGroups.FrobeniusDiagram
public import CFSG.LieType.AlgebraicGroups.FrobeniusDiagramComorphism
public import CFSG.LieType.AlgebraicGroups.FrobeniusDiagramRealized
public import CFSG.LieType.AlgebraicGroups.GLCoordBialgebra
public import CFSG.LieType.AlgebraicGroups.GLCoordDomain
public import CFSG.LieType.AlgebraicGroups.GLCoordHopf
public import CFSG.LieType.AlgebraicGroups.HopfTensorPoints
public import CFSG.LieType.AlgebraicGroups.RationalCentralizerCocycleComponents
public import CFSG.LieType.AlgebraicGroups.RationalCentralizerCocycleLang
public import CFSG.LieType.AlgebraicGroups.TangentSpace
public import CFSG.LieType.AlgebraicGroups.ToralCentralizerIdentity
public import CFSG.LieType.AlgebraicGroups.TorusAffineDomain
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OddToralInvolutionComponents
public import CFSG.LieType.Chevalley.SignKernelStabilizer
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
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.LBalancePrimeCore
public import CFSG.LocalAnalysis.ComponentClassification.LayerMultiplication
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.SemisimpleComponentStructure
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.LocalComponents
public import CFSG.LocalAnalysis.ComponentInitial.RootDiagonalConjugation
public import CFSG.Open.Defs
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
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
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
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
public import Mathlib.Tactic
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

namespace CFSG.LieType.AlgebraicGroups

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LocalAnalysis.ComponentInitial
  CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley WithConv Topology

open scoped CFSG.ConvolutionPoints

section Fixed

variable {G : Type*} [Group G]

abbrev fixedPointsIn (X : Subgroup G) (S : G →* G) : Subgroup G :=
  X ⊓ S.eqLocus (MonoidHom.id G)

theorem mem_fixedPointsIn {X : Subgroup G} {S : G →* G} {y : G} :
    y ∈ fixedPointsIn X S ↔ y ∈ X ∧ S y = y :=
  Iff.rfl

end Fixed

section Twist

variable {τ : Tag} {k : Type} [Field k]

variable (τ k) in
@[expose] def IsDiagramTwistMatrix (D : ModGL τ k) : Prop :=
  D = 1 ∨ ∃ (t : TwistTag) (j : ℤ) (h : t.tag = τ), D = h ▸ (diagramMap t k ^ j)

theorem IsDiagramTwistMatrix.map_conj_eq
    {D : ModGL τ k} (hD : IsDiagramTwistMatrix τ k D) :
    (adjointGroup τ k).map (MulAut.conj D).toMonoidHom = adjointGroup τ k := by
  rcases hD with rfl | ⟨t, j, rfl, rfl⟩
  · exact map_conj_one_adjointGroup τ k
  · exact map_conj_diagramMap_zpow t k j

end Twist

variable (p : ℕ) [Fact p.Prime] {k : Type} [Field k] [IsAlgClosed k] [CharP k p] {τ : Tag}

theorem rational_centralizer_cocycle_reduction_of_map_conj
    (hp : p ≠ 2) {e : ℕ}
    (he : 1 ≤ e) {D : ModGL τ k}
    (hD : (adjointGroup τ k).map (MulAut.conj D).toMonoidHom = adjointGroup τ k)
    (hRfin : Finite (fixedPointsIn (adjointGroup τ k) (frobTwistGL τ k p e D)))
    {H : Subgroup (ModGL τ k)} (hHR : H ≤ fixedPointsIn (adjointGroup τ k) (frobTwistGL τ k p e D))
    [(H.subgroupOf (fixedPointsIn (adjointGroup τ k) (frobTwistGL τ k p e D))).Normal]
    [Group.IsSolvable (fixedPointsIn (adjointGroup τ k) (frobTwistGL τ k p e D) ⧸
      H.subgroupOf (fixedPointsIn (adjointGroup τ k) (frobTwistGL τ k p e D)))]
    {x : ModGL τ k} {a : Fin τ.rank → kˣ} (ha : ∀ i, a i = 1 ∨ a i = -1) {g : ModGL τ k}
    (hg : g ∈ adjointGroup τ k) (hgx : g * x * g⁻¹ = rootDiagUnit τ a)
    (ht : frobTwistGL τ k p e D (rootDiagUnit τ a) = rootDiagUnit τ a)
    {v : ModGL τ k} (hv : v ∈ toralCentralizer τ k a)
    (hcv : ∃ m ∈ toralRootGroup τ k a, g * (frobTwistGL τ k p e D g)⁻¹ = m * v) :
    ∃ z ∈ toralRootGroup τ k a,
      z * g * (frobTwistGL τ k p e D (z * g))⁻¹ = v ∧
      (fixedPointsIn (adjointGroup τ k) (frobTwistGL τ k p e D) ⊓
          Subgroup.centralizer {x}).map (MulAut.conj (z * g)).toMonoidHom =
        fixedPointsIn (toralCentralizer τ k a)
          ((MulAut.conj v).toMonoidHom.comp (frobTwistGL τ k p e D)) ∧
      Finite (fixedPointsIn (toralRootGroup τ k a)
        ((MulAut.conj v).toMonoidHom.comp (frobTwistGL τ k p e D))) ∧
      fixedPointsIn (toralRootGroup τ k a)
          ((MulAut.conj v).toMonoidHom.comp (frobTwistGL τ k p e D)) ≤
        fixedPointsIn (toralCentralizer τ k a)
          ((MulAut.conj v).toMonoidHom.comp (frobTwistGL τ k p e D)) ∧
      ((fixedPointsIn (toralRootGroup τ k a)
          ((MulAut.conj v).toMonoidHom.comp (frobTwistGL τ k p e D))).subgroupOf
        (fixedPointsIn (toralCentralizer τ k a)
          ((MulAut.conj v).toMonoidHom.comp (frobTwistGL τ k p e D)))).Normal ∧
      ∀ ℓ : ℕ, ℓ.Prime →
        (∀ L : Subgroup (ModGL τ k),
          (L ≤ H ⊓ Subgroup.centralizer {x} ∧
            CFSG.IsPComponent ℓ (L.subgroupOf (H ⊓ Subgroup.centralizer {x}))) ↔
          (L.map (MulAut.conj (z * g)).toMonoidHom ≤ fixedPointsIn (toralRootGroup τ k a)
              ((MulAut.conj v).toMonoidHom.comp (frobTwistGL τ k p e D)) ∧
            CFSG.IsPComponent ℓ ((L.map (MulAut.conj (z * g)).toMonoidHom).subgroupOf
              (fixedPointsIn (toralRootGroup τ k a)
                ((MulAut.conj v).toMonoidHom.comp (frobTwistGL τ k p e D)))))) ∧
        (∃ eqv : {L : Subgroup (ModGL τ k) // L ≤ H ⊓ Subgroup.centralizer {x} ∧
              CFSG.IsPComponent ℓ (L.subgroupOf (H ⊓ Subgroup.centralizer {x}))} ≃
            {L : Subgroup (ModGL τ k) // L ≤ fixedPointsIn (toralRootGroup τ k a)
                ((MulAut.conj v).toMonoidHom.comp (frobTwistGL τ k p e D)) ∧
              CFSG.IsPComponent ℓ (L.subgroupOf (fixedPointsIn (toralRootGroup τ k a)
                ((MulAut.conj v).toMonoidHom.comp (frobTwistGL τ k p e D))))},
          ∀ L, (eqv L : Subgroup (ModGL τ k)) =
            (L : Subgroup (ModGL τ k)).map (MulAut.conj (z * g)).toMonoidHom) ∧
        ((∀ L : Subgroup (ModGL τ k), L ≤ fixedPointsIn (toralRootGroup τ k a)
              ((MulAut.conj v).toMonoidHom.comp (frobTwistGL τ k p e D)) →
            CFSG.IsPComponent ℓ (L.subgroupOf (fixedPointsIn (toralRootGroup τ k a)
              ((MulAut.conj v).toMonoidHom.comp (frobTwistGL τ k p e D)))) →
            CFSG.IsQuasisimple L) →
          ∀ L : Subgroup (ModGL τ k), L ≤ H ⊓ Subgroup.centralizer {x} →
            CFSG.IsPComponent ℓ (L.subgroupOf (H ⊓ Subgroup.centralizer {x})) →
            CFSG.IsQuasisimple L) := by
  classical
  set F := frobTwistGL τ k p e D with hF
  set R := fixedPointsIn (adjointGroup τ k) F with hR
  set S := (MulAut.conj v).toMonoidHom.comp F with hS
  set Z := toralCentralizer τ k a with hZ
  set M := toralRootGroup τ k a with hM_def
  have hk : ringChar k ≠ 2 := by
    rw [ringChar.eq k p]
    exact hp
  obtain ⟨-, ⟨hM, hcc, hMsm, -, -⟩, ⟨hMZ, hMn, -, -, -⟩, -⟩ :=
    exceptional_toral_centralizer_identity_component τ k hk a ha
  have hFG : ∀ y ∈ adjointGroup τ k, F y ∈ adjointGroup τ k := fun y hy =>
    conj_mem_adjointGroup_of_map_eq hD _ (entrywiseFrobGL_mem p e hy)
  have hFZ : ∀ y ∈ Z, F y ∈ Z := by
    intro y hy
    obtain ⟨hyG, hyc⟩ := mem_toralCentralizer.1 hy
    refine mem_toralCentralizer.2 ⟨hFG y hyG, ?_⟩
    rw [← ht, ← map_inv, ← map_mul, ← map_mul, hyc]
  have hSeq : ∀ y, S y = frobTwistGL τ k p e (v * D) y := by
    intro y
    simp only [hS, hF, MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom, MulAut.conj_apply,
      mul_inv_rev]
    group
  have hSZ : ∀ y ∈ Z, S y ∈ Z := fun y hy =>
    mul_mem (mul_mem hv (hFZ y hy)) (inv_mem hv)
  have hSM : ∀ y ∈ M, frobTwistGL τ k p e (v * D) y ∈ M := fun y hy =>
    frobTwistGL_mem_of_connectedComponentIn p e (v * D) hM hcc
      (fun g hg => by
        rw [← hSeq]
        exact hSZ g (hMZ hg)) hy
  obtain ⟨m, hm, hcm⟩ := hcv
  obtain ⟨z, hzM, hz⟩ := exists_eq_inv_mul_frobTwistGL p he (v * D) hM hMsm hSM hm
  rw [← hSeq] at hz
  set g₁ := z * g with hg₁_def
  have hg₁ : g₁ * (F g₁)⁻¹ = v := by
    have hSz : S z = v * F z * v⁻¹ := rfl
    rw [hg₁_def, map_mul, mul_inv_rev]
    calc z * g * ((F g)⁻¹ * (F z)⁻¹) = z * (g * (F g)⁻¹) * (F z)⁻¹ := by group
      _ = z * (z⁻¹ * S z * v) * (F z)⁻¹ := by rw [hcm, hz]
      _ = v := by rw [hSz]; group
  have hzZ : z ∈ Z := hMZ hzM
  have hg₁G : g₁ ∈ adjointGroup τ k := mul_mem (mem_toralCentralizer.1 hzZ).1 hg
  have hzt : z * rootDiagUnit τ a * z⁻¹ = rootDiagUnit τ a := by
    have hzc := (mem_toralCentralizer.1 hzZ).2
    calc z * rootDiagUnit τ a * z⁻¹ =
        (rootDiagUnit τ a * z * (rootDiagUnit τ a)⁻¹) * rootDiagUnit τ a * z⁻¹ := by rw [hzc]
      _ = rootDiagUnit τ a := by group
  have hg₁x : g₁ * x * g₁⁻¹ = rootDiagUnit τ a := by
    calc g₁ * x * g₁⁻¹ = z * (g * x * g⁻¹) * z⁻¹ := by rw [hg₁_def]; group
      _ = rootDiagUnit τ a := by rw [hgx, hzt]
  have hFg₁ : F g₁ = v⁻¹ * g₁ := by
    calc F g₁ = (g₁ * (F g₁)⁻¹)⁻¹ * g₁ := by group
      _ = v⁻¹ * g₁ := by rw [hg₁]
  have hSconj : ∀ u, S (g₁ * u * g₁⁻¹) = g₁ * F u * g₁⁻¹ := by
    intro u
    change v * F (g₁ * u * g₁⁻¹) * v⁻¹ = _
    rw [map_mul, map_mul, map_inv, hFg₁]
    group
  have hconj : (R ⊓ Subgroup.centralizer {x}).map (MulAut.conj g₁).toMonoidHom =
      fixedPointsIn Z S := by
    ext y
    rw [Subgroup.mem_map, mem_fixedPointsIn]
    constructor
    · rintro ⟨u, hu, rfl⟩
      obtain ⟨⟨huG, huF⟩, hux⟩ := Subgroup.mem_inf.1 hu
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hux
      simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
      refine ⟨mem_toralCentralizer.2 ⟨mul_mem (mul_mem hg₁G huG) (inv_mem hg₁G), ?_⟩, ?_⟩
      · rw [← hg₁x]
        calc g₁ * x * g₁⁻¹ * (g₁ * u * g₁⁻¹) * (g₁ * x * g₁⁻¹)⁻¹ =
            g₁ * (x * u) * x⁻¹ * g₁⁻¹ := by group
          _ = g₁ * u * g₁⁻¹ := by rw [← hux]; group
      · rw [hSconj]
        exact congrArg (fun w => g₁ * w * g₁⁻¹) huF
    · rintro ⟨hyZ, hyS⟩
      obtain ⟨hyG, hyc⟩ := mem_toralCentralizer.1 hyZ
      refine ⟨g₁⁻¹ * y * g₁, Subgroup.mem_inf.2 ⟨mem_fixedPointsIn.2 ⟨?_, ?_⟩, ?_⟩, ?_⟩
      · exact mul_mem (mul_mem (inv_mem hg₁G) hyG) hg₁G
      · have h := hSconj (g₁⁻¹ * y * g₁)
        rw [show g₁ * (g₁⁻¹ * y * g₁) * g₁⁻¹ = y by group, hyS] at h
        change F (g₁⁻¹ * y * g₁) = g₁⁻¹ * y * g₁
        calc F (g₁⁻¹ * y * g₁) = g₁⁻¹ * (g₁ * F (g₁⁻¹ * y * g₁) * g₁⁻¹) * g₁ := by group
          _ = g₁⁻¹ * y * g₁ := by rw [← h]
      · rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
        have hc : y * (g₁ * x * g₁⁻¹) = (g₁ * x * g₁⁻¹) * y := by
          rw [hg₁x]
          calc y * rootDiagUnit τ a =
              (rootDiagUnit τ a * y * (rootDiagUnit τ a)⁻¹) * rootDiagUnit τ a := by rw [hyc]
            _ = rootDiagUnit τ a * y := by group
        calc g₁⁻¹ * y * g₁ * x = g₁⁻¹ * (y * (g₁ * x * g₁⁻¹)) * g₁ := by group
          _ = g₁⁻¹ * ((g₁ * x * g₁⁻¹) * y) * g₁ := by rw [hc]
          _ = x * (g₁⁻¹ * y * g₁) := by group
      · simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
        group
  have hCRfin : Finite (R ⊓ Subgroup.centralizer {x} : Subgroup (ModGL τ k)) :=
    Finite.of_injective _ (Subgroup.inclusion_injective
      (inf_le_left : R ⊓ Subgroup.centralizer {x} ≤ R))
  have hZSfin : Finite (fixedPointsIn Z S) := by
    rw [← hconj]
    exact Finite.of_equiv _ ((MulAut.conj g₁).subgroupMap _).toEquiv
  have hQZ : fixedPointsIn M S ≤ fixedPointsIn Z S := inf_le_inf_right _ hMZ
  have hQfin : Finite (fixedPointsIn M S) :=
    Finite.of_injective _ (Subgroup.inclusion_injective hQZ)
  have hQn : ((fixedPointsIn M S).subgroupOf (fixedPointsIn Z S)).Normal := by
    constructor
    rintro ⟨n, hnZS⟩ hn ⟨y, hy⟩
    rw [Subgroup.mem_subgroupOf] at hn ⊢
    obtain ⟨hnM, hnS⟩ := mem_fixedPointsIn.1 hn
    obtain ⟨hyZ, hyS⟩ := mem_fixedPointsIn.1 hy
    change y * n * y⁻¹ ∈ fixedPointsIn M S
    refine mem_fixedPointsIn.2 ⟨?_, ?_⟩
    · exact (Subgroup.mem_normalizer_iff.1 (toralCentralizer_le_normalizer a hyZ) n).1 hnM
    · rw [map_mul, map_mul, map_inv, hyS, hnS]
  have hCH : H ⊓ Subgroup.centralizer {x} = H ⊓ (R ⊓ Subgroup.centralizer {x}) := by
    rw [← inf_assoc, inf_eq_left.2 hHR]
  have hQ' : fixedPointsIn M S = M ⊓ fixedPointsIn Z S := by
    rw [fixedPointsIn, fixedPointsIn, ← inf_assoc, inf_eq_left.2 hMZ]
  have := normal_inf_subgroupOf (H := H) (B := R ⊓ Subgroup.centralizer {x}) (R := R) inf_le_left
  have := isSolvable_quotient_inf_subgroupOf (H := H) (B := R ⊓ Subgroup.centralizer {x})
    (R := R) inf_le_left
  have := normal_inf_subgroupOf (H := M) (B := fixedPointsIn Z S) (R := Z) inf_le_left
  have : Group.IsSolvable (Z ⧸ M.subgroupOf Z) :=
    Group.isSolvable_of_comm (toralQuotient_mul_comm hk ha)
  have := isSolvable_quotient_inf_subgroupOf (H := M) (B := fixedPointsIn Z S) (R := Z)
    inf_le_left
  have hchain : ∀ ℓ : ℕ, ℓ.Prime → ∀ L : Subgroup (ModGL τ k),
      (L ≤ H ⊓ Subgroup.centralizer {x} ∧
        CFSG.IsPComponent ℓ (L.subgroupOf (H ⊓ Subgroup.centralizer {x}))) ↔
      (L.map (MulAut.conj g₁).toMonoidHom ≤ fixedPointsIn M S ∧
        CFSG.IsPComponent ℓ ((L.map (MulAut.conj g₁).toMonoidHom).subgroupOf
          (fixedPointsIn M S))) := by
    intro ℓ hℓ L
    rw [hCH, hQ', ← isPComponent_subgroupOf_iff_of_isSolvable
        (A := H ⊓ (R ⊓ Subgroup.centralizer {x})) inf_le_right ℓ hℓ L,
      isPComponent_subgroupOf_map_conj_iff g₁ hconj ℓ hℓ L,
      isPComponent_subgroupOf_iff_of_isSolvable (A := M ⊓ fixedPointsIn Z S) inf_le_right ℓ hℓ]
  refine ⟨z, hzM, hg₁, hconj, hQfin, hQZ, hQn, fun ℓ hℓ => ⟨hchain ℓ hℓ,
    ⟨Equiv.subtypeEquiv (MulEquiv.mapSubgroup (MulAut.conj g₁)).toEquiv fun L => hchain ℓ hℓ L,
      fun L => rfl⟩, ?_⟩⟩
  intro hQq L hL hLc
  obtain ⟨hL', hLc'⟩ := (hchain ℓ hℓ L).1 ⟨hL, hLc⟩
  exact (isQuasisimple_congr ((MulAut.conj g₁).subgroupMap L)).2 (hQq _ hL' hLc')

variable (τ k) in
theorem exceptional_rational_centralizer_component_cocycle_reduction
    (hp : p ≠ 2) (e : ℕ)
    (he : 1 ≤ e) (D : ModGL τ k) (hD : IsDiagramTwistMatrix τ k D)
    (hRfin : Finite (fixedPointsIn (adjointGroup τ k) (frobTwistGL τ k p e D)))
    (H : Subgroup (ModGL τ k)) (hHR : H ≤ fixedPointsIn (adjointGroup τ k) (frobTwistGL τ k p e D))
    [(H.subgroupOf (fixedPointsIn (adjointGroup τ k) (frobTwistGL τ k p e D))).Normal]
    [Group.IsSolvable (fixedPointsIn (adjointGroup τ k) (frobTwistGL τ k p e D) ⧸
      H.subgroupOf (fixedPointsIn (adjointGroup τ k) (frobTwistGL τ k p e D)))]
    (x : ModGL τ k) (_hxR : x ∈ fixedPointsIn (adjointGroup τ k) (frobTwistGL τ k p e D))
    (_hx : x ^ 2 = 1) (a : Fin τ.rank → kˣ) (ha : ∀ i, a i = 1 ∨ a i = -1) (g : ModGL τ k)
    (hg : g ∈ adjointGroup τ k) (hgx : g * x * g⁻¹ = rootDiagUnit τ a)
    (ht : frobTwistGL τ k p e D (rootDiagUnit τ a) = rootDiagUnit τ a)
    (v : ModGL τ k) (hv : v ∈ toralCentralizer τ k a)
    (hcv : ∃ m ∈ toralRootGroup τ k a, g * (frobTwistGL τ k p e D g)⁻¹ = m * v) :
    ∃ z ∈ toralRootGroup τ k a,
      z * g * (frobTwistGL τ k p e D (z * g))⁻¹ = v ∧
      (fixedPointsIn (adjointGroup τ k) (frobTwistGL τ k p e D) ⊓
          Subgroup.centralizer {x}).map (MulAut.conj (z * g)).toMonoidHom =
        fixedPointsIn (toralCentralizer τ k a)
          ((MulAut.conj v).toMonoidHom.comp (frobTwistGL τ k p e D)) ∧
      Finite (fixedPointsIn (toralRootGroup τ k a)
        ((MulAut.conj v).toMonoidHom.comp (frobTwistGL τ k p e D))) ∧
      fixedPointsIn (toralRootGroup τ k a)
          ((MulAut.conj v).toMonoidHom.comp (frobTwistGL τ k p e D)) ≤
        fixedPointsIn (toralCentralizer τ k a)
          ((MulAut.conj v).toMonoidHom.comp (frobTwistGL τ k p e D)) ∧
      ((fixedPointsIn (toralRootGroup τ k a)
          ((MulAut.conj v).toMonoidHom.comp (frobTwistGL τ k p e D))).subgroupOf
        (fixedPointsIn (toralCentralizer τ k a)
          ((MulAut.conj v).toMonoidHom.comp (frobTwistGL τ k p e D)))).Normal ∧
      ∀ ℓ : ℕ, ℓ.Prime →
        (∀ L : Subgroup (ModGL τ k),
          (L ≤ H ⊓ Subgroup.centralizer {x} ∧
            CFSG.IsPComponent ℓ (L.subgroupOf (H ⊓ Subgroup.centralizer {x}))) ↔
          (L.map (MulAut.conj (z * g)).toMonoidHom ≤ fixedPointsIn (toralRootGroup τ k a)
              ((MulAut.conj v).toMonoidHom.comp (frobTwistGL τ k p e D)) ∧
            CFSG.IsPComponent ℓ ((L.map (MulAut.conj (z * g)).toMonoidHom).subgroupOf
              (fixedPointsIn (toralRootGroup τ k a)
                ((MulAut.conj v).toMonoidHom.comp (frobTwistGL τ k p e D)))))) ∧
        (∃ eqv : {L : Subgroup (ModGL τ k) // L ≤ H ⊓ Subgroup.centralizer {x} ∧
              CFSG.IsPComponent ℓ (L.subgroupOf (H ⊓ Subgroup.centralizer {x}))} ≃
            {L : Subgroup (ModGL τ k) // L ≤ fixedPointsIn (toralRootGroup τ k a)
                ((MulAut.conj v).toMonoidHom.comp (frobTwistGL τ k p e D)) ∧
              CFSG.IsPComponent ℓ (L.subgroupOf (fixedPointsIn (toralRootGroup τ k a)
                ((MulAut.conj v).toMonoidHom.comp (frobTwistGL τ k p e D))))},
          ∀ L, (eqv L : Subgroup (ModGL τ k)) =
            (L : Subgroup (ModGL τ k)).map (MulAut.conj (z * g)).toMonoidHom) ∧
        ((∀ L : Subgroup (ModGL τ k), L ≤ fixedPointsIn (toralRootGroup τ k a)
              ((MulAut.conj v).toMonoidHom.comp (frobTwistGL τ k p e D)) →
            CFSG.IsPComponent ℓ (L.subgroupOf (fixedPointsIn (toralRootGroup τ k a)
              ((MulAut.conj v).toMonoidHom.comp (frobTwistGL τ k p e D)))) →
            CFSG.IsQuasisimple L) →
          ∀ L : Subgroup (ModGL τ k), L ≤ H ⊓ Subgroup.centralizer {x} →
            CFSG.IsPComponent ℓ (L.subgroupOf (H ⊓ Subgroup.centralizer {x})) →
            CFSG.IsQuasisimple L) :=
  rational_centralizer_cocycle_reduction_of_map_conj p hp he hD.map_conj_eq hRfin hHR ha hg hgx ht
    hv hcv

end CFSG.LieType.AlgebraicGroups
