/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/RankThreeEvenClassification/NormalizedSylowConjugacy.lean`.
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
public import CFSG.LocalAnalysis.RankThreeEvenClassification.InvariantConjugacy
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

theorem normalized_subgroup_action_map_eq {G : Type u} [Group G]
    (actor overgroup : Subgroup G)
    (hovergroupNormalized : actor ≤ Subgroup.normalizer (overgroup : Set G))
    (subgroup : Subgroup overgroup)
    (hnormalized : actor ≤ Subgroup.normalizer (subgroup.map overgroup.subtype : Set G)) :
    letI := normalizedConjugationAction actor overgroup hovergroupNormalized
    ∀ member : actor,
      subgroup.map (MulDistribMulAction.toMonoidHom overgroup member) = subgroup := by
  let : MulDistribMulAction actor overgroup :=
    normalizedConjugationAction actor overgroup hovergroupNormalized
  intro member
  apply Subgroup.map_injective overgroup.subtype_injective
  rw [Subgroup.map_map]
  have hcompose : overgroup.subtype.comp (MulDistribMulAction.toMonoidHom overgroup member) =
      (MulAut.conj (member : G)).toMonoidHom.comp overgroup.subtype := by
    ext element
    rfl
  rw [hcompose, ← Subgroup.map_map]
  exact Subgroup.mem_normalizer_iff_map_conj_eq.mp (hnormalized member.property)

theorem exists_centralizing_conjugator_of_normalized_sylows
    {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (sylowPrime : ℕ) (hsylowPrime : sylowPrime.Prime)
    (actor overgroup : Subgroup G) (hpgroup : IsPGroup prime actor)
    (hcomplement : ¬prime ∣ Nat.card overgroup)
    (hovergroupNormalized : actor ≤ Subgroup.normalizer (overgroup : Set G))
    (first second : Sylow sylowPrime overgroup)
    (hfirstNormalized : actor ≤ Subgroup.normalizer ((first : Subgroup overgroup).map overgroup.subtype : Set G))
    (hsecondNormalized : actor ≤ Subgroup.normalizer ((second : Subgroup overgroup).map overgroup.subtype : Set G)) :
    ∃ conjugator ∈ overgroup ⊓ Subgroup.centralizer (actor : Set G),
      ((first : Subgroup overgroup).map overgroup.subtype).map
        (MulAut.conj conjugator).toMonoidHom = (second : Subgroup overgroup).map overgroup.subtype := by
  let : MulDistribMulAction actor overgroup :=
    normalizedConjugationAction actor overgroup hovergroupNormalized
  obtain ⟨conjugator, hfixed, hconjugate⟩ := exists_fixed_conjugator_of_invariant_sylows
    prime hprime hpgroup hcomplement sylowPrime hsylowPrime first second
      (normalized_subgroup_action_map_eq actor overgroup hovergroupNormalized first hfirstNormalized)
      (normalized_subgroup_action_map_eq actor overgroup hovergroupNormalized second hsecondNormalized)
  refine ⟨conjugator, ⟨conjugator.property, ?_⟩, ?_⟩
  · apply Subgroup.mem_centralizer_iff.mpr
    intro member hmember
    have heq := congrArg (fun value : overgroup => (value : G)) (hfixed ⟨member, hmember⟩)
    change member * (conjugator : G) * member⁻¹ = conjugator at heq
    have hmul := congrArg (fun value : G => value * member) heq
    simpa only [mul_assoc, inv_mul_cancel, mul_one] using hmul
  · have hmapped := congrArg (fun subgroup : Subgroup overgroup => subgroup.map overgroup.subtype) hconjugate
    rw [Subgroup.map_map] at hmapped
    rw [Subgroup.map_map]
    have hcompose : (MulAut.conj (conjugator : G)).toMonoidHom.comp overgroup.subtype =
        overgroup.subtype.comp (MulAut.conj conjugator).toMonoidHom := by
      ext element
      rfl
    rw [hcompose]
    exact hmapped

end CFSG.RankThreeEvenClassification.Helpers
