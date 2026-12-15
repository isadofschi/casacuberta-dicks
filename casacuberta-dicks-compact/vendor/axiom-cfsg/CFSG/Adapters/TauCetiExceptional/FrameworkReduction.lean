/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/FrameworkReduction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.Interface
public import CFSG.Assembly.ComponentTypeDefs
public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Catalog
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.LocalAnalysis.ComponentClassification.QuaternionComponentClassical
public import CFSG.Models
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.TauCetiBridge

open CFSG.Assembly.LowTwoRank CFSG.Blueprint CFSG.Blueprint.Chevalley TauCeti

theorem orthogonalReverse : OrthogonalReverse := fun _ _ n p f _ =>
  ⟨CFSG.ComponentClassification.QuaternionComponent.classicalModel_of_statedClassicalModel
      .POmegaOdd n p f,
    CFSG.ComponentClassification.QuaternionComponent.classicalModel_of_statedClassicalModel
      .POmegaPlus n p f,
    CFSG.ComponentClassification.QuaternionComponent.classicalModel_of_statedClassicalModel
      .POmegaMinus n p f⟩

theorem componentType_oddLieType_of_typewise (hB : TypewiseBridges) (X : Type) [Group X]
    (h : CFSG.Blueprint.OddLieType X) : CFSG.Assembly.ComponentType.OddLieType X :=
  componentType_oddLieType_of_blueprint hB orthogonalReverse X h

structure ChevalleyBridges : Prop where
  g2 : UntwistedBridge .G2 LieTypeIndex.G2
  f4 : UntwistedBridge .F4 LieTypeIndex.F4
  e6 : UntwistedBridge .E6 LieTypeIndex.E6
  e7 : UntwistedBridge .E7 LieTypeIndex.E7
  e8 : UntwistedBridge .E8 LieTypeIndex.E8
  twistedE6 : TwistedBridge .E6 LieTypeIndex.twistedE6
  trialityD4 : TwistedBridge .D4 LieTypeIndex.trialityD4

theorem exists_index_of_chevalleyExceptional (hB : ChevalleyBridges) {X : Type} [Group X]
    {t : StatedLieTag} {p f : ℕ} (hp : p.Prime) (hp2 : p ≠ 2)
    (ht : t ∈ chevalleyExceptionalTags) (h : ChevalleyExceptionalModel X t p f) :
    ∃ d : ValidLieTypeIndex, CFSG.Models.NamesTag d.1 t p f ∧ Nonempty (X ≃* d.Group) := by
  obtain ⟨hadm, hm⟩ := h
  have hf : 1 ≤ f := hadm.2.1
  let q : PrimePower := ⟨p, f, hp, hf⟩
  have hq : q.card = p ^ f := PrimePower.card_def q
  have hp2' : q.p ≠ 2 := hp2
  cases t <;> simp only [chevalleyExceptionalTags, Finset.mem_insert,
    Finset.mem_singleton, reduceCtorEq, or_false, false_or] at ht
  · obtain ⟨K, _, _, hK, ⟨e⟩⟩ := hm
    have hv : (LieTypeIndex.G2 q).Valid := by
      refine (LieTypeIndex.valid_iff _).2 ⟨?_, ?_⟩
      · simpa [LieTypeIndex.inStandardRange_iff, hq] using hadm.2.2.2
      · simp [LieTypeIndex.isDuplicateRepresentative_iff]
    obtain ⟨b⟩ := hB.g2 q hv hp2' K (by rw [hK, hq])
    exact ⟨⟨_, hv⟩, ⟨rfl, rfl⟩, ⟨e.trans b⟩⟩
  · obtain ⟨K, _, _, hK, ⟨e⟩⟩ := hm
    have hv : (LieTypeIndex.F4 q).Valid := by simp
    obtain ⟨b⟩ := hB.f4 q hv hp2' K (by rw [hK, hq])
    exact ⟨⟨_, hv⟩, ⟨rfl, rfl⟩, ⟨e.trans b⟩⟩
  · obtain ⟨K, _, _, hK, ⟨e⟩⟩ := hm
    have hv : (LieTypeIndex.E6 q).Valid := by simp
    obtain ⟨b⟩ := hB.e6 q hv hp2' K (by rw [hK, hq])
    exact ⟨⟨_, hv⟩, ⟨rfl, rfl⟩, ⟨e.trans b⟩⟩
  · obtain ⟨K, _, _, hK, ⟨e⟩⟩ := hm
    have hv : (LieTypeIndex.E7 q).Valid := by simp
    obtain ⟨b⟩ := hB.e7 q hv hp2' K (by rw [hK, hq])
    exact ⟨⟨_, hv⟩, ⟨rfl, rfl⟩, ⟨e.trans b⟩⟩
  · obtain ⟨K, _, _, hK, ⟨e⟩⟩ := hm
    have hv : (LieTypeIndex.E8 q).Valid := by simp
    obtain ⟨b⟩ := hB.e8 q hv hp2' K (by rw [hK, hq])
    exact ⟨⟨_, hv⟩, ⟨rfl, rfl⟩, ⟨e.trans b⟩⟩
  · obtain ⟨K, _, _, hK, σ, hσ, ⟨e⟩⟩ := hm
    have hv : (LieTypeIndex.twistedE6 q).Valid := by simp
    obtain ⟨b⟩ := hB.twistedE6 q hv hp2' K (by rw [hK, hq]) σ
      (fun x => by rw [hq]; exact hσ x)
    exact ⟨⟨_, hv⟩, ⟨rfl, rfl⟩, ⟨e.trans b⟩⟩
  · obtain ⟨K, _, _, hK, σ, hσ, ⟨e⟩⟩ := hm
    have hv : (LieTypeIndex.trialityD4 q).Valid := by simp
    obtain ⟨b⟩ := hB.trialityD4 q hv hp2' K (by rw [hK, hq]) σ
      (fun x => by rw [hq]; exact hσ x)
    exact ⟨⟨_, hv⟩, ⟨rfl, rfl⟩, ⟨e.trans b⟩⟩

theorem componentType_oddLieType_of_chevalleyExceptional (hB : ChevalleyBridges) (G : Type)
    [Group G] (t : StatedLieTag) (p f : ℕ) (hp : p.Prime) (hp2 : p ≠ 2)
    (_hadm : StatedLieAdmissible t 0 p f) (ht : t ∈ chevalleyExceptionalTags)
    (h : ChevalleyExceptionalModel G t p f) : CFSG.Assembly.ComponentType.OddLieType G := by
  obtain ⟨d, hd, he⟩ := exists_index_of_chevalleyExceptional hB hp hp2 ht h
  refine .inr ⟨d, ?_, ?_, he⟩ <;> obtain ⟨⟨_ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ |
    _ | _ | _ | _ | _, _⟩⟩ := d <;> cases t <;>
    simp_all [CFSG.Models.NamesTag, CFSG.Assembly.ComponentType.IsExceptionalIndex]

theorem models_oddLieType_of_chevalleyExceptional (hB : ChevalleyBridges) {X : Type} [Group X]
    {t : StatedLieTag} {p f : ℕ} (hp : p.Prime) (hp2 : p ≠ 2)
    (ht : t ∈ chevalleyExceptionalTags) (h : ChevalleyExceptionalModel X t p f) :
    CFSG.Models.OddLieType X :=
  ⟨t, 0, p, f, hp2, h.1, Or.inr ⟨rfl, exists_index_of_chevalleyExceptional hB hp hp2 ht h⟩⟩

end CFSG.TauCetiBridge
