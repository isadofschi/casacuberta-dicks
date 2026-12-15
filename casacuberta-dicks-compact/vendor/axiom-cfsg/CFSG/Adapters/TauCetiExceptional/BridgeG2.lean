/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/BridgeG2.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `(ψ : _ →* _)` → `(ψ.toMonoidHom : _ →* _)` (no MulEquiv→MonoidHom ascription coercion).
-- VENDOR: TauCeti `geckDefiningIdeal_eq_kostantGeneratedDefiningIdeal_X` → uniform theorem for all Dynkin types.

public import CFSG.Adapters.TauCetiExceptional.BigCellEndgame
public import CFSG.Adapters.TauCetiExceptional.BigCellG2Three
public import CFSG.Adapters.TauCetiExceptional.BigCellGeck
public import CFSG.Adapters.TauCetiExceptional.BridgeTransport
public import CFSG.Adapters.TauCetiExceptional.FrameworkTransport
public import CFSG.Adapters.TauCetiExceptional.GeckEntries
public import CFSG.Adapters.TauCetiExceptional.GeckG2
public import CFSG.Adapters.TauCetiExceptional.Interface
public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LangFrobeniusFixedDerived
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.Brackets
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.ValidInputs
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LocalAnalysis.ComponentClassification.FixedCommutingProduct
public import CFSG.LocalAnalysis.ComponentClassification.Layer
public import CFSG.LocalAnalysis.ComponentClassification.OddCore
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.TwoResidual
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Data.Fintype.Card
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
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Fixed
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Perfect
public import Mathlib.FieldTheory.Separable
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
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
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Adjugate
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.Domain
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Localization.Away.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.SimpleModule.Basic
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
public import TauCeti.Algebra.AlgebraicGroup.FunctorOfPoints
public import TauCeti.Algebra.HopfAlgebra.HopfIdeal.Basic
public import TauCeti.Algebra.Lie.UniversalEnveloping.Kostant.RootSubgroup.Scheme.ClosedImmersion
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin
public import TauCeti.LinearAlgebra.RootSystem.SimplyConnectedRootDatum.GeckLattice.GroupScheme
public import TauCeti.LinearAlgebra.RootSystem.SimplyConnectedRootDatum.LieAlgebra.Basic
public import TauCeti.LinearAlgebra.TensorProduct.Separation
public import TauCeti.LinearAlgebra.RootSystem.SimplyConnectedRootDatum.GeckLattice.SchemeGeneration
import all TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
import all TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.GraphTwisted

public noncomputable section

namespace CFSG.TauCetiBridge

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley TauCeti BigCell

theorem geckRootGenerated_G2 : GeckRootGenerated DynkinType.G2 DynkinType.valid_G2 :=
  DynkinType.geckDefiningIdeal_eq_kostantGeneratedDefiningIdeal DynkinType.G2 DynkinType.valid_G2

variable (q : PrimePower) (hv : (LieTypeIndex.G2 q).Valid)

theorem nativeCarrier_G2
    (hp2 : q.p ≠ 2) :
    geckMatchG2.nativeCarrier (ValidLieTypeIndex.Closure ⟨_, hv⟩) =
      adjointGroup .G2 (ValidLieTypeIndex.Closure ⟨_, hv⟩) := by
  have hp2' : (ValidLieTypeIndex.characteristic ⟨_, hv⟩) ≠ 2 := by
    rw [show ValidLieTypeIndex.characteristic ⟨_, hv⟩ = q.p from LieTypeIndex.characteristic_G2 q]
    exact hp2
  exact le_antisymm (le_adjointGroup_G2 (p := ValidLieTypeIndex.characteristic ⟨_, hv⟩) hp2' _
      (geckMatchG2.adjointGroup_le_nativeCarrier _)
      fun _ hh => geckMatchG2.vanishes_of_mem_nativeCarrier geckRootGenerated_G2 _ hh)
    (geckMatchG2.adjointGroup_le_nativeCarrier _)

