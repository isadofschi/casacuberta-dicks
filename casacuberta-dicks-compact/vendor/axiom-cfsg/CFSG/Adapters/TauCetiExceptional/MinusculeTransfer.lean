/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/MinusculeTransfer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.TwistedTransfer
public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOneString
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.Isogeny.TwistedE6
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LocalAnalysis.ComponentClassification.FixedCommutingProduct
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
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
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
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

namespace CFSG.TauCetiBridge.Minuscule

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley TauCeti
open scoped commutatorElement

@[expose] def frobFixedGroup (τ : Tag) (L : Type) [Field L] (Fr : L →+* L) :
    Subgroup (ModGL τ L) :=
  adjointGroup τ L ⊓ (Units.map (entrywiseHom Fr)).eqLocus (MonoidHom.id _)

variable {τ : Tag} {L : Type} [Field L] {Fr : L →+* L} {G : Type} [Group G]

structure IsIsogeny (τ : Tag) (L : Type) [Field L] (Fr : L →+* L) (F : G →* G)
    (π : G →* ModGL τ L) : Prop where
  mem : ∀ g, π g ∈ adjointGroup τ L
  surj : ∀ x ∈ adjointGroup τ L, ∃ g, π g = x
  ker : ∀ g, π g = 1 → g ∈ Subgroup.center G
  comm : ∀ g, π (F g) = Units.map (entrywiseHom Fr) (π g)

namespace IsIsogeny

variable {F : G →* G} {π : G →* ModGL τ L} (h : IsIsogeny τ L Fr F π)
include h

theorem map_fixedSubgroup_le : (fixedSubgroup F).map π ≤ frobFixedGroup τ L Fr := by
  rintro _ ⟨g, hg, rfl⟩
  refine ⟨h.mem g, ?_⟩
  change Units.map (entrywiseHom Fr) (π g) = π g
  rw [← h.comm, mem_fixedSubgroup.1 hg]

theorem inv_mul_mem_center {g : G} (hg : π g ∈ frobFixedGroup τ L Fr) :
    g⁻¹ * F g ∈ Subgroup.center G := by
  apply h.ker
  have hg2 : Units.map (entrywiseHom Fr) (π g) = π g := hg.2
  rw [map_mul, map_inv, h.comm, hg2, inv_mul_cancel]

theorem commutator_le_map :
    ⁅frobFixedGroup τ L Fr, frobFixedGroup τ L Fr⁆ ≤ (fixedSubgroup F).map π := by
  rw [Subgroup.commutator_le]
  intro r₁ hr₁ r₂ hr₂
  obtain ⟨g₁, rfl⟩ := h.surj r₁ hr₁.1
  obtain ⟨g₂, rfl⟩ := h.surj r₂ hr₂.1
  refine ⟨⁅g₁, g₂⁆, ?_, map_commutatorElement π g₁ g₂⟩
  change F ⁅g₁, g₂⁆ = ⁅g₁, g₂⁆
  rw [map_commutatorElement]
  have e₁ : F g₁ = g₁ * (g₁⁻¹ * F g₁) := by group
  have e₂ : F g₂ = g₂ * (g₂⁻¹ * F g₂) := by group
  rw [e₁, e₂, Twisted.commutatorElement_mul_mul_of_mem_center _ _ (h.inv_mul_mem_center hr₁)
    (h.inv_mul_mem_center hr₂)]

variable (hperf : ⁅⁅frobFixedGroup τ L Fr, frobFixedGroup τ L Fr⁆,
  ⁅frobFixedGroup τ L Fr, frobFixedGroup τ L Fr⁆⁆ = ⁅frobFixedGroup τ L Fr, frobFixedGroup τ L Fr⁆)
include hperf

theorem map_commutator_fixedSubgroup :
    ⁅fixedSubgroup F, fixedSubgroup F⁆.map π = ⁅frobFixedGroup τ L Fr, frobFixedGroup τ L Fr⁆ := by
  rw [Subgroup.map_commutator]
  refine le_antisymm (Subgroup.commutator_mono h.map_fixedSubgroup_le h.map_fixedSubgroup_le) ?_
  calc ⁅frobFixedGroup τ L Fr, frobFixedGroup τ L Fr⁆ = _ := hperf.symm
    _ ≤ _ := Subgroup.commutator_mono h.commutator_le_map h.commutator_le_map

@[expose] def derivedMap :
    ↥(commutator ↥(fixedSubgroup F)) →* ↥⁅frobFixedGroup τ L Fr, frobFixedGroup τ L Fr⁆ :=
  ((π.comp (fixedSubgroup F).subtype).comp (commutator ↥(fixedSubgroup F)).subtype).codRestrict _
    fun x => by
      rw [← h.map_commutator_fixedSubgroup hperf, ← Twisted.map_subtype_commutator]
      exact ⟨((x : ↥(fixedSubgroup F)) : G), ⟨x, x.2, rfl⟩, rfl⟩

theorem coe_derivedMap (x : ↥(commutator ↥(fixedSubgroup F))) :
    (h.derivedMap hperf x : ModGL τ L) = π ((x : ↥(fixedSubgroup F)) : G) :=
  rfl

theorem derivedMap_surjective : Function.Surjective (h.derivedMap hperf) := by
  rintro ⟨y, hy⟩
  rw [← h.map_commutator_fixedSubgroup hperf, ← Twisted.map_subtype_commutator,
    Subgroup.map_map] at hy
  obtain ⟨x, hx, rfl⟩ := hy
  exact ⟨⟨x, hx⟩, rfl⟩

@[expose] def derivedCentralQuotientEquiv
    (hZ : Subgroup.center ↥⁅frobFixedGroup τ L Fr, frobFixedGroup τ L Fr⁆ = ⊥) :
    TauCeti.DerivedCentralQuotient ↥(fixedSubgroup F) ≃*
      ↥⁅frobFixedGroup τ L Fr, frobFixedGroup τ L Fr⁆ :=
  MulEquiv.ofBijective
    (DerivedCentralQuotient.lift (h.derivedMap hperf) (h.derivedMap_surjective hperf) hZ)
    ⟨(injective_iff_map_eq_one _).2 fun q hq => by
      induction q using QuotientGroup.induction_on with
      | H x =>
        rw [DerivedCentralQuotient.lift_mk] at hq
        have hc := h.ker _ (congrArg Subtype.val hq)
        rw [QuotientGroup.eq_one_iff, Subgroup.mem_center_iff]
        rw [Subgroup.mem_center_iff] at hc
        intro y
        exact Subtype.ext (Subtype.ext (hc ((y : ↥(fixedSubgroup F)) : G))),
      DerivedCentralQuotient.lift_surjective _ _ _⟩

end IsIsogeny

end CFSG.TauCetiBridge.Minuscule
