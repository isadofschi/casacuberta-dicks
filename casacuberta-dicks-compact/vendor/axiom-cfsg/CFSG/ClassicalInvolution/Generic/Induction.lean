/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ClassicalInvolution/Generic/Induction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq
-- VENDOR: `Nat.strong_induction_on` case `h` → `ind`.

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.ClassicalInvolution.Generic.Frame
public import CFSG.ClassicalInvolution.Generic.LineModel
public import CFSG.ClassicalInvolution.Generic.QuadraticNorm
public import CFSG.ClassicalInvolution.SL2Facts
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.FormFlag
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.RootSystem.Form
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.G2.Extras
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.Steinberg.TwistedD4.Defs
public import CFSG.LieType.Steinberg.TwistedE6.Defs
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LieType.Universal.Catalog
public import CFSG.LieType.Universal.RootData
public import CFSG.LieType.Universal.SpecialLinearExtras
public import CFSG.LieType.Universal.SpecialLinearRoots
public import CFSG.LieType.Universal.Spin.Action
public import CFSG.LieType.Universal.SymplecticRoots
public import CFSG.LieType.Universal.Unitary.Roots
public import CFSG.LieType.Universal.Unitary.Roots.Levels
public import CFSG.LieType.Universal.Unitary.Roots.Monomial
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearNative
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearAction
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearInnerParameters
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.Layer
public import CFSG.LocalAnalysis.ComponentClassification.OddCore
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.TwoComponents
public import CFSG.LocalAnalysis.ComponentClassification.TwoResidual
public import CFSG.Models
public import CFSG.Open.ClassicalInvolutionTheoremMilestoneDefs
public import CFSG.Open.Defs
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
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
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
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
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Aut
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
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
public import Mathlib.FieldTheory.Galois.IsGaloisGroup
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommPiCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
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
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.QuadraticForm.Basis
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.Span.Defs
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
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.CliffordAlgebra.PBW
public import TauCeti.LinearAlgebra.CliffordAlgebra.Spin.Kernel
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.SumRootGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.TorusGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Weyl
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin
public import TauCeti.RepresentationTheory.Spin.Structure

public section

namespace CFSG.ClassicalInvolution.Generic

open CFSG.Open CFSG.LieType CFSG.LieType.Universal
open scoped MatrixGroups

section Models

@[expose] def IsFundTag : CFSG.Assembly.LowTwoRank.StatedLieTag → Prop
  | .PSL | .PSU | .PSp | .POmegaOdd | .POmegaPlus | .POmegaMinus
  | .G2 | .F4 | .E6 | .E7 | .E8 | .twistedE6 | .trialityD4 => True
  | _ => False

@[expose] noncomputable def modelUniv (t : CFSG.Assembly.LowTwoRank.StatedLieTag)
    (n p f : ℕ) (hp : p.Prime) : LieUniversal :=
  haveI : Fact p.Prime := ⟨hp⟩
  match t with
  | .G2 =>
    ⟨↥(CFSG.Blueprint.Chevalley.adjointGroup .G2 (GaloisField p f)),
      CFSG.LieType.Steinberg.Adjoint.g2Datum (GaloisField p f)⟩
  | .trialityD4 =>
    ⟨↥(CFSG.LieType.Steinberg.TwistedD4.twistedGroup
        (iterateFrobenius (GaloisField p (3 * f)) p f)),
      CFSG.LieType.Steinberg.TwistedD4.twistedDatum
        (iterateFrobenius (GaloisField p (3 * f)) p f)⟩
  | _ => lieUniversal t n p f hp

variable {K : Type} [Group K]

open CFSG.LieType.RootSystem in
@[expose] def IsLongestRoot (D : UniversalRootDatum K) (γ : Fin D.rank → ℤ) : Prop :=
  γ ∈ D.roots ∧ ∀ δ ∈ D.roots,
    form D.isFiniteType (toRat δ) (toRat δ) ≤ form D.isFiniteType (toRat γ) (toRat γ)

