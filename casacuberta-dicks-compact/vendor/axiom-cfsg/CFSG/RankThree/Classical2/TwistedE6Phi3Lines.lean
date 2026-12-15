/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/Classical2/TwistedE6Phi3Lines.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.Foundations.QuasisimpleMulEquiv
public import CFSG.GroupTheory.LocalCores.PrimeSetCore
public import CFSG.GroupTheory.PCore.Defs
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
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedD4TorusWords
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.ParabolicRootFactorData
public import CFSG.LieType.Chevalley.RootCharacterConjugation
public import CFSG.LieType.Chevalley.RootDiagonalWeylTransporter
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.ToralCentralizerQuotient
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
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
public import CFSG.LocalAnalysis.ComponentClassification.SemisimpleComponentStructure
public import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogG2EvenCalculus
public import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogG2EvenWeyl
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.RootDiagonalConjugation
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.Classical2.TwistedE6Phi3Centralizer
public import CFSG.RankThree.Classical2.TwistedE6Phi3Sylow
public import CFSG.RankThree.Classical2.TwistedE6Phi3Torus
public import CFSG.RankThree.E6.CoxeterSquareEisensteinLines
public import CFSG.RankThree.E6.RootLatticeTools
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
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
public import CFSG.Timmesfeld.Orders.ExceptionalTwistedWeyl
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
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Perfect
public import Mathlib.FieldTheory.Separable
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
public import Mathlib.LinearAlgebra.FreeModule.Finite.CardQuotient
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

namespace CFSG.RankThree.Classical2

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.RankThree.E6
  CFSG.LocalAnalysis.ComponentInitial CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley
open scoped Matrix

variable {Ω : Type} [Field Ω] {Fr : Ω →+* Ω}

section Hom

variable {p : ℕ} [NeZero p]

omit [NeZero p] in
theorem pow_mod_eq_of_pow_eq_one {M : Type*} [Monoid M] {ζ : M} (hζ : ζ ^ p = 1) (n : ℕ) :
    ζ ^ (n % p) = ζ ^ n := by
  conv_rhs => rw [← Nat.mod_add_div n p, pow_add, pow_mul, hζ, one_pow, mul_one]

@[expose] def phi3TorsionHom (ζ : Ωˣ) (hζ : ζ ^ p = 1) (r : ZMod p) :
    Multiplicative (ZMod p × ZMod p) →* ModGL Tag.E6 Ω where
  toFun x := rootDiagUnit Tag.E6
    (fun i => ζ ^ (eisensteinColumn r (Multiplicative.toAdd x).1 (Multiplicative.toAdd x).2 i).val)
  map_one' := by
    change rootDiagUnit Tag.E6 (fun i => ζ ^ (eisensteinColumn r 0 0 i).val) = 1
    rw [eisensteinColumn_zero]
    simp only [Pi.zero_apply, ZMod.val_zero, pow_zero]
    exact rootDiagUnit_one
  map_mul' x y := by
    change rootDiagUnit Tag.E6 (fun i => ζ ^ (eisensteinColumn r
        (Multiplicative.toAdd x + Multiplicative.toAdd y).1
        (Multiplicative.toAdd x + Multiplicative.toAdd y).2 i).val) = _
    rw [← rootDiagUnit_mul]
    congr 1
    funext i
    simp only [Prod.fst_add, Prod.snd_add, eisensteinColumn_add, Pi.add_apply, Pi.mul_apply,
      ZMod.val_add, pow_mod_eq_of_pow_eq_one hζ, pow_add]

theorem phi3TorsionHom_apply (ζ : Ωˣ) (hζ : ζ ^ p = 1) (r : ZMod p) (a b : ZMod p) :
    phi3TorsionHom ζ hζ r (Multiplicative.ofAdd (a, b)) =
      rootDiagUnit Tag.E6 (fun i => ζ ^ (eisensteinColumn r a b i).val) :=
  rfl

theorem phi3TorsionHom_injective {ζ : Ωˣ} (hζ : IsPrimitiveRoot ζ p) (r : ZMod p) :
    Function.Injective (phi3TorsionHom ζ hζ.pow_eq_one r) := by
  intro x y hxy
  have h1 := rootDiagUnit_injective hxy
  have h2 : ∀ i, eisensteinColumn r (Multiplicative.toAdd x).1 (Multiplicative.toAdd x).2 i =
      eisensteinColumn r (Multiplicative.toAdd y).1 (Multiplicative.toAdd y).2 i := fun i =>
    ZMod.val_injective p (hζ.pow_inj (ZMod.val_lt _) (ZMod.val_lt _) (congrFun h1 i))
  have h4 := h2 (e6Index 4)
  have h5 := h2 (e6Index 5)
  rw [eisensteinColumn_four, eisensteinColumn_four] at h4
  rw [eisensteinColumn_five, eisensteinColumn_five] at h5
  exact Multiplicative.toAdd.injective (Prod.ext h4 h5)

