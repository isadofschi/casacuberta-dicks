/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/GroupTheory/PerfectResidualNodes.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `map_derivedSeries_*` → `Subgroup.map_derivedSeries_*` (ambiguous with the deprecated root aliases).
-- VENDOR: `derivedSeries*` → `Subgroup.derivedSeries*` (Mathlib rename).

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.BaerTrick
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.CanonicalLocalObstruction
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.PerfectResiduals
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.PrimeComplementCore
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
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
public import Mathlib.Algebra.Ring.Subring.Basic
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

namespace CFSG

open CFSG.RankThreeCoreUniqueness.Helpers

variable {G : Type*} [Group G]

instance perfectResidual_characteristic' : (perfectResidual G).Characteristic :=
  CFSG.RankThreeCoreUniqueness.Helpers.perfectResidual_characteristic (G := G)

theorem exists_perfectResidual_eq_derivedSeries [Finite G] :
    ∃ n : ℕ, perfectResidual G = Subgroup.derivedSeries G n ∧
      Subgroup.derivedSeries G n = Subgroup.derivedSeries G (n + 1) := by
  obtain ⟨n, hn⟩ := finite_perfectResidual_eq_derivedSeries (G := G)
  refine ⟨n, hn, le_antisymm ?_ (Subgroup.derivedSeries_antitone G (Nat.le_succ n))⟩
  rw [← hn]
  exact iInf_le _ (n + 1)

theorem isSolvable_quotient_iff_exists_derivedSeries_le (N : Subgroup G) [N.Normal] :
    Group.IsSolvable (G ⧸ N) ↔ ∃ r : ℕ, Subgroup.derivedSeries G r ≤ N := by
  constructor
  · rintro ⟨r, hr⟩
    refine ⟨r, ?_⟩
    have h := Subgroup.map_derivedSeries_eq (QuotientGroup.mk'_surjective N) r
    rw [hr, Subgroup.map_eq_bot_iff, QuotientGroup.ker_mk'] at h
    exact h
  · rintro ⟨r, hr⟩
    refine ⟨r, ?_⟩
    rw [← Subgroup.map_derivedSeries_eq (QuotientGroup.mk'_surjective N) r, Subgroup.map_eq_bot_iff,
      QuotientGroup.ker_mk']
    exact hr

theorem perfect_residual_characterization [Finite G] :
    (∃ n : ℕ, perfectResidual G = Subgroup.derivedSeries G n ∧
      Subgroup.derivedSeries G n = Subgroup.derivedSeries G (n + 1)) ∧
    (perfectResidual G).Characteristic ∧ Group.IsPerfect (perfectResidual G) ∧
    Group.IsSolvable (G ⧸ perfectResidual G) ∧
    (∀ (N : Subgroup G) [N.Normal], Group.IsSolvable (G ⧸ N) ↔ perfectResidual G ≤ N) ∧
    (perfectResidual G = ⊥ ↔ Group.IsSolvable G) := by
  obtain ⟨n, hn, -⟩ := exists_perfectResidual_eq_derivedSeries (G := G)
  have hiff : ∀ (N : Subgroup G) [N.Normal], Group.IsSolvable (G ⧸ N) ↔ perfectResidual G ≤ N := by
    intro N _
    rw [isSolvable_quotient_iff_exists_derivedSeries_le]
    constructor
    · rintro ⟨r, hr⟩
      exact (iInf_le _ r).trans hr
    · intro h
      exact ⟨n, hn ▸ h⟩
  refine ⟨exists_perfectResidual_eq_derivedSeries, inferInstance,
    finite_perfectResidual_isPerfect (G := G), (hiff _).mpr le_rfl, hiff,
    finite_perfectResidual_eq_bot_iff_solvable (G := G)⟩

theorem perfect_residual_transport {H : Type*} [Group H] [Finite G] [Finite H] (f : G →* H) :
    (perfectResidual G).map f = (perfectResidual f.range).map f.range.subtype ∧
    (∀ U : Subgroup G, (perfectResidual U).map U.subtype ≤ perfectResidual G) ∧
    (∀ P : Subgroup G, Group.IsPerfect P → P ≤ perfectResidual G) := by
  have hperf : ∀ P : Subgroup G, Group.IsPerfect P → P ≤ perfectResidual G :=
    fun P hP => perfect_subgroup_le_perfectResidual P hP
  refine ⟨?_, ?_, hperf⟩
  · have h := finite_perfectResidual_map_eq (G := G) f.rangeRestrict f.rangeRestrict_surjective
    rw [← show (perfectResidual f.range) =
      CFSG.RankThreeCoreUniqueness.Helpers.perfectResidual f.range from rfl] at h
    rw [← h, Subgroup.map_map, MonoidHom.subtype_comp_rangeRestrict]
    rfl
  · intro U
    apply hperf
    have hP : Group.IsPerfect (perfectResidual U) := finite_perfectResidual_isPerfect (G := U)
    rw [Subgroup.isPerfect_iff] at hP ⊢
    rw [← Subgroup.map_commutator, hP]

end CFSG