@[expose] def fundamentalSubgroups (t : CFSG.Assembly.LowTwoRank.StatedLieTag)
    (D : UniversalRootDatum K) : Set (Subgroup K) :=
  {R | ∃ (g : K) (γ : Fin D.rank → ℤ),
    (IsLongestRoot D γ ∨ (t = .G2 ∧ γ ∈ D.roots) ∨ (t = .trialityD4 ∧ γ ∈ D.roots)) ∧
    R = conjSub g (D.rootGroup γ ⊔ D.rootGroup (-γ))}

@[expose] def FundamentalSingleClass (t : CFSG.Assembly.LowTwoRank.StatedLieTag)
    (D : UniversalRootDatum K) : Prop :=
  ∀ R ∈ fundamentalSubgroups t D, ∀ R' ∈ fundamentalSubgroups t D, ∃ g : K, R' = conjSub g R

@[expose] def ModelClauseZero : Prop :=
  ∀ (t : CFSG.Assembly.LowTwoRank.StatedLieTag) (n p e : ℕ) (hp : p.Prime), IsFundTag t →
    CFSG.Assembly.LowTwoRank.StatedLieAdmissible t n p e →
    CFSG.Open.IsQuasisimple (modelUniv t n p e hp).K ∧
      CFSG.Blueprint.LieModel
        ((modelUniv t n p e hp).K ⧸ Subgroup.center (modelUniv t n p e hp).K) t n p e

end Models

section Class

variable (p f : ℕ) [Fact p.Prime] {Y : Type} [Group Y]

structure IsClassicalMember (L : Subgroup Y) (z : Y) : Prop where
  orderOf_eq_two : orderOf z = 2
  mem : z ∈ L
  perfect : Group.IsPerfect L
  subnormal : IsSubnormal L (Subgroup.centralizer ({z} : Set Y))
  nonempty_equiv : Nonempty (L ⧸ classicalInvolutionOddCore L ≃* SL(2, GaloisField p f))

structure InClass (Λ : Set (Subgroup Y)) : Prop where
  nonempty : Λ.Nonempty
  conjInvariant : ConjInvariant Λ
  generated : ⨆ L ∈ Λ, L = ⊤
  classical : ∀ L ∈ Λ, ∃ z : Y, IsClassicalMember p f L z

variable {p f}

@[expose] def ExactMembers (Λ : Set (Subgroup Y)) : Prop :=
  ∀ L ∈ Λ, classicalInvolutionOddCore L = ⊥

theorem IsClassicalMember.nonempty_equiv_sl2 {L : Subgroup Y} {z : Y}
    (h : IsClassicalMember p f L z) (hL : classicalInvolutionOddCore L = ⊥) :
    Nonempty (L ≃* SL(2, GaloisField p f)) := by
  obtain ⟨e⟩ := h.nonempty_equiv
  exact ⟨((QuotientGroup.quotientMulEquivOfEq hL).trans QuotientGroup.quotientBot).symm.trans e⟩

@[expose] def restrictFamily (Λ : Set (Subgroup Y)) (H : Subgroup Y) : Set (Subgroup H) :=
  {L' | ∃ L ∈ Λ, L ≤ H ∧ L' = L.subgroupOf H}

@[expose] def centralizingMembers (Λ : Set (Subgroup Y)) (A : Set Y) : Set (Subgroup Y) :=
  {L | L ∈ Λ ∧ L ≤ Subgroup.centralizer A}

@[expose] def centralizingLayer (Λ : Set (Subgroup Y)) (A : Set Y) : Subgroup Y :=
  ⨆ L ∈ centralizingMembers Λ A, L

@[expose] def LocalOddCentral (Λ : Set (Subgroup Y)) (A : Set Y) : Prop :=
  classicalInvolutionOddCore ↥(centralizingLayer Λ A) ≤
    Subgroup.center ↥(centralizingLayer Λ A)

end Class

section LieSystem

variable (p f : ℕ) [Fact p.Prime]