theorem torusRootKernel_phi3TorsionHom {ζ : Ωˣ} (hζ : IsPrimitiveRoot ζ p) (r a b : ZMod p) :
    torusRootKernel (phi3TorsionHom ζ hζ.pow_eq_one r (Multiplicative.ofAdd (a, b))) =
      rootKernel (eisensteinColumn r a b) := by
  rw [phi3TorsionHom_apply, torusRootKernel_rootDiagUnit,
    rootCharKernel_zetaPow hζ (eisensteinColumn r a b)]

end Hom

section Torsion

variable [IsAlgClosed Ω] {q p : ℕ} [NeZero p]

theorem mem_phi3TorusTorsion_iff (hFr : ∀ c, Fr c = c ^ q) {ζ : Ωˣ} (hζ : IsPrimitiveRoot ζ p)
    (hr : (-(q : ZMod p)) ^ 2 - -(q : ZMod p) + 1 = 0) (x : ModGL Tag.E6 Ω) :
    x ∈ phi3TorusTorsion Ω Fr p ↔
      ∃ ab : ZMod p × ZMod p,
        phi3TorsionHom ζ hζ.pow_eq_one (-(q : ZMod p)) (Multiplicative.ofAdd ab) = x := by
  constructor
  · intro hx
    obtain ⟨a, b, rfl⟩ := exists_eq_rootDiagUnit_eisenstein hFr hζ hx hr
    exact ⟨(a, b), rfl⟩
  · rintro ⟨⟨a, b⟩, rfl⟩
    refine ⟨⟨rootDiagUnit_mem_torusGroup _,
      torusGroup_le_adjointGroup_E6 (rootDiagUnit_mem_torusGroup _),
      (phi3Theta_rootDiagUnit_eq_iff hFr _).mpr
        ((zetaPow_mem_ker_monomialHom_iff hζ _ _).mpr
          ((phi3Matrix_transpose_mulVec_eq_zero_iff q _).mpr
            (dualMatrix_mulVec_eisensteinColumn hr a b)))⟩, ?_⟩
    rw [← map_pow, ← ofAdd_nsmul]
    have : p • (a, b) = (0 : ZMod p × ZMod p) := by
      rw [Prod.smul_mk, nsmul_eq_mul, nsmul_eq_mul, ZMod.natCast_self, zero_mul, zero_mul]
      rfl
    rw [this, ofAdd_zero, map_one]

@[expose] def phi3Line (ζ : Ωˣ) (hζ : ζ ^ p = 1) (r : ZMod p) (k : Fin 8) :
    Subgroup (ModGL Tag.E6 Ω) :=
  Subgroup.zpowers (phi3TorsionHom ζ hζ r (Multiplicative.ofAdd (eisLinePoint r k)))

theorem eisensteinLineForm_smul {R : Type*} [CommRing R] (r m a b : R) (k : Fin 8) :
    eisensteinLineForm r (m * a) (m * b) k = m * eisensteinLineForm r a b k := by
  rw [eisensteinLineForm_eq, eisensteinLineForm_eq]
  ring

omit [IsAlgClosed Ω] in
theorem phi3TorsionHom_zpow (ζ : Ωˣ) (hζ : ζ ^ p = 1) (r : ZMod p) (P : ZMod p × ZMod p)
    (m : ℤ) : phi3TorsionHom ζ hζ r (Multiplicative.ofAdd P) ^ m =
      phi3TorsionHom ζ hζ r (Multiplicative.ofAdd ((m : ZMod p) * P.1, (m : ZMod p) * P.2)) := by
  rw [← map_zpow, ← ofAdd_zsmul]
  congr 2
  rw [Prod.smul_mk, zsmul_eq_mul, zsmul_eq_mul]

