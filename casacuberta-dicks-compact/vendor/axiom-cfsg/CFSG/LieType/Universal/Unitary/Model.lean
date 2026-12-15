/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Universal/Unitary/Model.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.Foundations.QuasisimpleMulEquiv
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.Basic
public import CFSG.LieType.BorelTits.UnitaryForm
public import CFSG.LieType.CurtisTits.Recognition
public import CFSG.LieType.Universal.Unitary.Basic
public import CFSG.LieType.Universal.Unitary.Comparison
public import CFSG.Open.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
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
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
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

namespace CFSG.LieType.Universal.Unitary

open CFSG.Assembly.LowTwoRank CFSG.LieType.BorelTits CFSG.LieType.CurtisTits

variable {F : Type} [Field F] (n q : ℕ)

theorem statedScalars_subgroupOf_le_center :
    (StatedScalars (Fin n) F).subgroupOf (StatedSU n q F) ≤ Subgroup.center (StatedSU n q F) := by
  intro x hx
  rw [Subgroup.mem_center_iff]
  intro y
  have hx' : (x : GL (Fin n) F) ∈ Subgroup.center (GL (Fin n) F) := by
    rw [Matrix.GeneralLinearGroup.center_eq_range_scalar]
    exact hx
  exact Subtype.ext (Subgroup.mem_center_iff.mp hx' (y : GL (Fin n) F))

variable {n q}

theorem isQuasisimple_statedSU (hperf : Group.IsPerfect (StatedSU n q F))
    (hsimple : IsSimpleGroup (StatedProj (StatedSU n q F))) :
    IsQuasisimple (StatedSU n q F) ∧
      Subgroup.center (StatedSU n q F) = (StatedScalars (Fin n) F).subgroupOf (StatedSU n q F) := by
  have hnc : ∃ a b : StatedProj (StatedSU n q F), a * b ≠ b * a := by
    by_contra h
    push Not at h
    have : IsMulCommutative (StatedProj (StatedSU n q F)) := ⟨⟨h⟩⟩
    have : Group.IsPerfect (StatedProj (StatedSU n q F)) :=
      Group.IsPerfect.ofSurjective (QuotientGroup.mk'_surjective _)
    exact Group.IsPerfect.not_isMulCommutative _ ‹_›
  exact ⟨isQuasisimple_of_isSimpleGroup_quotient _ (statedScalars_subgroupOf_le_center n q) hperf
      hsimple hnc,
    center_eq_of_isSimpleGroup_quotient _ (statedScalars_subgroupOf_le_center n q) hsimple hnc⟩

theorem isQuasisimple_of_mulEquiv {G H : Type*} [Group G] [Group H] (e : G ≃* H)
    (hG : IsQuasisimple G) : IsQuasisimple H :=
  hG.of_mulEquiv e.symm

theorem map_center_mulEquiv {G H : Type*} [Group G] [Group H] (e : G ≃* H) :
    (Subgroup.center G).map e.toMonoidHom = Subgroup.center H := by
  ext x
  constructor
  · rintro ⟨y, hy, rfl⟩
    rw [SetLike.mem_coe, Subgroup.mem_center_iff] at hy
    rw [Subgroup.mem_center_iff]
    intro z
    obtain ⟨w, rfl⟩ := e.surjective z
    simp only [MulEquiv.coe_toMonoidHom, ← map_mul, hy w]
  · intro hx
    refine ⟨e.symm x, ?_, by simp⟩
    rw [Subgroup.mem_center_iff] at hx
    rw [SetLike.mem_coe, Subgroup.mem_center_iff]
    intro z
    apply e.injective
    simp [map_mul, hx (e z)]

section Finite

variable [Finite F] {p f : ℕ} [Fact p.Prime] [CharP F p]

noncomputable def centerQuotientEquivStatedProj (hF : Nat.card F = (p ^ f) ^ 2)
    (hZ : Subgroup.center (StatedSU n (p ^ f) F) =
      (StatedScalars (Fin n) F).subgroupOf (StatedSU n (p ^ f) F)) :
    SU (unitaryInvolution F p f) n ⧸ Subgroup.center (SU (unitaryInvolution F p f) n) ≃*
      StatedProj (StatedSU n (p ^ f) F) :=
  (QuotientGroup.congr _ _ (equivStatedSU hF n) (map_center_mulEquiv _)).trans
    (QuotientGroup.quotientMulEquivOfEq hZ)

end Finite

end CFSG.LieType.Universal.Unitary
