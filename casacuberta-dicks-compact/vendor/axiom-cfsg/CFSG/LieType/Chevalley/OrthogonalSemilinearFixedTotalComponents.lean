/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/OrthogonalSemilinearFixedTotalComponents.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.KCoreOpen
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.FixedCentralProductDescent
public import CFSG.GroupTheory.LocalCores.PrimeSetCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedOrbitParametrization
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.KernelComponentRoots
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OddToralInvolutionComponents
public import CFSG.LieType.Chevalley.OddToralInvolutionFixedComponents
public import CFSG.LieType.Chevalley.OrthogonalFoldedWeyl
public import CFSG.LieType.Chevalley.OrthogonalSemilinearFixedCells
public import CFSG.LieType.Chevalley.OrthogonalSemilinearFixedRootData
public import CFSG.LieType.Chevalley.OrthogonalSemilinearFixedRootQuasisimple
public import CFSG.LieType.Chevalley.OrthogonalUnionBruhat
public import CFSG.LieType.Chevalley.ParabolicRadicalLevi
public import CFSG.LieType.Chevalley.RootCharacterKernelProduct
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SignKernelSimpleWeyl
public import CFSG.LieType.Chevalley.SignKernelStabilizer
public import CFSG.LieType.Chevalley.ToralCentralizerQuotient
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBFixedCentralQuotientComponents
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearNative
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBPrimeJoinJoins
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.LBalancePrimeCore
public import CFSG.LocalAnalysis.ComponentClassification.LocalComponents
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.Open.Defs
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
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
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Subring.Basic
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
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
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
public import Mathlib.GroupTheory.Perm.Cycle.Basic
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
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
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
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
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

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint.Chevalley CFSG.LieType.Steinberg.Adjoint
open CFSG.ComponentClassification.CatalogueBFixedCentralQuotient
open scoped commutatorElement Pointwise

section Descent

variable {G : Type*} [Group G] {ι : Type*}

theorem iSup_subgroupOf_iSup_eq_top (H : ι → Subgroup G) :
    ⨆ i, (H i).subgroupOf (⨆ j, H j) = ⊤ := by
  refine eq_top_iff.2 ?_
  rintro ⟨x, hx⟩ -
  induction hx using Subgroup.iSup_induction' with
  | hp i y hy => exact Subgroup.mem_iSup_of_mem i (Subgroup.mem_subgroupOf.2 hy)
  | h1 => exact one_mem _
  | hmul y z hy hz ihy ihz => exact mul_mem ihy ihz