theorem phi3Line_spec [Fact p.Prime] (hp3 : 3 < p) (hFr : ∀ c, Fr c = c ^ q) {ζ : Ωˣ}
    (hζ : IsPrimitiveRoot ζ p) (hr : (-(q : ZMod p)) ^ 2 - -(q : ZMod p) + 1 = 0)
    (k : Fin 8) :
    phi3Line ζ hζ.pow_eq_one (-(q : ZMod p)) k ≤ phi3TorusTorsion Ω Fr p ∧
    Nat.card (phi3Line ζ hζ.pow_eq_one (-(q : ZMod p)) k) = p ∧
    (∀ y ∈ phi3Line ζ hζ.pow_eq_one (-(q : ZMod p)) k, y ≠ 1 →
      ∃ ab : ZMod p × ZMod p, ab ≠ 0 ∧
        eisensteinLineForm (-(q : ZMod p)) ab.1 ab.2 k = 0 ∧
        torusRootKernel y = rootKernel (eisensteinColumn (-(q : ZMod p)) ab.1 ab.2)) ∧
    ∀ k' : Fin 8, k ≠ k' →
      phi3Line ζ hζ.pow_eq_one (-(q : ZMod p)) k ⊓ phi3Line ζ hζ.pow_eq_one (-(q : ZMod p)) k' =
        ⊥ := by
  set r : ZMod p := -(q : ZMod p)
  set ψ := phi3TorsionHom ζ hζ.pow_eq_one r
  have hpt : ∀ k : Fin 8, ψ (Multiplicative.ofAdd (eisLinePoint r k)) ∈ phi3TorusTorsion Ω Fr p :=
    fun k => (mem_phi3TorusTorsion_iff hFr hζ hr _).2 ⟨_, rfl⟩
  have hg1 : ∀ k : Fin 8, ψ (Multiplicative.ofAdd (eisLinePoint r k)) ≠ 1 := fun k h => by
    rw [← map_one ψ] at h
    exact eisLinePoint_ne_zero r k (Multiplicative.ofAdd.injective
      (phi3TorsionHom_injective hζ r h))
  have hmem : ∀ k : Fin 8, ∀ y ∈ phi3Line ζ hζ.pow_eq_one r k,
      ∃ ab : ZMod p × ZMod p, eisensteinLineForm r ab.1 ab.2 k = 0 ∧
        ψ (Multiplicative.ofAdd ab) = y := fun k y hy => by
    obtain ⟨m, rfl⟩ := Subgroup.mem_zpowers_iff.1 hy
    refine ⟨((m : ZMod p) * (eisLinePoint r k).1, (m : ZMod p) * (eisLinePoint r k).2), ?_,
      (phi3TorsionHom_zpow ζ hζ.pow_eq_one r _ m).symm⟩
    rw [eisensteinLineForm_smul, eisensteinLineForm_eisLinePoint, mul_zero]
  refine ⟨Subgroup.zpowers_le.2 (hpt k), ?_, fun y hy hy1 => ?_, fun k' hkk' => ?_⟩
  · rw [phi3Line, Nat.card_zpowers]
    refine orderOf_eq_prime ?_ (hg1 k)
    exact (hpt k).2
  · obtain ⟨ab, hab, rfl⟩ := hmem k y hy
    refine ⟨ab, fun h0 => hy1 (by rw [h0, ofAdd_zero, map_one]), hab, ?_⟩
    exact torusRootKernel_phi3TorsionHom hζ r ab.1 ab.2
  · rw [eq_bot_iff]
    intro y hy
    obtain ⟨ab, hab, rfl⟩ := hmem k y hy.1
    obtain ⟨ab', hab', hψ⟩ := hmem k' _ hy.2
    have he : ab' = ab := Multiplicative.ofAdd.injective (phi3TorsionHom_injective hζ r hψ)
    rw [he] at hab'
    by_contra h0
    have hab0 : (ab.1, ab.2) ≠ 0 := fun h => h0 (by
      change ψ (Multiplicative.ofAdd ab) ∈ (⊥ : Subgroup (ModGL Tag.E6 Ω))
      rw [show ab = 0 from h, ofAdd_zero, map_one]
      exact one_mem _)
    exact hkk' (eq_of_eisensteinLineForm_eq_zero hp3 hr hab0 hab hab')

theorem phi3Line_twoA2 [Fact p.Prime] (hp3 : 3 < p) (hFr : ∀ c, Fr c = c ^ q) {ζ : Ωˣ}
    (hζ : IsPrimitiveRoot ζ p) (hr : (-(q : ZMod p)) ^ 2 - -(q : ZMod p) + 1 = 0)
    {k : Fin 8} (hk : k.val < 4) {y : ModGL Tag.E6 Ω}
    (hy : y ∈ phi3Line ζ hζ.pow_eq_one (-(q : ZMod p)) k) (hy1 : y ≠ 1) :
    ∃ w : WeylGroup Tag.E6, (w • ·) '' torusRootKernel y = parabolicRoots Tag.E6 supportA2A2 := by
  obtain ⟨-, -, hspec, -⟩ := phi3Line_spec (Fr := Fr) hp3 hFr hζ hr k
  obtain ⟨ab, hab, hline, hker⟩ := hspec y hy hy1
  obtain ⟨-, -, -, -, h⟩ := E6_Coxeter_square_eight_Eisenstein_root_kernel_lines
  obtain ⟨-, -, -, -, -, hA2A2, -⟩ := h p hp3 _ hr
  obtain ⟨w, hw, -⟩ := hA2A2 k hk
  refine ⟨w, ?_⟩
  rw [hker]
  exact (hw ab.1 ab.2 hab hline).1

