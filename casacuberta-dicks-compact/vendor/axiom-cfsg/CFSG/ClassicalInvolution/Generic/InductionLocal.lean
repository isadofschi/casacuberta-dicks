/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ClassicalInvolution/Generic/InductionLocal.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `Subsingleton` of the quotient proved directly (no instance in our Mathlib).
-- VENDOR: `Abelianization.commutator_subset_ker` → `commutator_le_ker` (Mathlib rename).
-- VENDOR: `Abelianization` → `Group.Abelianization` (Mathlib move).

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.ClassicalInvolution.Basic
public import CFSG.ClassicalInvolution.Generic.Base
public import CFSG.ClassicalInvolution.Generic.Frame
public import CFSG.ClassicalInvolution.Generic.Induction
public import CFSG.ClassicalInvolution.Generic.QuadraticNorm
public import CFSG.ClassicalInvolution.SL2Facts
public import CFSG.ClassicalInvolution.SubnormalClosure.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOneString
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LieType.Universal.Catalog
public import CFSG.LieType.Universal.SpecialLinearExtras
public import CFSG.LieType.Universal.Spin.Action
public import CFSG.LieType.Universal.Spin.Chevalley.Basic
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
public import CFSG.Open.ClassicalInvolutionTheoremMilestoneDefs
public import CFSG.Open.Defs
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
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

open CFSG.Open

variable (p f : ℕ) [Fact p.Prime] {G : Type} [Group G]

theorem IsClassicalMember.subgroupOf {L : Subgroup G} {z : G} (h : IsClassicalMember p f L z)
    {H : Subgroup G} (hLH : L ≤ H) :
    IsClassicalMember p f (L.subgroupOf H) (⟨z, hLH h.mem⟩ : H) := by
  have e : L.subgroupOf H ≃* L := Subgroup.subgroupOfEquivOfLe hLH
  refine ⟨?_, Subgroup.mem_subgroupOf.mpr h.mem, ?_, ?_, ?_⟩
  · rw [Subgroup.orderOf_mk]; exact h.orderOf_eq_two
  · have := h.perfect
    exact Group.IsPerfect.ofSurjective (f := e.symm.toMonoidHom) e.symm.surjective
  · have h1 : IsSubnormal L (Subgroup.centralizer ({z} : Set G) ⊓ H) := by
      have := isSubnormal_inf h.subnormal H
      rwa [inf_eq_left.mpr hLH] at this
    have h2 : (Subgroup.centralizer ({z} : Set G) ⊓ H).subgroupOf H =
        Subgroup.centralizer ({(⟨z, hLH h.mem⟩ : H)} : Set H) := by
      ext x
      simp only [Subgroup.mem_subgroupOf, Subgroup.mem_inf, Subgroup.mem_centralizer_iff,
        Set.mem_singleton_iff, forall_eq]
      exact ⟨fun hx => Subtype.ext hx.1, fun hx => ⟨congrArg Subtype.val hx, x.2⟩⟩
    rw [← h2]
    exact isSubnormal_subgroupOf h1 H
  · obtain ⟨e'⟩ := h.nonempty_equiv
    have hO : (classicalInvolutionOddCore (L.subgroupOf H)).map e.toMonoidHom =
        classicalInvolutionOddCore L :=
      CFSG.ComponentClassification.OddCore.equiv_invariant e
    exact ⟨(QuotientGroup.congr _ _ e hO).trans e'⟩

theorem subgroupOf_oddCore_le [Finite G] (L : Subgroup G) :
    (classicalInvolutionOddCore G).subgroupOf L ≤ classicalInvolutionOddCore L := by
  apply CFSG.ComponentClassification.OddCore.maximal
  · infer_instance
  · have hcard : Nat.card ((classicalInvolutionOddCore G).subgroupOf L) =
        Nat.card (classicalInvolutionOddCore G ⊓ L : Subgroup G) := by
      rw [← Subgroup.subgroupOf_map_subtype, Subgroup.card_subtype]
    rw [hcard]
    exact (CFSG.ComponentClassification.OddCore.odd_card G).of_dvd_nat
      (Subgroup.card_dvd_of_le inf_le_left)

theorem inf_oddCore_eq_bot [Finite G] {L : Subgroup G} (hL : classicalInvolutionOddCore L = ⊥) :
    L ⊓ classicalInvolutionOddCore G = ⊥ := by
  refine eq_bot_iff.mpr fun x hx => ?_
  have h : (⟨x, hx.1⟩ : L) ∈ classicalInvolutionOddCore L :=
    subgroupOf_oddCore_le L (Subgroup.mem_subgroupOf.mpr hx.2)
  rw [hL, Subgroup.mem_bot] at h
  exact Subgroup.mem_bot.mpr (congrArg Subtype.val h)

