/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/RankThreeEvenClassification/CoprimeAmbientCentralizerGeneration.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ActionPlaneTransport
public import CFSG.LocalAnalysis.RankThreeEvenClassification.HallTransport
public import CFSG.LocalAnalysis.RankThreeEvenClassification.InvariantSylow
public import CFSG.LocalAnalysis.RankThreeEvenClassification.RepeatedActionGeneration
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerImageCompletion
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerImages
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerLocalCompletion
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerPrimeCompatibility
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

set_option maxHeartbeats 700000 in
theorem coprime_centralizer_generation_of_plane {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (actor subgroup : Subgroup G)
    (hpower : ∀ member : actor, member ^ prime = 1) (hcard : Nat.card actor = prime ^ 2)
    (hcomplement : ¬prime ∣ Nat.card subgroup)
    (hnormalized : actor ≤ Subgroup.normalizer (subgroup : Set G)) :
    subgroup = ⨆ (member : actor) (_ : member ≠ 1),
      subgroup ⊓ Subgroup.centralizer ({(member : G)} : Set G) := by
  let generated : Subgroup G := ⨆ (member : actor) (_ : member ≠ 1),
    subgroup ⊓ Subgroup.centralizer ({(member : G)} : Set G)
  have hgeneratedLe : generated ≤ subgroup := iSup_le fun _ => iSup_le fun _ => inf_le_left
  have htop : generated.subgroupOf subgroup = ⊤ := by
    apply subgroup_eq_top_of_contains_sylows
    intro sylowPrime hsylowPrime
    have : Fact sylowPrime.Prime := ⟨hsylowPrime⟩
    obtain ⟨sylow, hsylowNormalized⟩ := exists_normalized_sylow_in_prime_complement_subgroup
      prime hprime actor subgroup (IsPGroup.of_card hcard) hcomplement hnormalized sylowPrime hsylowPrime
    let ambient := (sylow : Subgroup subgroup).map subgroup.subtype
    have hambientGroup : IsPGroup sylowPrime ambient := sylow.isPGroup.map subgroup.subtype
    have : Group.IsNilpotent ambient := hambientGroup.isNilpotent
    have hambientLe : ambient ≤ subgroup := Subgroup.map_subtype_le _
    have hambientComplement : ¬prime ∣ Nat.card ambient :=
      fun hdivides => hcomplement (hdivides.trans (Subgroup.card_dvd_of_le hambientLe))
    have hambientGenerated : ambient ≤ generated := by
      rw [solvable_centralizer_generation_of_plane prime hprime actor ambient hpower hcard
        inferInstance hambientComplement hsylowNormalized]
      apply iSup_le
      intro member
      apply iSup_le
      intro hne
      exact le_iSup_of_le member (le_iSup_of_le hne (inf_le_inf hambientLe le_rfl))
    exact ⟨sylow, fun member hmember => hambientGenerated (Subgroup.mem_map_of_mem subgroup.subtype hmember)⟩
  exact le_antisymm ((Subgroup.subgroupOf_eq_top.mp htop)) hgeneratedLe

theorem ambient_fixed_le_restricted_generated {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (actor plane subgroup : Subgroup G) (signalizer : G → Subgroup G)
    (hplaneLe : plane ≤ actor) (hpower : ∀ member : plane, member ^ prime = 1)
    (hcard : Nat.card plane = prime ^ 2) (hcomplement : ¬prime ∣ Nat.card subgroup)
    (hnormalized : actor ≤ Subgroup.normalizer (subgroup : Set G))
    (hfixed : ∀ member ∈ actor, member ≠ 1 →
      subgroup ⊓ Subgroup.centralizer ({member} : Set G) ≤ signalizer member) :
    signalizerRestrictedGenerated actor signalizer subgroup = subgroup := by
  apply le_antisymm (signalizerRestrictedGenerated_le actor signalizer subgroup)
  conv_lhs =>
    rw [coprime_centralizer_generation_of_plane prime hprime plane subgroup hpower hcard
      hcomplement (hplaneLe.trans hnormalized)]
  apply iSup_le
  intro member
  apply iSup_le
  intro hne
  have hambientNe : (member : G) ≠ 1 := fun heq => hne (Subtype.ext heq)
  exact le_iSup_of_le (member : G) (le_iSup_of_le (hplaneLe member.property)
    (le_iSup_of_le hambientNe (le_inf (hfixed member (hplaneLe member.property) hambientNe) inf_le_left)))

end CFSG.RankThreeEvenClassification.Helpers