end Torsion

section Planes

variable {K : Type} [Field K] {σ : K →+* K} [Algebra K Ω]

theorem centralizer_of_torusRootKernel_eq_empty [IsAlgClosed Ω] {p : ℕ} [Fact p.Prime]
    (hp5 : 5 < p) (hpΩ : (p : Ω) ≠ 0) {g x : ModGL Tag.E6 Ω}
    (hCs : phi3CStar K σ Ω g ≤ phi3FixedGroup Ω Fr) (hx : x ∈ phi3TStar K σ Ω Fr g)
    (hxp : x ^ p = 1) (hker0 : torusRootKernel x = ∅) :
    adjointGroup Tag.E6 Ω ⊓ Subgroup.centralizer {x} = torusGroup Tag.E6 Ω ∧
      phi3CStar K σ Ω g ⊓ Subgroup.centralizer {x} ≤ phi3Torus Ω Fr := by
  have hxH : x ∈ torusGroup Tag.E6 Ω := hx.1.1
  have hC : adjointGroup Tag.E6 Ω ⊓ Subgroup.centralizer {x} = torusGroup Tag.E6 Ω := by
    rw [centralizer_eq_sup_of_pow_eq_one hp5 hpΩ hxH hxp, hker0]
    have : rootSpan Tag.E6 Ω (∅ : Set (Fin Tag.E6.rank → ℤ)) = ⊥ := by
      simp only [rootSpan, Set.mem_empty_iff_false, iSup_false, iSup_bot]
    rw [this, sup_bot_eq]
  refine ⟨hC, fun y hy => ⟨?_, hCs hy.1⟩⟩
  have hyC : y ∈ adjointGroup Tag.E6 Ω ⊓ Subgroup.centralizer {x} :=
    ⟨(hCs hy.1).1, hy.2⟩
  rw [hC] at hyC
  exact hyC

theorem eq_phi3TorusTorsion {p : ℕ} {g : ModGL Tag.E6 Ω} (hT : Nat.card (phi3TorusTorsion Ω Fr p) =
    p ^ 2) [Finite (phi3TorusTorsion Ω Fr p)] {E : Subgroup (ModGL Tag.E6 Ω)}
    (hE : E ≤ phi3TStar K σ Ω Fr g) (hEp : ∀ y ∈ E, y ^ p = 1) (hEc : Nat.card E = p ^ 2) :
    E = phi3TorusTorsion Ω Fr p :=
  Subgroup.eq_of_le_of_card_ge (fun y hy => ⟨(hE hy).1, hEp y hy⟩) (by rw [hT, hEc])

end Planes

section Setup

theorem phi3_prime_setup [IsAlgClosed Ω] {ℓ f : ℕ} [Fact ℓ.Prime] [CharP Ω ℓ] (hf : 1 ≤ f)
    {p : ℕ} (hp : p.Prime) (hpq : p ∣ (ℓ ^ f) ^ 2 + ℓ ^ f + 1) :
    (p : Ω) ≠ 0 ∧ (∃ ζ : Ωˣ, IsPrimitiveRoot ζ p) ∧
      (-((ℓ ^ f : ℕ) : ZMod p)) ^ 2 - -((ℓ ^ f : ℕ) : ZMod p) + 1 = 0 := by
  have hq0 : ((ℓ : Ω)) ^ f = 0 := by
    rw [CharP.cast_eq_zero, zero_pow (show f ≠ 0 by omega)]
  have hpΩ : (p : Ω) ≠ 0 := fun h => by
    obtain ⟨c, hc⟩ := hpq
    have h1 : (((ℓ ^ f) ^ 2 + ℓ ^ f + 1 : ℕ) : Ω) = 0 := by rw [hc, Nat.cast_mul, h, zero_mul]
    push_cast at h1
    rw [hq0] at h1
    norm_num at h1
  refine ⟨hpΩ, ?_, ?_⟩
  · have : NeZero (p : Ω) := ⟨hpΩ⟩
    have := IsSepClosed.hasEnoughRootsOfUnity Ω p
    obtain ⟨ζ₀, hζ₀⟩ := HasEnoughRootsOfUnity.exists_isPrimitiveRoot Ω p
    refine ⟨(hζ₀.isUnit hp.ne_zero).unit, IsPrimitiveRoot.coe_units_iff.mp ?_⟩
    rw [IsUnit.unit_spec]
    exact hζ₀
  · have h := (ZMod.natCast_eq_zero_iff _ p).mpr hpq
    push_cast at h ⊢
    linear_combination h

end Setup

end CFSG.RankThree.Classical2