theorem commutes_of_commutes_oddQuotient {Y : Type} [Group Y]
    (hZ : classicalInvolutionOddCore Y ≤ Subgroup.center Y) {K L : Subgroup Y}
    (hK : Group.IsPerfect K)
    (hc : Commutes (K.map (QuotientGroup.mk' (classicalInvolutionOddCore Y)))
      (L.map (QuotientGroup.mk' (classicalInvolutionOddCore Y)))) : Commutes K L := by
  intro k hk l hl
  have hcen : ∀ x ∈ K, x * l * x⁻¹ * l⁻¹ ∈ Subgroup.center Y := by
    intro x hx
    apply hZ
    have h := hc (QuotientGroup.mk' _ x) ⟨x, hx, rfl⟩ (QuotientGroup.mk' _ l) ⟨l, hl, rfl⟩
    rw [← QuotientGroup.eq_one_iff (N := classicalInvolutionOddCore Y)]
    change QuotientGroup.mk' (classicalInvolutionOddCore Y) (x * l * x⁻¹ * l⁻¹) = 1
    simp only [map_mul, map_inv]
    rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul]
    exact h
  let φ : K →* Subgroup.center Y :=
    { toFun := fun x => ⟨x * l * x⁻¹ * l⁻¹, hcen x x.2⟩
      map_one' := by simp
      map_mul' := fun x y => by
        apply Subtype.ext
        have hy := Subgroup.mem_center_iff.mp (hcen y y.2)
        have hx := Subgroup.mem_center_iff.mp (hcen x x.2)
        have hyl : (y : Y) * l * (y : Y)⁻¹ = ((y : Y) * l * (y : Y)⁻¹ * l⁻¹) * l := by group
        calc (((x * y : K) : Y) * l * ((x * y : K) : Y)⁻¹ * l⁻¹)
            = (x : Y) * ((y : Y) * l * (y : Y)⁻¹) * (x : Y)⁻¹ * l⁻¹ := by
              simp only [Subgroup.coe_mul, mul_inv_rev]; group
          _ = (x : Y) * (((y : Y) * l * (y : Y)⁻¹ * l⁻¹) * l) * (x : Y)⁻¹ * l⁻¹ := by rw [← hyl]
          _ = ((x : Y) * ((y : Y) * l * (y : Y)⁻¹ * l⁻¹)) * l * (x : Y)⁻¹ * l⁻¹ := by group
          _ = (((y : Y) * l * (y : Y)⁻¹ * l⁻¹) * (x : Y)) * l * (x : Y)⁻¹ * l⁻¹ := by rw [hy (x : Y)]
          _ = ((y : Y) * l * (y : Y)⁻¹ * l⁻¹) * ((x : Y) * l * (x : Y)⁻¹ * l⁻¹) := by group
          _ = ((x : Y) * l * (x : Y)⁻¹ * l⁻¹) * ((y : Y) * l * (y : Y)⁻¹ * l⁻¹) :=
              hx ((y : Y) * l * (y : Y)⁻¹ * l⁻¹) }
  have hker : commutator K ≤ φ.ker := Group.Abelianization.commutator_le_ker φ
  have hmem : (⟨k, hk⟩ : K) ∈ φ.ker := hker (by rw [hK.1]; exact Subgroup.mem_top _)
  have h1 : k * l * k⁻¹ * l⁻¹ = 1 := congrArg Subtype.val (MonoidHom.mem_ker.mp hmem)
  calc k * l = k * l * k⁻¹ * l⁻¹ * l * k := by group
    _ = l * k := by rw [h1]; group

variable {p f}

theorem centralizingLayer_le_centralizer (Λ : Set (Subgroup G)) (A : Set G) :
    centralizingLayer Λ A ≤ Subgroup.centralizer A :=
  iSup₂_le fun _ hL => hL.2

theorem le_centralizingLayer {Λ : Set (Subgroup G)} {A : Set G} {L : Subgroup G}
    (hL : L ∈ centralizingMembers Λ A) : L ≤ centralizingLayer Λ A :=
  le_iSup₂ (f := fun (L : Subgroup G) (_ : L ∈ centralizingMembers Λ A) => L) L hL

theorem conjSub_subgroupOf (H : Subgroup G) (n : H) (L : Subgroup G) :
    conjSub n (L.subgroupOf H) = (conjSub (n : G) L).subgroupOf H := by
  ext x
  simp only [mem_conjSub_iff, Subgroup.mem_subgroupOf]
  simp [mul_assoc]

theorem inClass_local {Λ : Set (Subgroup G)} (hΛ : InClass p f Λ) (A : Set G)
    (hA : (centralizingMembers Λ A).Nonempty) :
    InClass p f (restrictFamily (centralizingMembers Λ A) (centralizingLayer Λ A)) where
  nonempty := by
    obtain ⟨L, hL⟩ := hA
    exact ⟨L.subgroupOf (centralizingLayer Λ A), L, hL, le_centralizingLayer hL, rfl⟩
  conjInvariant := by
    rintro n _ ⟨L, hL, hLH, rfl⟩
    have hn : (n : G) ∈ Subgroup.centralizer A := centralizingLayer_le_centralizer Λ A n.2
    have hmem : conjSub (n : G) L ∈ centralizingMembers Λ A := by
      refine ⟨hΛ.conjInvariant _ L hL.1, fun x hx => ?_⟩
      rw [mem_conjSub_iff] at hx
      have hx' := hL.2 hx
      have : x = (n : G) * ((n : G)⁻¹ * x * (n : G)) * (n : G)⁻¹ := by group
      rw [this]
      exact Subgroup.mul_mem _ (Subgroup.mul_mem _ hn hx') ((Subgroup.inv_mem _) hn)
    exact ⟨conjSub (n : G) L, hmem, le_centralizingLayer hmem, (conjSub_subgroupOf _ n L)⟩
  generated := by
    set S := centralizingMembers Λ A with hS
    have key := iSup_subgroupOf_self (G := G) (fun i : S => (i : Subgroup G))
    have hsup : (⨆ i : S, (i : Subgroup G)) = centralizingLayer Λ A := by
      rw [centralizingLayer, iSup_subtype']
    rw [hsup] at key
    refine eq_top_iff.mpr (key.symm.le.trans ?_)
    refine iSup_le fun i => ?_
    exact le_iSup₂ (f := fun (L' : Subgroup (centralizingLayer Λ A))
      (_ : L' ∈ restrictFamily S (centralizingLayer Λ A)) => L')
      ((i : Subgroup G).subgroupOf (centralizingLayer Λ A))
      ⟨i, i.2, le_centralizingLayer i.2, rfl⟩
  classical := by
    rintro _ ⟨L, hL, hLH, rfl⟩
    obtain ⟨z, hz⟩ := hΛ.classical L hL.1
    exact ⟨_, hz.subgroupOf p f hLH⟩

theorem centralizingLayer_ne_top {Λ : Set (Subgroup G)} {A : Set G} (hA : ¬ A ⊆ Subgroup.center G) :
    centralizingLayer Λ A ≠ ⊤ := by
  intro h
  apply hA
  rw [← Subgroup.centralizer_eq_top_iff_subset]
  exact top_le_iff.mp (h ▸ centralizingLayer_le_centralizer Λ A)

theorem card_centralizingLayer_lt [Finite G] (Λ : Set (Subgroup G)) {A : Set G}
    (hA : ¬ A ⊆ Subgroup.center G) : Nat.card (centralizingLayer Λ A) < Nat.card G := by
  have h := Subgroup.card_mul_index (centralizingLayer Λ A)
  have hidx : (centralizingLayer Λ A).index ≠ 1 := fun h1 =>
    centralizingLayer_ne_top hA (Subgroup.index_eq_one.mp h1)
  have hpos : 0 < Nat.card (centralizingLayer Λ A) := Nat.card_pos
  have hidx0 : (centralizingLayer Λ A).index ≠ 0 := Subgroup.index_ne_zero_of_finite
  have : 2 ≤ (centralizingLayer Λ A).index := by omega
  nlinarith

theorem localLieSystems_of_citBelowU [Finite G] {Ω : Set (Subgroup G)}
    (hΩ : InClass p f Ω) (hBelow : CITBelowU p f (Nat.card G)) : LocalLieSystems p f Ω := by
  intro A hA
  by_cases hne : (centralizingMembers Ω A).Nonempty
  · exact hBelow _ (card_centralizingLayer_lt Ω hA) _ (inClass_local hΩ A hne)
  · have hrf : restrictFamily (centralizingMembers Ω A) (centralizingLayer Ω A) = ∅ :=
      Set.eq_empty_of_forall_notMem fun _ ⟨L, hL, _⟩ => hne ⟨L, hL⟩
    have hbot : centralizingLayer Ω A = ⊥ :=
      le_bot_iff.mp (iSup₂_le fun L hL => (hne ⟨L, hL⟩).elim)
    have hsub : Subsingleton ↥(centralizingLayer Ω A) := by rw [hbot]; infer_instance
    have hq : Subsingleton (↥(centralizingLayer Ω A) ⧸
        classicalInvolutionOddCore ↥(centralizingLayer Ω A)) :=
      ⟨fun a b => by
        induction a using QuotientGroup.induction_on
        induction b using QuotientGroup.induction_on
        exact congrArg _ (Subsingleton.elim _ _)⟩
    exact LieSystem.of_empty p f (by rw [hrf]; simp [oddQuotientFamily])

end CFSG.ClassicalInvolution.Generic