@[expose] def geckGroupEquiv_G2
    (hp2 : q.p ≠ 2) :
    ↥(DynkinType.G2.geckPoints DynkinType.valid_G2 (ValidLieTypeIndex.Closure ⟨_, hv⟩)) ≃*
      ↥(adjointGroup .G2 (ValidLieTypeIndex.Closure ⟨_, hv⟩)) :=
  ((geckMatchG2.toGeck _).symm.subgroupMap
      (DynkinType.G2.geckPoints DynkinType.valid_G2 (ValidLieTypeIndex.Closure ⟨_, hv⟩))).trans
    (MulEquiv.subgroupCongr (nativeCarrier_G2 q hv hp2))

theorem coe_geckGroupEquiv_G2
    (hp2 : q.p ≠ 2)
    (g : ↥(DynkinType.G2.geckPoints DynkinType.valid_G2 (ValidLieTypeIndex.Closure ⟨_, hv⟩))) :
    (geckGroupEquiv_G2 q hv hp2 g : ModGL .G2 (ValidLieTypeIndex.Closure ⟨_, hv⟩)) =
      (geckMatchG2.toGeck _).symm (g : Matrix.GeneralLinearGroup
        (Fin (DynkinType.G2.geckDim DynkinType.valid_G2)) (ValidLieTypeIndex.Closure ⟨_, hv⟩)) :=
  rfl