structure LieSystemData (X : Type) [Group X] (Φ : Set (Subgroup X)) where
  card : ℕ
  tag : Fin card → CFSG.Assembly.LowTwoRank.StatedLieTag
  rank : Fin card → ℕ
  exp : Fin card → ℕ
  hom : ∀ i, (modelUniv (tag i) (rank i) p (exp i) Fact.out).K →* X
  isFundTag : ∀ i, IsFundTag (tag i)
  admissible : ∀ i, CFSG.Assembly.LowTwoRank.StatedLieAdmissible (tag i) (rank i) p (exp i)
  exp_eq : ∀ i, exp i = f ∨ (tag i = .trialityD4 ∧ 3 * exp i = f)
  ker_le_center : ∀ i, (hom i).ker ≤ Subgroup.center _
  commute : ∀ i j, i ≠ j → ∀ x y, hom i x * hom j y = hom j y * hom i x
  generate : ⨆ i, (hom i).range = ⊤
  fundamental : ∀ L ∈ Φ, ∃ i,
    ∃ R ∈ fundamentalSubgroups (tag i) (modelUniv (tag i) (rank i) p (exp i) Fact.out).D,
      L = R.map (hom i)
  meets : ∀ i,
    ∃ R ∈ fundamentalSubgroups (tag i) (modelUniv (tag i) (rank i) p (exp i) Fact.out).D,
      R.map (hom i) ∈ Φ

@[expose] def LieSystem (X : Type) [Group X] (Φ : Set (Subgroup X)) : Prop :=
  Nonempty (LieSystemData p f X Φ)

theorem LieSystem.of_empty {X : Type} [Group X] [Subsingleton X] {Φ : Set (Subgroup X)}
    (hΦ : Φ = ∅) : LieSystem p f X Φ :=
  ⟨{ card := 0
     tag := fun i => i.elim0
     rank := fun i => i.elim0
     exp := fun i => i.elim0
     hom := fun i => i.elim0
     isFundTag := fun i => i.elim0
     admissible := fun i => i.elim0
     exp_eq := fun i => i.elim0
     ker_le_center := fun i => i.elim0
     commute := fun i => i.elim0
     generate := by
       rw [eq_top_iff]
       intro x _
       rw [Subsingleton.elim x 1]
       exact Subgroup.one_mem _
     fundamental := by simp [hΦ]
     meets := fun i => i.elim0 }⟩

variable {Y : Type} [Group Y]

