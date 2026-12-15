/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/RankThreeEvenClassification/ThetaSignalizerCompletion.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.RankThreeEvenClassification.CoprimeFactorization
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ElementaryCore
public import CFSG.LocalAnalysis.RankThreeEvenClassification.NormalizedProduct
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ThetaIntersection
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ThetaPlane
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ThetaPlaneComparison
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ThetaPlaneCondition
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ThetaPlaneIndependence
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ThetaPlaneProduct
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ThetaQuotientCriterion
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ThetaSignalizer
public import CFSG.Open.LocalVocabulary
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

open CFSG.Open

namespace CFSG.RankThreeEvenClassification.Helpers

universe u

@[expose] noncomputable def thetaActorGenerated {G : Type u} [Group G]
    (prime : ℕ) (actor : Subgroup G) : Subgroup G :=
  ⨆ (element : G) (_ : element ∈ actor) (_ : element ≠ 1), thetaActorSignalizer prime actor element

theorem thetaActorSignalizer_le_generated {G : Type u} [Group G]
    (prime : ℕ) (actor : Subgroup G) (element : G) (hmem : element ∈ actor) (hne : element ≠ 1) :
    thetaActorSignalizer prime actor element ≤ thetaActorGenerated prime actor := by
  exact le_iSup_of_le element (le_iSup_of_le hmem (le_iSup_of_le hne le_rfl))

theorem thetaActorGenerated_normalized {G : Type u} [Group G]
    (prime : ℕ) (actor : Subgroup G) :
    actor ≤ Subgroup.normalizer (thetaActorGenerated prime actor : Set G) := by
  apply normalizes_iSup
  intro element
  apply normalizes_iSup
  intro _
  apply normalizes_iSup
  intro _
  exact thetaActorSignalizer_normalized prime actor element