theorem untwistedBridge_G2 :
    UntwistedBridge .G2 LieTypeIndex.G2 := by
  intro q hv hp2 K _ _ hK
  have hq3 : 3 ≤ q.card :=
    (LieTypeIndex.inStandardRange_iff _).1 ((LieTypeIndex.valid_iff _).1 hv).1
  have hq : ValidLieTypeIndex.fieldOrder ⟨_, hv⟩ = q.card := LieTypeIndex.fieldOrder_G2 q
  have hfin : ∀ d : ValidLieTypeIndex, Finite d.fixedField := fun _ => inferInstance
  have := hfin ⟨_, hv⟩
  have : IsAlgClosure (ValidLieTypeIndex.fixedField ⟨_, hv⟩)
      (ValidLieTypeIndex.Closure ⟨_, hv⟩) := by
    rw [ValidLieTypeIndex.fixedField_def]
    exact isAlgClosure_frobeniusFixedSubfield _
  have hFr : ∀ c, (ValidLieTypeIndex.frobeniusEquiv ⟨_, hv⟩).toRingHom c =
      c ^ Nat.card (ValidLieTypeIndex.fixedField ⟨_, hv⟩) := fun c => by
    rw [ValidLieTypeIndex.card_fixedField]
    exact ValidLieTypeIndex.frobeniusEquiv_apply _ c
  have hodd : Odd (Nat.card (ValidLieTypeIndex.fixedField ⟨_, hv⟩)) := by
    rw [ValidLieTypeIndex.card_fixedField, hq, PrimePower.card_def]
    exact (q.prime_p.odd_of_ne_two hp2).pow
  obtain ⟨⟨F, hF⟩, -, -, hder⟩ := exceptional_Lang_Frobenius_fixed_derived_root_group .G2
    (ValidLieTypeIndex.fixedField ⟨_, hv⟩) hodd (ValidLieTypeIndex.Closure ⟨_, hv⟩) _ hFr
  let ψ : (UnimodularExceptionalIndex.g2 q hq3).AmbientGroup ≃*
      ↥(adjointGroup .G2 (ValidLieTypeIndex.Closure ⟨_, hv⟩)) := geckGroupEquiv_G2 q hv hp2
  have hψ : (ψ.toMonoidHom : (UnimodularExceptionalIndex.g2 q hq3).AmbientGroup →*
      ↥(adjointGroup .G2 (ValidLieTypeIndex.Closure ⟨_, hv⟩))).comp
      (UnimodularExceptionalIndex.g2 q hq3).steinberg =
        F.toMonoidHom.comp (ψ.toMonoidHom : (UnimodularExceptionalIndex.g2 q hq3).AmbientGroup →*
          ↥(adjointGroup .G2 (ValidLieTypeIndex.Closure ⟨_, hv⟩))) := by
    refine MonoidHom.ext fun g => Subtype.ext ?_
    change (geckGroupEquiv_G2 q hv hp2 (UnimodularExceptionalIndex.steinberg _ g) :
        ModGL .G2 (ValidLieTypeIndex.Closure ⟨_, hv⟩)) =
      (F (geckGroupEquiv_G2 q hv hp2 g) : ModGL .G2 (ValidLieTypeIndex.Closure ⟨_, hv⟩))
    rw [hF]
    change (geckMatchG2.toGeck (ValidLieTypeIndex.Closure ⟨_, hv⟩)).symm
        ((UnimodularExceptionalIndex.g2 q hq3).steinberg g).1 =
      Units.map _ ((geckMatchG2.toGeck (ValidLieTypeIndex.Closure ⟨_, hv⟩)).symm g.1)
    refine geckMatchG2.toGeck_symm_entrywise _ _ _ fun r s => ?_
    exact (UnimodularExceptionalIndex.coe_steinberg_apply _ g r s).trans
      (ValidLieTypeIndex.frobeniusEquiv_apply _ _).symm
  have e₁ : ValidLieTypeIndex.Group ⟨_, hv⟩ ≃* FixedPointCandidate F.toMonoidHom :=
    FixedPointCandidate.congr ψ hψ
  have hR : (fixedSubgroup F.toMonoidHom).map
      (adjointGroup .G2 (ValidLieTypeIndex.Closure ⟨_, hv⟩)).subtype =
      adjointGroup .G2 (ValidLieTypeIndex.Closure ⟨_, hv⟩) ⊓
        (Units.map (entrywiseHom (ValidLieTypeIndex.frobeniusEquiv ⟨_, hv⟩).toRingHom)).eqLocus
          (MonoidHom.id _) := by
    ext x
    constructor
    · rintro ⟨g, hg, rfl⟩
      refine ⟨g.2, ?_⟩
      have hg' : F g = g := mem_fixedSubgroup.1 hg
      change Units.map _ (g : ModGL .G2 (ValidLieTypeIndex.Closure ⟨_, hv⟩)) =
        (g : ModGL .G2 (ValidLieTypeIndex.Closure ⟨_, hv⟩))
      rw [← hF g, hg']
    · rintro ⟨hxC, hx⟩
      refine ⟨⟨x, hxC⟩, mem_fixedSubgroup.2 (Subtype.ext ((hF _).trans hx)), rfl⟩
  have e₂ : FixedPointCandidate F.toMonoidHom ≃*
      AdjointQuotient .G2 (ValidLieTypeIndex.fixedField ⟨_, hv⟩) :=
    (TauCeti.DerivedCentralQuotient.congr ((fixedSubgroup F.toMonoidHom).equivMapOfInjective
      _ (adjointGroup .G2 (ValidLieTypeIndex.Closure ⟨_, hv⟩)).subtype_injective)).trans
      (derivedCentralQuotientEquiv (algebraMap _ _) _ (by rw [hR]; exact hder))
  have : Fintype K := Fintype.ofFinite K
  have : Fintype (ValidLieTypeIndex.fixedField ⟨_, hv⟩) := Fintype.ofFinite _
  have hcardK : Fintype.card K = Fintype.card (ValidLieTypeIndex.fixedField ⟨_, hv⟩) := by
    rw [← Nat.card_eq_fintype_card, ← Nat.card_eq_fintype_card, hK,
      ValidLieTypeIndex.card_fixedField, hq]
  exact ⟨(adjointQuotientCongr (FiniteField.ringEquivOfCardEq hcardK)).trans
    (e₂.symm.trans e₁.symm)⟩

end CFSG.TauCetiBridge