@[expose] def oddQuotientFamily (Λ : Set (Subgroup Y)) :
    Set (Subgroup (Y ⧸ classicalInvolutionOddCore Y)) :=
  Subgroup.map (QuotientGroup.mk' (classicalInvolutionOddCore Y)) '' Λ

@[expose] def LieSystemMod (Λ : Set (Subgroup Y)) : Prop :=
  LieSystem p f (Y ⧸ classicalInvolutionOddCore Y) (oddQuotientFamily Λ)

@[expose] def LocalLieSystems (Λ : Set (Subgroup Y)) : Prop :=
  ∀ A : Set Y, ¬ A ⊆ Subgroup.center Y →
    LieSystemMod p f (restrictFamily (centralizingMembers Λ A) (centralizingLayer Λ A))

end LieSystem

section Components

variable {p f : ℕ} [Fact p.Prime] {X : Type} [Group X] {Φ : Set (Subgroup X)}

namespace LieSystemData

variable (D : LieSystemData p f X Φ)

noncomputable def comp (i : Fin D.card) : Subgroup X := (D.hom i).range

theorem comp_commute {i j : Fin D.card} (h : i ≠ j) : Commutes (D.comp i) (D.comp j) := by
  rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
  exact D.commute i j h a b

theorem iSup_comp : ⨆ i, D.comp i = ⊤ := D.generate

theorem comp_inf_le_center {i j : Fin D.card} (h : i ≠ j) :
    D.comp i ⊓ D.comp j ≤ Subgroup.center X := by
  rintro x ⟨hxi, hxj⟩
  have key : ∀ k, D.comp k ≤ Subgroup.centralizer ({x} : Set X) := by
    intro k y hy
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    by_cases hki : k = i
    · subst hki
      exact D.comp_commute h y hy x hxj
    · exact D.comp_commute hki y hy x hxi
  rw [Subgroup.mem_center_iff]
  intro g
  have hg : g ∈ (⨆ k, D.comp k : Subgroup X) := by rw [D.iSup_comp]; trivial
  exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp ((iSup_le key) hg)

theorem comp_normal (i : Fin D.card) : (D.comp i).Normal := by
  have key : ∀ g ∈ (⨆ k, D.comp k : Subgroup X), ∀ n ∈ D.comp i, g * n * g⁻¹ ∈ D.comp i := by
    intro g hg
    induction hg using Subgroup.iSup_induction' with
    | hp k y hy =>
      intro n hn
      by_cases hki : k = i
      · subst hki
        exact (D.comp k).mul_mem ((D.comp k).mul_mem hy hn) ((D.comp k).inv_mem hy)
      · have := D.comp_commute hki y hy n hn
        rw [this, mul_assoc, mul_inv_cancel, mul_one]
        exact hn
    | h1 => intro n hn; simpa using hn
    | hmul x y _ _ hx hy =>
      intro n hn
      have e : x * y * n * (x * y)⁻¹ = x * (y * n * y⁻¹) * x⁻¹ := by group
      rw [e]
      exact hx _ (hy n hn)
  refine ⟨fun n hn g => key g ?_ n hn⟩
  rw [D.iSup_comp]
  trivial

theorem exists_comp_of_mem {L : Subgroup X} (hL : L ∈ Φ) : ∃ i, L ≤ D.comp i := by
  obtain ⟨i, R, -, rfl⟩ := D.fundamental L hL
  exact ⟨i, Subgroup.map_le_range _ _⟩

theorem map_mem_of_single_class (hΦ : ConjInvariant Φ) (i : Fin D.card)
    (hsingle : FundamentalSingleClass (D.tag i)
      (modelUniv (D.tag i) (D.rank i) p (D.exp i) Fact.out).D)
    {R : Subgroup (modelUniv (D.tag i) (D.rank i) p (D.exp i) Fact.out).K}
    (hR : R ∈ fundamentalSubgroups (D.tag i)
      (modelUniv (D.tag i) (D.rank i) p (D.exp i) Fact.out).D) :
    R.map (D.hom i) ∈ Φ := by
  obtain ⟨R₀, hR₀, hmem⟩ := D.meets i
  obtain ⟨g, rfl⟩ := hsingle R₀ hR₀ R hR
  have := hΦ (D.hom i g) _ hmem
  rwa [conjSub_map] at this

end LieSystemData

variable {X' : Type} [Group X']

noncomputable def LieSystemData.congr (e : X ≃* X') (D : LieSystemData p f X Φ) :
    LieSystemData p f X' (Subgroup.map e.toMonoidHom '' Φ) where
  card := D.card
  tag := D.tag
  rank := D.rank
  exp := D.exp
  hom i := e.toMonoidHom.comp (D.hom i)
  isFundTag := D.isFundTag
  admissible := D.admissible
  exp_eq := D.exp_eq
  ker_le_center i := by
    intro x hx
    have h1 : D.hom i x = 1 := by
      have h2 : e (D.hom i x) = 1 := hx
      simpa using h2
    exact D.ker_le_center i (by simpa using h1)
  commute i j h x y := by
    simp only [MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom, ← map_mul]
    rw [D.commute i j h x y]
  generate := by
    have h1 : ∀ i, (e.toMonoidHom.comp (D.hom i)).range = (D.hom i).range.map e.toMonoidHom :=
      fun i => MonoidHom.range_comp _ _
    simp only [h1]
    rw [← Subgroup.map_iSup, D.generate, Subgroup.map_top]
    exact MonoidHom.range_eq_top.mpr e.surjective
  fundamental := by
    rintro _ ⟨L, hL, rfl⟩
    obtain ⟨i, R, hR, rfl⟩ := D.fundamental L hL
    exact ⟨i, R, hR, Subgroup.map_map _ _ _⟩
  meets i := by
    obtain ⟨R, hR, hmem⟩ := D.meets i
    exact ⟨R, hR, ⟨_, hmem, Subgroup.map_map _ _ _⟩⟩

theorem LieSystem.congr (e : X ≃* X') (h : LieSystem p f X Φ) :
    LieSystem p f X' (Subgroup.map e.toMonoidHom '' Φ) :=
  h.map (LieSystemData.congr e)

variable {Y Y' : Type} [Group Y] [Group Y']

theorem LieSystemMod.congr (e : Y ≃* Y') {Λ : Set (Subgroup Y)} (h : LieSystemMod p f Λ) :
    LieSystemMod p f (Subgroup.map e.toMonoidHom '' Λ) := by
  have hO : (classicalInvolutionOddCore Y).map e.toMonoidHom = classicalInvolutionOddCore Y' :=
    CFSG.ComponentClassification.OddCore.equiv_invariant e
  let q : Y ⧸ classicalInvolutionOddCore Y ≃* Y' ⧸ classicalInvolutionOddCore Y' :=
    QuotientGroup.congr _ _ e hO
  have key : oddQuotientFamily (Subgroup.map e.toMonoidHom '' Λ) =
      Subgroup.map q.toMonoidHom '' oddQuotientFamily Λ := by
    ext L'
    simp only [oddQuotientFamily, Set.mem_image]
    constructor
    · rintro ⟨_, ⟨L, hL, rfl⟩, rfl⟩
      refine ⟨_, ⟨L, hL, rfl⟩, ?_⟩
      rw [Subgroup.map_map, Subgroup.map_map]
      congr 1
    · rintro ⟨_, ⟨L, hL, rfl⟩, rfl⟩
      refine ⟨_, ⟨L, hL, rfl⟩, ?_⟩
      rw [Subgroup.map_map, Subgroup.map_map]
      congr 1
  rw [LieSystemMod, key]
  exact LieSystem.congr q h

theorem conjInvariant_oddQuotientFamily {Λ : Set (Subgroup Y)} (h : ConjInvariant Λ) :
    ConjInvariant (oddQuotientFamily Λ) := by
  rintro n _ ⟨L, hL, rfl⟩
  obtain ⟨y, rfl⟩ := QuotientGroup.mk'_surjective _ n
  exact ⟨conjSub y L, h y L hL, (conjSub_map (QuotientGroup.mk' _) y L).symm⟩

end Components

section Induction

variable (p f : ℕ) [Fact p.Prime]

@[expose] def CITInductiveU : Prop :=
  p ≠ 2 → 5 ≤ p ^ f → ∀ (Y : Type) [Group Y] [Finite Y] (Λ : Set (Subgroup Y)),
    InClass p f Λ → LieSystemMod p f Λ

@[expose] def CITBelowU (n : ℕ) : Prop :=
  ∀ (Y : Type) [Group Y] [Finite Y], Nat.card Y < n →
    ∀ Λ : Set (Subgroup Y), InClass p f Λ → LieSystemMod p f Λ

theorem CITBelowU.mono {m n : ℕ} (h : m ≤ n) (hn : CITBelowU p f n) : CITBelowU p f m :=
  fun Y _ _ hY Λ hΛ => hn Y (lt_of_lt_of_le hY h) Λ hΛ

@[expose] def CITStepU (n : ℕ) : Prop :=
  p ≠ 2 → 5 ≤ p ^ f → CITBelowU p f n → ∀ (Y : Type) [Group Y] [Finite Y], Nat.card Y = n →
    ∀ Λ : Set (Subgroup Y), InClass p f Λ → LieSystemMod p f Λ

theorem citInductiveU_of_step (h : ∀ n, CITStepU p f n) : CITInductiveU p f := by
  intro hp hq
  have key : ∀ n, ∀ (Y : Type) [Group Y] [Finite Y], Nat.card Y = n →
      ∀ Λ : Set (Subgroup Y), InClass p f Λ → LieSystemMod p f Λ := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro Y _ _ hY Λ hΛ
      exact h n hp hq (fun Y' _ _ hlt Λ' hΛ' => ih _ hlt Y' rfl Λ' hΛ') Y hY Λ hΛ
  intro Y _ _ Λ hΛ
  exact key _ Y rfl Λ hΛ

end Induction

end CFSG.ClassicalInvolution.Generic
