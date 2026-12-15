/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/RankThreeEvenClassification/PairwiseFixedGrowth.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.RankThreeEvenClassification.CentralizerPlaneGeneration
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ElementaryPlanes
public import CFSG.LocalAnalysis.RankThreeEvenClassification.InvariantSylowContainment
public import CFSG.LocalAnalysis.RankThreeEvenClassification.NormalizedProduct
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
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

namespace CFSG.RankThreeEvenClassification.Helpers

universe u

theorem rank_three_planes_inf_ne_bot {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (actor first second : Subgroup G)
    (hcomm : IsMulCommutative actor) (hcard : Nat.card actor = prime ^ 3)
    (hfirstLe : first ≤ actor) (hsecondLe : second ≤ actor)
    (hfirstCard : Nat.card first = prime ^ 2) (hsecondCard : Nat.card second = prime ^ 2) :
    first ⊓ second ≠ ⊥ := by
  intro hbot
  have hdisjoint : Disjoint first second := disjoint_iff.mpr hbot
  have hcommute : ∀ left ∈ first, ∀ right ∈ second, Commute left right := by
    intro left hleft right hright
    exact congrArg (fun value : actor => (value : G))
      (isMulCommutative_iff.mp hcomm ⟨left, hfirstLe hleft⟩ ⟨right, hsecondLe hright⟩)
  have hjoinCard := card_join_of_commuting_disjoint first second hcommute hdisjoint
  have hbounded := Subgroup.card_le_of_le (sup_le hfirstLe hsecondLe)
  rw [hjoinCard, hfirstCard, hsecondCard, hcard] at hbounded
  have hpositive : 0 < prime ^ 3 := Nat.pow_pos hprime.pos
  have hproduct : prime ^ 2 * prime ^ 2 = prime ^ 3 * prime := by ring
  rw [hproduct] at hbounded
  nlinarith [hprime.two_le]

theorem normalized_solvable_pair_common_fixed_growth
    {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (actor first second lower : Subgroup G)
    (hcomm : IsMulCommutative actor) (hpower : ∀ member : actor, member ^ prime = 1)
    (hcard : Nat.card actor = prime ^ 3)
    (hfirstSolvable : Group.IsSolvable first) (hsecondSolvable : Group.IsSolvable second)
    (hfirstComplement : ¬prime ∣ Nat.card first) (hsecondComplement : ¬prime ∣ Nat.card second)
    (hfirstNormalized : actor ≤ Subgroup.normalizer (first : Set G))
    (hsecondNormalized : actor ≤ Subgroup.normalizer (second : Set G))
    (hfirstNotLe : ¬first ≤ lower) (hsecondNotLe : ¬second ≤ lower) :
    ∃ member ∈ actor, member ≠ 1 ∧
      ¬first ⊓ Subgroup.centralizer ({member} : Set G) ≤ lower ∧
      ¬second ⊓ Subgroup.centralizer ({member} : Set G) ≤ lower := by
  obtain ⟨firstPlane, hfirstPlaneLe, hfirstPlaneCard, hfirstFixed⟩ :=
    exists_plane_fixed_not_le_of_rank_three_actor prime hprime actor first lower hcomm hpower
      hcard hfirstSolvable hfirstComplement hfirstNormalized hfirstNotLe
  obtain ⟨secondPlane, hsecondPlaneLe, hsecondPlaneCard, hsecondFixed⟩ :=
    exists_plane_fixed_not_le_of_rank_three_actor prime hprime actor second lower hcomm hpower
      hcard hsecondSolvable hsecondComplement hsecondNormalized hsecondNotLe
  have hinfNe := rank_three_planes_inf_ne_bot prime hprime actor firstPlane secondPlane hcomm hcard
    hfirstPlaneLe hsecondPlaneLe hfirstPlaneCard hsecondPlaneCard
  obtain ⟨member, hmemberNe⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hinfNe
  refine ⟨member, hfirstPlaneLe member.property.1, fun heq => hmemberNe (Subtype.ext heq), ?_, ?_⟩
  · intro hle
    apply hfirstFixed
    exact (inf_le_inf le_rfl
      (Subgroup.centralizer_le (Set.singleton_subset_iff.mpr member.property.1))).trans hle
  · intro hle
    apply hsecondFixed
    exact (inf_le_inf le_rfl
      (Subgroup.centralizer_le (Set.singleton_subset_iff.mpr member.property.2))).trans hle

theorem prime_subgroup_internal_normalizer_not_le
    {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (subgroup lower : Subgroup G)
    (hpgroup : IsPGroup prime subgroup) (hstrict : lower < subgroup) :
    ¬subgroup ⊓ Subgroup.normalizer (lower : Set G) ≤ lower := by
  have : Fact prime.Prime := ⟨hprime⟩
  have : Group.IsNilpotent subgroup := hpgroup.isNilpotent
  intro hnormalizerLe
  have hinternalEq : Subgroup.normalizer (lower.subgroupOf subgroup : Set subgroup) =
      lower.subgroupOf subgroup := by
    rw [← Subgroup.subgroupOf_normalizer_eq hstrict.le]
    apply le_antisymm
    · intro member hmember
      exact hnormalizerLe ⟨member.property, hmember⟩
    · intro member hmember
      exact Subgroup.le_normalizer hmember
  have htop := (normalizerCondition_iff_only_full_group_self_normalizing.mp
    (Group.normalizerCondition_of_isNilpotent (G := subgroup)))
      (lower.subgroupOf subgroup) hinternalEq
  apply hstrict.not_ge
  intro element helement
  have hmem : (⟨element, helement⟩ : subgroup) ∈ lower.subgroupOf subgroup := by
    rw [htop]
    exact Subgroup.mem_top _
  exact hmem

theorem pairwise_normalizer_fixed_growth {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (subgroupPrime : ℕ) (hsubgroupPrime : subgroupPrime.Prime)
    (actor first second : Subgroup G)
    (hcomm : IsMulCommutative actor) (hpower : ∀ member : actor, member ^ prime = 1)
    (hcard : Nat.card actor = prime ^ 3)
    (hfirstPGroup : IsPGroup subgroupPrime first) (hsecondPGroup : IsPGroup subgroupPrime second)
    (hfirstComplement : ¬prime ∣ Nat.card first) (hsecondComplement : ¬prime ∣ Nat.card second)
    (hfirstNormalized : actor ≤ Subgroup.normalizer (first : Set G))
    (hsecondNormalized : actor ≤ Subgroup.normalizer (second : Set G))
    (hfirstStrict : first ⊓ second < first) (hsecondStrict : first ⊓ second < second) :
    ∃ member ∈ actor, member ≠ 1 ∧
      ¬(first ⊓ Subgroup.normalizer (first ⊓ second : Set G)) ⊓
        Subgroup.centralizer ({member} : Set G) ≤ first ⊓ second ∧
      ¬(second ⊓ Subgroup.normalizer (first ⊓ second : Set G)) ⊓
        Subgroup.centralizer ({member} : Set G) ≤ first ⊓ second := by
  have : Fact subgroupPrime.Prime := ⟨hsubgroupPrime⟩
  have : Group.IsNilpotent first := hfirstPGroup.isNilpotent
  have : Group.IsNilpotent second := hsecondPGroup.isNilpotent
  let firstNormalizer := first ⊓ Subgroup.normalizer (first ⊓ second : Set G)
  let secondNormalizer := second ⊓ Subgroup.normalizer (first ⊓ second : Set G)
  have hfirstSolvable : Group.IsSolvable firstNormalizer :=
    Group.isSolvable_of_isSolvable_injective (f := Subgroup.inclusion inf_le_left)
      (Subgroup.inclusion_injective inf_le_left)
  have hsecondSolvable : Group.IsSolvable secondNormalizer :=
    Group.isSolvable_of_isSolvable_injective (f := Subgroup.inclusion inf_le_left)
      (Subgroup.inclusion_injective inf_le_left)
  have hlowerNormalized : actor ≤ Subgroup.normalizer (first ⊓ second : Set G) :=
    normalizes_inf_of_normalizes_both actor first second hfirstNormalized hsecondNormalized
  have hnormalizerNormalized : actor ≤
      Subgroup.normalizer (Subgroup.normalizer (first ⊓ second : Set G) : Set G) :=
    hlowerNormalized.trans (normalizer_normalizes_normalizer (first ⊓ second))
  exact normalized_solvable_pair_common_fixed_growth prime hprime actor firstNormalizer secondNormalizer
    (first ⊓ second) hcomm hpower hcard hfirstSolvable hsecondSolvable
    (fun hdiv => hfirstComplement (hdiv.trans (Subgroup.card_dvd_of_le inf_le_left)))
    (fun hdiv => hsecondComplement (hdiv.trans (Subgroup.card_dvd_of_le inf_le_left)))
    (normalizes_inf_of_normalizes_both actor first _ hfirstNormalized hnormalizerNormalized)
    (normalizes_inf_of_normalizes_both actor second _ hsecondNormalized hnormalizerNormalized)
    (prime_subgroup_internal_normalizer_not_le subgroupPrime hsubgroupPrime first _ hfirstPGroup hfirstStrict)
    (prime_subgroup_internal_normalizer_not_le subgroupPrime hsubgroupPrime second _ hsecondPGroup hsecondStrict)

end CFSG.RankThreeEvenClassification.Helpers