theorem commutatorElement_mem_iSup_fixed [Finite ι] (F : MulAut G) (H : ι → Subgroup G)
    (hcomm : Pairwise fun i j => ∀ x y : G, x ∈ H i → y ∈ H j → Commute x y)
    (hF : ∀ i, (H i).map F.toMonoidHom = H i) {r r' : G} (hr : r ∈ ⨆ i, H i)
    (hr' : r' ∈ ⨆ i, H i) (hFr : F r = r) (hFr' : F r' = r') :
    ⁅r, r'⁆ ∈ ⨆ i, (H i ⊓ F.toMonoidHom.eqLocus (MonoidHom.id G)) := by
  have := Fintype.ofFinite ι
  set T := ⨆ i, H i with hT
  have hHT : ∀ i, H i ≤ T := le_iSup H
  have hFT : ∀ x ∈ T, F x ∈ T := by
    intro x hx
    have h1 : F x ∈ T.map F.toMonoidHom := Subgroup.mem_map_of_mem _ hx
    rwa [hT, Subgroup.map_iSup, iSup_congr hF] at h1
  have hFT' : ∀ x ∈ T, F.symm x ∈ T := by
    intro x hx
    rw [hT, ← iSup_congr hF, ← Subgroup.map_iSup] at hx
    obtain ⟨y, hy, rfl⟩ := hx
    simpa using hy
  let FT : MulAut T :=
    { toFun := fun x => ⟨F x, hFT x x.2⟩
      invFun := fun x => ⟨F.symm x, hFT' x x.2⟩
      left_inv := fun x => Subtype.ext (F.symm_apply_apply x)
      right_inv := fun x => Subtype.ext (F.apply_symm_apply x)
      map_mul' := fun x y => Subtype.ext (map_mul F (x : G) y) }
  let H' : ι → Subgroup T := fun i => (H i).subgroupOf T
  have hcomm' : Pairwise fun i j => ∀ x y : T, x ∈ H' i → y ∈ H' j → Commute x y :=
    fun i j hij x y hx hy => Subtype.ext (hcomm hij x y hx hy).eq
  have hgen' : ⨆ i, H' i = ⊤ := iSup_subgroupOf_iSup_eq_top H
  have hF' : ∀ i, (H' i).map FT.toMonoidHom = H' ((1 : Equiv.Perm ι) i) := by
    intro i
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      show F (y : G) ∈ H i
      rw [← hF i]
      exact Subgroup.mem_map_of_mem _ hy
    · intro hx
      have hx' : (x : G) ∈ (H i).map F.toMonoidHom := by
        rw [hF i]
        exact hx
      obtain ⟨z, hz, hzx⟩ := hx'
      exact ⟨⟨z, hHT i hz⟩, hz, Subtype.ext hzx⟩
  obtain ⟨happ, -, -, hcommU, -⟩ := CFSG.GroupTheory.fixed_central_product_abelian_descent H'
    hcomm' hgen' FT 1 hF'
  have hrT : (⟨r, hr⟩ : T) ∈ FT.toMonoidHom.eqLocus (MonoidHom.id T) := Subtype.ext hFr
  have hr'T : (⟨r', hr'⟩ : T) ∈ FT.toMonoidHom.eqLocus (MonoidHom.id T) := Subtype.ext hFr'
  obtain ⟨t, ht, hμt⟩ := hcommU (Subgroup.commutator_mem_commutator hrT hr'T)
  have e : ⁅r, r'⁆ = ((Subgroup.noncommPiCoprod hcomm' t : T) : G) := by
    rw [hμt]
    rfl
  rw [e]
  have hti : ∀ i, (((t i : T)) : G) ∈ H i ⊓ F.toMonoidHom.eqLocus (MonoidHom.id G) := by
    intro i
    refine ⟨(t i).2, ?_⟩
    have h1 := happ t i
    have h2 : CFSG.GroupTheory.centralProductAut H' FT 1 hF' t = t := ht
    rw [h2] at h1
    have h3 := congrArg Subtype.val h1
    exact h3.symm
  have hmem : Subgroup.noncommPiCoprod hcomm' t ∈
      (⨆ i, (H i ⊓ F.toMonoidHom.eqLocus (MonoidHom.id G))).comap T.subtype := by
    rw [Subgroup.noncommPiCoprod_apply]
    exact Subgroup.noncommProd_mem _ _ fun i _ =>
      Subgroup.mem_iSup_of_mem (ι := ι) i (hti i)
  exact hmem

theorem commutatorElement_mem_of_le_normalizer {H N : Subgroup G}
    (hHN : H ≤ Subgroup.normalizer (N : Set G)) (hH : ∀ x ∈ H, ∀ y ∈ H, x * y = y * x)
    {a b : G} (ha : a ∈ H ⊔ N) (hb : b ∈ H ⊔ N) : ⁅a, b⁆ ∈ N := by
  have hmul : ((H ⊔ N : Subgroup G) : Set G) = (H : Set G) * (N : Set G) :=
    Subgroup.coe_mul_of_left_le_normalizer_right H N hHN
  have ha' : a ∈ (H : Set G) * (N : Set G) := by rw [← hmul]; exact ha
  have hb' : b ∈ (H : Set G) * (N : Set G) := by rw [← hmul]; exact hb
  obtain ⟨h, hh, s, hs, rfl⟩ := ha'
  obtain ⟨h', hh', s', hs', rfl⟩ := hb'
  have hconj : ∀ g ∈ H, ∀ x ∈ N, g * x * g⁻¹ ∈ N := fun g hg x hx =>
    (Subgroup.mem_normalizer_iff.1 (hHN hg) x).1 hx
  have e : ⁅h * s, h' * s'⁆ = (h * s * h⁻¹) * ((h * h') * (s' * s⁻¹) * (h' * h)⁻¹) *
      (h' * s'⁻¹ * h'⁻¹) := by
    rw [commutatorElement_def]
    group
  rw [e, ← hH h hh h' hh']
  exact mul_mem (mul_mem (hconj h hh s hs) (hconj _ (mul_mem hh hh') _
    (mul_mem hs' (inv_mem hs)))) (hconj h' hh' _ (inv_mem hs'))

theorem normal_isSolvable_subgroupOf {A B : Subgroup G}
    (hconj : ∀ x ∈ B, ∀ a ∈ A, x * a * x⁻¹ ∈ A) (hcomm : ∀ x ∈ B, ∀ y ∈ B, ⁅x, y⁆ ∈ A) :
    ∃ _ : (A.subgroupOf B).Normal, Group.IsSolvable (B ⧸ A.subgroupOf B) := by
  have hN : (A.subgroupOf B).Normal :=
    ⟨fun n hn g => Subgroup.mem_subgroupOf.2 (hconj g g.2 n (Subgroup.mem_subgroupOf.1 hn))⟩
  refine ⟨hN, Group.isSolvable_of_comm fun x y => ?_⟩
  obtain ⟨x, rfl⟩ := QuotientGroup.mk_surjective x
  obtain ⟨y, rfl⟩ := QuotientGroup.mk_surjective y
  rw [← QuotientGroup.mk_mul, ← QuotientGroup.mk_mul, QuotientGroup.eq, Subgroup.mem_subgroupOf]
  have e : (((x * y)⁻¹ * (y * x) : B) : G) = ⁅((y⁻¹ : B) : G), ((x⁻¹ : B) : G)⁆ := by
    rw [commutatorElement_def]
    push_cast
    group
  rw [e]
  exact hcomm _ (y⁻¹).2 _ (x⁻¹).2

end Descent

section RootGroups

variable {τ : Tag} {K : Type} [Field K] {M : Type*} [CommGroup M]
  {χ : Multiplicative (Fin τ.rank → ℤ) →* M}

theorem unionRootSpan_le_centralizer_of_disjoint
    {J₁ J₂ : Set (KernelComponent χ)}
    (h : Disjoint J₁ J₂) :
    unionRootSpan K χ J₁ ≤ Subgroup.centralizer (unionRootSpan K χ J₂ : Set (ModGL τ K)) := by
  refine iSup₂_le fun α ⟨hα, hαJ⟩ => ?_
  rw [Subgroup.le_centralizer_iff]
  refine iSup₂_le fun β ⟨hβ, hβJ⟩ => ?_
  intro y hy
  rw [Subgroup.mem_centralizer_iff]
  intro x hx
  have hne : (⟦⟨α, hα⟩⟧ : KernelComponent χ) ≠ ⟦⟨β, hβ⟩⟧ := fun e =>
    Set.disjoint_left.1 h hαJ (by rw [e]; exact hβJ)
  exact (commute_of_mk_ne hne K x hx y hy).eq

end RootGroups

namespace OrthogonalSemilinearFixedRootDatum

variable
    {τ : Tag} {p₀ : ℕ} [Fact p₀.Prime] {k : Type} [Field k] [CharP k p₀] [IsAlgClosed k]
  (D : OrthogonalSemilinearFixedRootDatum τ p₀ k)

@[expose] def classOrbit
    (i₀ : KernelComponent D.χ) : Set (KernelComponent D.χ) :=
  {i | ∃ m : ℕ, ∃ α ∈ componentRoots D.χ i₀, ∃ β ∈ componentRoots D.χ i,
    (D.θ ^ m) (toReal α) = toReal β}

theorem self_mem_classOrbit
    (i : KernelComponent D.χ) : i ∈ D.classOrbit i := by
  obtain ⟨a, rfl⟩ := Quotient.exists_rep i
  exact ⟨0, a, ⟨a.2, rfl⟩, a, ⟨a.2, rfl⟩, by rw [pow_zero, Module.End.one_apply]⟩

theorem classOrbit_subset_of_mem
    {i₀ c : KernelComponent D.χ} (hc : c ∈ D.classOrbit i₀) :
    D.classOrbit c ⊆ D.classOrbit i₀ := by
  rintro d ⟨m', γ, ⟨hγK, hγc⟩, δ, ⟨hδK, hδd⟩, hm'⟩
  obtain ⟨m, α, hα, β, ⟨hβK, hβc⟩, hm⟩ := hc
  have hspec := D.thetaPowVec_spec hβK m'
  have hcls := D.mk_eq_of_pow (a := ⟨β, hβK⟩) (b := ⟨γ, hγK⟩) (hβc.trans hγc.symm) m'
    (a' := ⟨_, hspec.2.2⟩) (b' := ⟨δ, hδK⟩) hspec.1.symm hm'
  refine ⟨m' + m, α, hα, _, ⟨hspec.2.2, hcls.trans hδd⟩, ?_⟩
  rw [pow_add, Module.End.mul_apply, hm, hspec.1]

theorem mem_classOrbit_symm
    {i₀ c : KernelComponent D.χ} (hc : c ∈ D.classOrbit i₀) :
    i₀ ∈ D.classOrbit c := by
  obtain ⟨n, hn, hper⟩ := D.exists_pow_eq_on_kernelRoots
  obtain ⟨m, α, hα, β, hβ, hm⟩ := hc
  refine ⟨(n - 1) * m, β, hβ, α, hα, ?_⟩
  have e : (n - 1) * m + m = n * m := by
    rw [← Nat.succ_mul, Nat.succ_eq_add_one, Nat.sub_add_cancel hn]
  rw [← hm, ← Module.End.mul_apply, ← pow_add, e, pow_mul, Module.End.pow_apply]
  exact Function.iterate_fixed (hper α hα.1) m

theorem classOrbit_eq_of_mem
    {i₀ c : KernelComponent D.χ} (hc : c ∈ D.classOrbit i₀) :
    D.classOrbit c = D.classOrbit i₀ :=
  (D.classOrbit_subset_of_mem hc).antisymm
    (D.classOrbit_subset_of_mem (D.mem_classOrbit_symm hc))

theorem disjoint_of_ne
    {J₁ J₂ : Set.range D.classOrbit} (h : J₁ ≠ J₂) :
    Disjoint (J₁ : Set (KernelComponent D.χ)) J₂ := by
  obtain ⟨_, i₁, rfl⟩ := J₁
  obtain ⟨_, i₂, rfl⟩ := J₂
  refine Set.disjoint_left.2 fun c h₁ h₂ => h (Subtype.ext ?_)
  exact (D.classOrbit_eq_of_mem h₁).symm.trans (D.classOrbit_eq_of_mem h₂)

theorem finite_orbitIndex
    : Finite (Set.range D.classOrbit) := by
  have := D.finite_kernelComponent
  infer_instance

@[expose] def withOrbit
    (J' : Set.range D.classOrbit) :
    OrthogonalSemilinearFixedRootDatum τ p₀ k :=
  { D with
    J := J'
    isThetaOrbit := by
      obtain ⟨i₀, h⟩ := J'.2
      exact ⟨i₀, h.symm⟩ }

@[expose] def kernelSpan :
    Subgroup (ModGL τ k) :=
  rootSpan τ k (kernelRoots D.χ)

@[expose] def torusKernelSpan
    : Subgroup (ModGL τ k) :=
  torusGroup τ k ⊔ D.kernelSpan

@[expose] def totalFixedGroup :
    Subgroup (adjointGroup τ k) :=
  D.torusKernelSpan.subgroupOf (adjointGroup τ k) ⊓ D.F.toMonoidHom.eqLocus (MonoidHom.id _)

@[expose] def kernelFixedGroup :
    Subgroup (adjointGroup τ k) :=
  D.kernelSpan.subgroupOf (adjointGroup τ k) ⊓ D.F.toMonoidHom.eqLocus (MonoidHom.id _)

@[expose] def orbitFixedJoin :
    Subgroup (adjointGroup τ k) :=
  ⨆ J' : Set.range D.classOrbit, (D.withOrbit J').fixedGroup

theorem mem_totalFixedGroup
    {x : adjointGroup τ k} :
    x ∈ D.totalFixedGroup ↔ (x : ModGL τ k) ∈ D.torusKernelSpan ∧ D.F x = x := by
  rw [totalFixedGroup, Subgroup.mem_inf, Subgroup.mem_subgroupOf]
  rfl

theorem mem_kernelFixedGroup
    {x : adjointGroup τ k} :
    x ∈ D.kernelFixedGroup ↔ (x : ModGL τ k) ∈ D.kernelSpan ∧ D.F x = x := by
  rw [kernelFixedGroup, Subgroup.mem_inf, Subgroup.mem_subgroupOf]
  rfl

theorem kernelFixedGroup_le_totalFixedGroup
    : D.kernelFixedGroup ≤ D.totalFixedGroup :=
  fun _ hx => D.mem_totalFixedGroup.2 ⟨Subgroup.mem_sup_right (D.mem_kernelFixedGroup.1 hx).1,
    (D.mem_kernelFixedGroup.1 hx).2⟩

theorem torusKernelSpan_le_normalizer :
    D.torusKernelSpan ≤ Subgroup.normalizer (D.kernelSpan : Set (ModGL τ k)) :=
  sup_le (torusGroup_le_normalizer_rootSpan fun _ hα => hα.1) Subgroup.le_normalizer

theorem conj_mem_kernelFixedGroup
    {x r : adjointGroup τ k} (hx : x ∈ D.totalFixedGroup)
    (hr : r ∈ D.kernelFixedGroup) : x * r * x⁻¹ ∈ D.kernelFixedGroup := by
  obtain ⟨hxM, hxF⟩ := D.mem_totalFixedGroup.1 hx
  obtain ⟨hrS, hrF⟩ := D.mem_kernelFixedGroup.1 hr
  refine D.mem_kernelFixedGroup.2 ⟨?_, by rw [map_mul, map_mul, map_inv, hxF, hrF]⟩
  exact (Subgroup.mem_normalizer_iff.1 (D.torusKernelSpan_le_normalizer hxM) _).1 hrS

theorem commutatorElement_mem_kernelFixedGroup
    {x y : adjointGroup τ k}
    (hx : x ∈ D.totalFixedGroup) (hy : y ∈ D.totalFixedGroup) :
    ⁅x, y⁆ ∈ D.kernelFixedGroup := by
  obtain ⟨hxM, hxF⟩ := D.mem_totalFixedGroup.1 hx
  obtain ⟨hyM, hyF⟩ := D.mem_totalFixedGroup.1 hy
  refine D.mem_kernelFixedGroup.2 ⟨?_, by
    rw [commutatorElement_def, map_mul, map_mul, map_mul, map_inv, map_inv, hxF, hyF]⟩
  have h := commutatorElement_mem_of_le_normalizer (N := D.kernelSpan)
    (torusGroup_le_normalizer_rootSpan fun _ hα => hα.1)
    (fun _ ha _ hb => mul_comm_of_mem_diagonalGroup (torusGroup_le_diagonalGroup ha)
      (torusGroup_le_diagonalGroup hb)) hxM hyM
  have e : ((⁅x, y⁆ : adjointGroup τ k) : ModGL τ k) = ⁅(x : ModGL τ k), (y : ModGL τ k)⁆ := by
    rw [commutatorElement_def, commutatorElement_def]
    push_cast
    rfl
  rw [e]
  exact h

theorem rootSpanJ_withOrbit_le_kernelSpan
    (J' : Set.range D.classOrbit) :
    (D.withOrbit J').rootSpanJ ≤ D.kernelSpan :=
  rootSpan_mono fun _ hα => hα.1

theorem iSup_rootSpanJ_withOrbit :
    ⨆ J' : Set.range D.classOrbit, (D.withOrbit J').rootSpanJ = D.kernelSpan := by
  refine le_antisymm (iSup_le D.rootSpanJ_withOrbit_le_kernelSpan) (iSup₂_le fun α hα => ?_)
  let J' : Set.range D.classOrbit := ⟨D.classOrbit ⟦⟨α, hα⟩⟧, ⟦⟨α, hα⟩⟧, rfl⟩
  exact (rootSubgroup_le_unionRootSpan (K := k) (J := (J' : Set (KernelComponent D.χ)))
    ⟨hα, D.self_mem_classOrbit _⟩).trans
      (le_iSup (fun J' : Set.range D.classOrbit => (D.withOrbit J').rootSpanJ) J')

theorem commute_of_ne
    {J₁ J₂ : Set.range D.classOrbit} (h : J₁ ≠ J₂) {x y : ModGL τ k}
    (hx : x ∈ (D.withOrbit J₁).rootSpanJ) (hy : y ∈ (D.withOrbit J₂).rootSpanJ) :
    Commute x y :=
  (Subgroup.mem_centralizer_iff.1
    (unionRootSpan_le_centralizer_of_disjoint (D.disjoint_of_ne h) hx) y hy).symm

theorem kernelSpan_le_normalizer
    (J' : Set.range D.classOrbit) :
    D.kernelSpan ≤ Subgroup.normalizer ((D.withOrbit J').rootSpanJ : Set (ModGL τ k)) := by
  rw [← D.iSup_rootSpanJ_withOrbit]
  refine iSup_le fun J'' => ?_
  by_cases h : J'' = J'
  · rw [h]
    exact Subgroup.le_normalizer
  · exact (unionRootSpan_le_centralizer_of_disjoint (D.disjoint_of_ne h)).trans
      (Subgroup.centralizer_le_normalizer _)

theorem conj_mem_fixedGroup_withOrbit
    {J' : Set.range D.classOrbit} {r x : adjointGroup τ k}
    (hr : r ∈ D.kernelFixedGroup) (hx : x ∈ (D.withOrbit J').fixedGroup) :
    r * x * r⁻¹ ∈ (D.withOrbit J').fixedGroup := by
  obtain ⟨hrS, hrF⟩ := D.mem_kernelFixedGroup.1 hr
  obtain ⟨hxS, hxF⟩ := (D.withOrbit J').mem_fixedGroup.1 hx
  change D.F x = x at hxF
  refine (D.withOrbit J').mem_fixedGroup.2 ⟨?_, ?_⟩
  · exact (Subgroup.mem_normalizer_iff.1 (D.kernelSpan_le_normalizer J' hrS) _).1 hxS
  · change D.F (r * x * r⁻¹) = r * x * r⁻¹
    rw [map_mul, map_mul, map_inv, hrF, hxF]

theorem fixedGroup_withOrbit_le_kernelFixedGroup
    (J' : Set.range D.classOrbit) :
    (D.withOrbit J').fixedGroup ≤ D.kernelFixedGroup := fun _ hx =>
  D.mem_kernelFixedGroup.2 ⟨D.rootSpanJ_withOrbit_le_kernelSpan J'
    ((D.withOrbit J').mem_fixedGroup.1 hx).1, ((D.withOrbit J').mem_fixedGroup.1 hx).2⟩

theorem fixedGroup_withOrbit_le_orbitFixedJoin
    (J' : Set.range D.classOrbit) :
    (D.withOrbit J').fixedGroup ≤ D.orbitFixedJoin :=
  le_iSup (fun J' : Set.range D.classOrbit => (D.withOrbit J').fixedGroup) J'

theorem orbitFixedJoin_le_kernelFixedGroup
    : D.orbitFixedJoin ≤ D.kernelFixedGroup :=
  iSup_le D.fixedGroup_withOrbit_le_kernelFixedGroup

theorem conj_mem_orbitFixedJoin
    {r u : adjointGroup τ k} (hr : r ∈ D.kernelFixedGroup)
    (hu : u ∈ D.orbitFixedJoin) : r * u * r⁻¹ ∈ D.orbitFixedJoin := by
  unfold orbitFixedJoin at hu ⊢
  induction hu using Subgroup.iSup_induction' with
  | hp J' x hx => exact Subgroup.mem_iSup_of_mem J' (D.conj_mem_fixedGroup_withOrbit hr hx)
  | h1 => simp
  | hmul x y _ _ hx hy =>
    have e : r * (x * y) * r⁻¹ = (r * x * r⁻¹) * (r * y * r⁻¹) := by group
    rw [e]
    exact mul_mem hx hy

theorem commutatorElement_mem_orbitFixedJoin
    {r r' : adjointGroup τ k}
    (hr : r ∈ D.kernelFixedGroup) (hr' : r' ∈ D.kernelFixedGroup) :
    ⁅r, r'⁆ ∈ D.orbitFixedJoin := by
  have := D.finite_orbitIndex
  have hmem : ∀ x : adjointGroup τ k, (x : ModGL τ k) ∈ D.kernelSpan →
      x ∈ ⨆ J' : Set.range D.classOrbit,
        (D.withOrbit J').rootSpanJ.subgroupOf (adjointGroup τ k) := by
    intro x hx
    have h1 : (⨆ J' : Set.range D.classOrbit,
        (D.withOrbit J').rootSpanJ.subgroupOf (adjointGroup τ k)).map
          (adjointGroup τ k).subtype = D.kernelSpan := by
      rw [Subgroup.map_iSup, ← D.iSup_rootSpanJ_withOrbit]
      refine iSup_congr fun J' => ?_
      rw [Subgroup.subgroupOf_map_subtype]
      exact inf_of_le_left unionRootSpan_le_adjointGroup
    rw [← h1] at hx
    obtain ⟨y, hy, hyx⟩ := hx
    rwa [← Subtype.ext hyx]
  exact commutatorElement_mem_iSup_fixed D.F
    (fun J' => (D.withOrbit J').rootSpanJ.subgroupOf (adjointGroup τ k))
    (fun J₁ J₂ h x y hx hy => Subtype.ext (D.commute_of_ne h hx hy).eq)
    (fun J' => (D.withOrbit J').map_rootSpanJ) (hmem r (D.mem_kernelFixedGroup.1 hr).1)
    (hmem r' (D.mem_kernelFixedGroup.1 hr').1) (D.mem_kernelFixedGroup.1 hr).2
    (D.mem_kernelFixedGroup.1 hr').2

end OrthogonalSemilinearFixedRootDatum

open CFSG.ComponentClassification.CatalogueBPrimeJoin in
theorem orthogonal_semilinear_total_fixed_p_components
    {τ : Tag} {p₀ : ℕ} [Fact p₀.Prime]
    {k : Type} [Field k] [CharP k p₀] [IsAlgClosed k]
    (D : OrthogonalSemilinearFixedRootDatum τ p₀ k) (hX : Finite D.totalFixedGroup) :
    ∀ ℓ : ℕ, ℓ.Prime → ∀ L : Subgroup D.totalFixedGroup, CFSG.IsPComponent ℓ L →
      CFSG.IsQuasisimple L := by
  intro ℓ hℓ
  have : Fact ℓ.Prime := ⟨hℓ⟩
  have hRX := D.kernelFixedGroup_le_totalFixedGroup
  have hUR := D.orbitFixedJoin_le_kernelFixedGroup
  have hR : Finite D.kernelFixedGroup :=
    Finite.of_injective _ (Subgroup.inclusion_injective hRX)
  have hU : Finite D.orbitFixedJoin := Finite.of_injective _ (Subgroup.inclusion_injective hUR)
  have hqU : ∀ L : Subgroup D.orbitFixedJoin, CFSG.IsPComponent ℓ L →
      CFSG.IsQuasisimple L := by
    have := D.finite_orbitIndex
    let e := (Finite.equivFin (Set.range D.classOrbit)).symm
    refine p_component_quasisimplicity_subnormal_join ℓ hℓ _
      (fun j => (D.withOrbit (e j)).fixedGroup.subgroupOf D.orbitFixedJoin) (fun j => ?_) ?_
      (fun j => ?_)
    · have hN : ((D.withOrbit (e j)).fixedGroup.subgroupOf D.orbitFixedJoin).Normal :=
        ⟨fun n hn g => Subgroup.mem_subgroupOf.2
          (D.conj_mem_fixedGroup_withOrbit (hUR g.2) (Subgroup.mem_subgroupOf.1 hn))⟩
      exact hN.isSubnormal
    · rw [e.iSup_comp (g := fun J' => (D.withOrbit J').fixedGroup.subgroupOf D.orbitFixedJoin)]
      exact iSup_subgroupOf_iSup_eq_top _
    · exact OddToralFixed.pComponent_quasisimple_of_mulEquiv
        (Subgroup.subgroupOfEquivOfLe (D.fixedGroup_withOrbit_le_orbitFixedJoin (e j)))
        ((orthogonal_semilinear_fixed_root_quasisimplicity (D.withOrbit (e j))).2.2.2.2.2 ℓ hℓ)
  have hqR : ∀ L : Subgroup D.kernelFixedGroup, CFSG.IsPComponent ℓ L →
      CFSG.IsQuasisimple L := by
    obtain ⟨hN, hS⟩ := normal_isSolvable_subgroupOf (A := D.orbitFixedJoin)
      (B := D.kernelFixedGroup) (fun x hx a ha => D.conj_mem_orbitFixedJoin hx ha)
      (fun x hx y hy => D.commutatorElement_mem_orbitFixedJoin hx hy)
    exact pComponent_quasisimple_of_normal_solvable_quotient ℓ _
      (OddToralFixed.pComponent_quasisimple_of_mulEquiv (Subgroup.subgroupOfEquivOfLe hUR) hqU)
  obtain ⟨hN, hS⟩ := normal_isSolvable_subgroupOf (A := D.kernelFixedGroup)
    (B := D.totalFixedGroup) (fun x hx a ha => D.conj_mem_kernelFixedGroup hx ha)
    (fun x hx y hy => D.commutatorElement_mem_kernelFixedGroup hx hy)
  exact pComponent_quasisimple_of_normal_solvable_quotient ℓ _
    (OddToralFixed.pComponent_quasisimple_of_mulEquiv (Subgroup.subgroupOfEquivOfLe hRX) hqR)

end CFSG.LieType.Chevalley
