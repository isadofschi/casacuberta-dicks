/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SectionRank/NativeKGroup.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Catalog
public import CFSG.Blueprint.Chevalley
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedAPI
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
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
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
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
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
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.SectionRank

open CFSG.Blueprint CFSG.Assembly.LowTwoRank

variable {G H : Type} [Group G] [Group H]

theorem statedClassicalModel_of_mulEquiv (e : G ≃* H) {t : StatedLieTag} {n p f : ℕ}
    (h : StatedClassicalModel H t n p f) : StatedClassicalModel G t n p f :=
  CFSG.Open.StatedAPI.statedClassicalModel_of_mulEquiv e.symm h

theorem untwistedChevalleyModel_of_mulEquiv (e : G ≃* H) {τ : Chevalley.Tag} {q : ℕ}
    (h : UntwistedChevalleyModel H τ q) : UntwistedChevalleyModel G τ q := by
  obtain ⟨K, _, _, hK, ⟨e'⟩⟩ := h
  exact ⟨K, inferInstance, inferInstance, hK, ⟨e.trans e'⟩⟩

theorem twistedChevalleyModel_of_mulEquiv (e : G ≃* H) {t : Chevalley.TwistTag} {q : ℕ}
    (h : TwistedChevalleyModel H t q) : TwistedChevalleyModel G t q := by
  obtain ⟨K, _, _, hK, σ, hσ, ⟨e'⟩⟩ := h
  exact ⟨K, inferInstance, inferInstance, hK, σ, hσ, ⟨e.trans e'⟩⟩

theorem chevalleyExceptionalModel_of_mulEquiv (e : G ≃* H) {t : StatedLieTag} {p f : ℕ}
    (h : ChevalleyExceptionalModel H t p f) : ChevalleyExceptionalModel G t p f := by
  obtain ⟨hadm, hm⟩ := h
  refine ⟨hadm, ?_⟩
  cases t with
  | G2 => exact untwistedChevalleyModel_of_mulEquiv e hm
  | F4 => exact untwistedChevalleyModel_of_mulEquiv e hm
  | E6 => exact untwistedChevalleyModel_of_mulEquiv e hm
  | E7 => exact untwistedChevalleyModel_of_mulEquiv e hm
  | E8 => exact untwistedChevalleyModel_of_mulEquiv e hm
  | twistedE6 => exact twistedChevalleyModel_of_mulEquiv e hm
  | trialityD4 => exact twistedChevalleyModel_of_mulEquiv e hm
  | _ => exact hm.elim

theorem reeTitsRelationModel_of_mulEquiv (e : G ≃* H) {τ : Chevalley.Tag}
    {ρ : Equiv.Perm (Fin τ.rank)} {L : Finset (Fin τ.rank)} {p f a : ℕ}
    (h : ReeTitsRelationModel H τ ρ L p f a) : ReeTitsRelationModel G τ ρ L p f a := by
  obtain ⟨K, _, _, hK, ⟨e'⟩⟩ := h
  exact ⟨K, inferInstance, inferInstance, hK, ⟨e.trans e'⟩⟩

theorem reeTitsModel_of_mulEquiv (e : G ≃* H) {t : StatedLieTag} {p f : ℕ}
    (h : ReeTitsModel H t p f) : ReeTitsModel G t p f := by
  obtain ⟨hadm, a, ha, hm⟩ := h
  refine ⟨hadm, a, ha, ?_⟩
  cases t with
  | twistedG2 => exact reeTitsRelationModel_of_mulEquiv e hm
  | twistedF4 => exact reeTitsRelationModel_of_mulEquiv e hm
  | Tits => exact reeTitsRelationModel_of_mulEquiv e hm
  | _ => exact hm.elim

theorem suzukiModel_of_mulEquiv (e : G ≃* H) {p f : ℕ} (h : SuzukiModel H p f) :
    SuzukiModel G p f := by
  obtain ⟨hp, a, ha, K, _, _, hf, hK, ⟨e'⟩⟩ := h
  exact ⟨hp, a, ha, K, inferInstance, inferInstance, hf, hK, ⟨e.trans e'⟩⟩

end CFSG.SectionRank
