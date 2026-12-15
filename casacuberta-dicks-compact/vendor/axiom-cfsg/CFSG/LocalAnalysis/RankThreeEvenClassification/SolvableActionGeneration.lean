/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/RankThreeEvenClassification/SolvableActionGeneration.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `Nat.strong_induction_on` case `h` → `ind`.
-- VENDOR: `Abelianization` → `Group.Abelianization` (Mathlib move).

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.RankThreeEvenClassification.AbelianActionNorm
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ActionTransport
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

universe u v

theorem action_preserves_commutator {actor : Type u} {acted : Type v}
    [Group actor] [Group acted] [MulDistribMulAction actor acted]
    (member : actor) (element : acted) (helement : element ∈ commutator acted) :
    member • element ∈ commutator acted := by
  have hmap : (commutator acted).map (MulDistribMulAction.toMonoidHom acted member) ≤
      commutator acted := by
    rw [map_commutator_eq, commutator_def]
    exact Subgroup.commutator_mono le_top le_top
  exact hmap ⟨element, helement, rfl⟩

theorem solvable_action_fixed_generated_eq_top {actor : Type u} {acted : Type v}
    [Group actor] [Finite actor] [Group acted] [Finite acted] [Group.IsSolvable acted]
    [MulDistribMulAction actor acted] (prime : ℕ) (hprime : prime.Prime)
    (hpower : ∀ member : actor, member ^ prime = 1)
    (hcard : Nat.card actor = prime ^ 2) (hcomplement : ¬prime ∣ Nat.card acted) :
    actionFixedGenerated (actor := actor) (acted := acted) = ⊤ := by
  classical
  induction hsize : Nat.card acted using Nat.strong_induction_on generalizing acted with
  | ind size ih =>
    by_cases htrivial : Subsingleton acted
    · have : Subsingleton acted := htrivial
      exact Subsingleton.elim _ _
    have : Nontrivial acted := not_subsingleton_iff_nontrivial.mp htrivial
    have hinvariant : ∀ member : actor, ∀ element ∈ commutator acted,
        member • element ∈ commutator acted := action_preserves_commutator
    let : MulDistribMulAction actor (commutator acted) :=
      invariantSubgroupAction (commutator acted) hinvariant
    have hsmaller : Nat.card (commutator acted) < size := by
      let : Fintype acted := Fintype.ofFinite _
      let : Fintype (commutator acted) := Fintype.ofFinite _
      rw [← hsize, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
      apply Fintype.card_lt_of_injective_not_surjective (commutator acted).subtype
        Subtype.val_injective
      intro hsurjective
      have htop : commutator acted = ⊤ := by
        rw [← Subgroup.range_subtype (commutator acted), MonoidHom.range_eq_top.mpr hsurjective]
      exact (Group.IsSolvable.commutator_lt_top_of_nontrivial acted).ne htop
    have hderivedComplement : ¬prime ∣ Nat.card (commutator acted) :=
      fun hdiv => hcomplement (hdiv.trans (Subgroup.card_subgroup_dvd_card (commutator acted)))
    have hderivedTop := ih (Nat.card (commutator acted)) hsmaller
      (acted := commutator acted) hderivedComplement rfl
    have hderivedLe : commutator acted ≤ actionFixedGenerated (actor := actor) (acted := acted) := by
      have hmap := actionFixedGenerated_map_le (actor := actor) (commutator acted).subtype
        (fun _ _ => rfl)
      rw [hderivedTop] at hmap
      intro element helement
      exact hmap ⟨⟨element, helement⟩, Subgroup.mem_top _, rfl⟩
    let : MulDistribMulAction actor (Group.Abelianization acted) :=
      invariantQuotientAction (commutator acted) hinvariant
    let quotient : acted →* Group.Abelianization acted := Group.Abelianization.of
    have hsurjective : Function.Surjective quotient := QuotientGroup.mk'_surjective _
    have hequivariant : ∀ member : actor, ∀ element : acted,
        quotient (member • element) = member • quotient element := fun _ _ => rfl
    have hquotientComplement : ¬prime ∣ Nat.card (Group.Abelianization acted) :=
      fun hdiv => hcomplement (hdiv.trans (Subgroup.card_quotient_dvd_card (commutator acted)))
    have hquotientTop := abelian_action_fixed_generated_eq_top prime hprime hpower
      hcard hquotientComplement (acted := Group.Abelianization acted)
    have hkernel : quotient.ker = commutator acted := Group.Abelianization.ker_of acted
    have hmapTop := actionFixedGenerated_map_eq_of_pGroup_prime_complement_kernel
      prime hprime (IsPGroup.of_card hcard) quotient hsurjective hequivariant
      (hkernel.symm ▸ hderivedComplement)
    rw [hquotientTop] at hmapTop
    have hcomap := Subgroup.comap_map_eq_self (hkernel ▸ hderivedLe)
    rw [hmapTop, Subgroup.comap_top] at hcomap
    exact hcomap.symm

end CFSG.RankThreeEvenClassification.Helpers