theorem thetaPlaneIntersection_actor_fixed_le_core
    {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (actor plane : Subgroup G)
    (hplaneLe : plane ≤ actor) (element : G) (hmem : element ∈ plane) (hne : element ≠ 1) :
    thetaPlaneIntersection prime plane ⊓ Subgroup.centralizer (actor : Set G) ≤
      thetaActorFixedCore prime actor := by
  let fixed := thetaPlaneIntersection prime plane ⊓ Subgroup.centralizer (actor : Set G)
  have hnormalized : Subgroup.centralizer (actor : Set G) ≤
      Subgroup.normalizer (fixed : Set G) :=
    normalizes_inf_of_normalizes_both _ _ _
      ((Subgroup.centralizer_le hplaneLe).trans
        (centralizer_plane_normalizes_intersection prime hprime plane)) Subgroup.le_normalizer
  have hsolvable : Group.IsSolvable fixed := by
    have : Group.IsSolvable (thetaPlaneIntersection prime plane) :=
      thetaPlaneIntersection_solvable prime hprime plane element hmem hne
    exact Group.isSolvable_of_isSolvable_injective (f := Subgroup.inclusion inf_le_left)
      (Subgroup.inclusion_injective inf_le_left)
  exact normal_solvable_primeComplement_le_thetaCoreOf prime fixed _ inf_le_right
    ((Subgroup.normal_subgroupOf_iff_le_normalizer inf_le_right).mpr hnormalized) hsolvable
    (fun hdiv => thetaPlaneIntersection_prime_complement prime hprime plane element hmem hne
      (hdiv.trans (Subgroup.card_dvd_of_le inf_le_left)))

theorem thetaPlaneAlpha_le_actor_generated
    {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (actor plane : Subgroup G)
    (hcomm : IsMulCommutative actor) (hpgroup : IsPGroup prime actor) (hplaneLe : plane ≤ actor)
    (element : G) (hmem : element ∈ plane) (hne : element ≠ 1) :
    thetaPlaneAlpha prime plane ≤ thetaActorGenerated prime actor := by
  have hsignalizerLe := thetaActorSignalizer_le_generated prime actor element (hplaneLe hmem) hne
  apply sup_le
  · apply iSup_le
    intro member
    apply iSup_le
    intro hmember
    apply iSup_le
    intro hmemberNe
    exact (Subgroup.commutator_mono le_rfl hplaneLe).trans
      (le_sup_left.trans (thetaActorSignalizer_le_generated prime actor member
        (hplaneLe hmember) hmemberNe))
  · let intersection := thetaPlaneIntersection prime plane
    have hnormalized : actor ≤ Subgroup.normalizer (intersection : Set G) :=
      actor_normalizes_thetaPlaneIntersection prime hprime actor plane hcomm hplaneLe
    have hcomplement := thetaPlaneIntersection_prime_complement prime hprime plane element hmem hne
    change intersection ≤ _
    rw [coprime_commutator_centralizer_factorization prime hprime actor intersection
      hpgroup hcomplement hnormalized]
    apply sup_le
    · exact (Subgroup.commutator_mono (thetaPlaneIntersection_le prime plane element hmem hne)
        le_rfl).trans (le_sup_left.trans hsignalizerLe)
    · exact (thetaPlaneIntersection_actor_fixed_le_core prime hprime actor plane hplaneLe
        element hmem hne).trans (le_sup_right.trans hsignalizerLe)

theorem thetaPlaneAlpha_solvable_of_generated_solvable
    {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (actor plane : Subgroup G)
    (hab : IsElemAbelian prime actor) (hplaneLe : plane ≤ actor)
    (element : G) (hmem : element ∈ plane) (hne : element ≠ 1)
    (hcompletion : Group.IsSolvable (thetaActorGenerated prime actor)) :
    Group.IsSolvable (thetaPlaneAlpha prime plane) := by
  have : Group.IsSolvable (thetaActorGenerated prime actor) := hcompletion
  have hle := thetaPlaneAlpha_le_actor_generated prime hprime actor plane hab.1
    (isElemAbelian_isPGroup prime actor hab) hplaneLe element hmem hne
  exact Group.isSolvable_of_isSolvable_injective (f := Subgroup.inclusion hle)
    (Subgroup.inclusion_injective hle)

theorem thetaPlaneAlpha_prime_complement_of_generated_prime_complement
    {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (actor plane : Subgroup G)
    (hab : IsElemAbelian prime actor) (hplaneLe : plane ≤ actor)
    (element : G) (hmem : element ∈ plane) (hne : element ≠ 1)
    (hcompletion : ¬prime ∣ Nat.card (thetaActorGenerated prime actor)) :
    ¬prime ∣ Nat.card (thetaPlaneAlpha prime plane) := by
  have hle := thetaPlaneAlpha_le_actor_generated prime hprime actor plane hab.1
    (isElemAbelian_isPGroup prime actor hab) hplaneLe element hmem hne
  exact fun hdiv => hcompletion (hdiv.trans (Subgroup.card_dvd_of_le hle))

theorem ThetaPlaneCondition.comparison_or_obstruction
    {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (actor : Subgroup G) (hab : IsElemAbelian prime actor)
    (hactorCard : Nat.card actor = prime ^ 3) (hcondition : ThetaPlaneCondition prime actor)
    (firstPlane secondPlane : Subgroup G) (hfirstLe : firstPlane ≤ actor)
    (hsecondLe : secondPlane ≤ actor) (hfirstCard : Nat.card firstPlane = prime ^ 2)
    (hsecondCard : Nat.card secondPlane = prime ^ 2) :
    thetaPlaneAlpha prime firstPlane ≤ thetaPlaneAlpha prime secondPlane ∨
      ∃ element ∈ secondPlane, element ∉ firstPlane ∧ ¬CentralLineThetaAt prime actor element := by
  exact thetaPlaneAlpha_comparison_or_central_line_obstruction prime hprime actor hab hactorCard
    firstPlane secondPlane hfirstLe hsecondLe hfirstCard hsecondCard
    (fun first hfirst hfirstNe second hsecond hsecondNe =>
      ThetaPlaneCondition.mixed_balance prime hprime actor hab hcondition first second
        hfirst hsecond hfirstNe hsecondNe)

end CFSG.RankThreeEvenClassification.Helpers
