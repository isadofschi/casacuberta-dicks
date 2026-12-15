/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/RankThreeEvenClassification/SignalizerImageCompletion.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerImages
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerSpectrum
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerSubgroups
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

universe u v

theorem signalizerSpectrum_mapped_subset {G : Type u} {H : Type v} [Group G] [Group H]
    (homomorphism : G →* H) (actor : Subgroup G) (signalizer : G → Subgroup G)
    (hinjective : Set.InjOn homomorphism (actor : Set G)) :
    signalizerSpectrum (actor.map homomorphism) (mappedSignalizer homomorphism actor signalizer) ⊆
      signalizerSpectrum actor signalizer := by
  rintro prime ⟨hprime, element, hmem, hne, hdiv⟩
  obtain ⟨preimage, hpreimage, rfl⟩ := hmem
  refine ⟨hprime, preimage, hpreimage, fun heq => hne (heq ▸ map_one homomorphism), ?_⟩
  rw [mappedSignalizer_apply_eq homomorphism actor signalizer hinjective preimage hpreimage] at hdiv
  exact hdiv.trans (Subgroup.card_map_dvd _ _)

theorem signalizerGenerated_map_eq {G : Type u} {H : Type v} [Group G] [Group H]
    (homomorphism : G →* H) (actor : Subgroup G) (signalizer : G → Subgroup G)
    (hinjective : Set.InjOn homomorphism (actor : Set G)) :
    (signalizerGenerated actor signalizer).map homomorphism =
      signalizerGenerated (actor.map homomorphism) (mappedSignalizer homomorphism actor signalizer) := by
  simp only [signalizerGenerated, Subgroup.map_iSup]
  apply le_antisymm
  · apply iSup_le
    intro element
    apply iSup_le
    intro hmem
    apply iSup_le
    intro hne
    have hmappedNe : homomorphism element ≠ 1 := by
      intro heq
      exact hne (hinjective hmem actor.one_mem (heq.trans (map_one homomorphism).symm))
    apply le_iSup_of_le (homomorphism element)
    apply le_iSup_of_le (Subgroup.mem_map_of_mem homomorphism hmem)
    apply le_iSup_of_le hmappedNe
    rw [mappedSignalizer_apply_eq homomorphism actor signalizer hinjective element hmem]
  · apply iSup_le
    intro element
    apply iSup_le
    intro hmem
    apply iSup_le
    intro hne
    obtain ⟨preimage, hpreimage, rfl⟩ := hmem
    have hpreimageNe : preimage ≠ 1 := fun heq => hne (heq ▸ map_one homomorphism)
    rw [mappedSignalizer_apply_eq homomorphism actor signalizer hinjective preimage hpreimage]
    exact le_iSup_of_le preimage (le_iSup_of_le hpreimage (le_iSup_of_le hpreimageNe le_rfl))

theorem SignalizerComplete.map {G : Type u} {H : Type v} [Group G] [Group H] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (homomorphism : G →* H)
    (actor : Subgroup G) (signalizer : G → Subgroup G) (hpgroup : IsPGroup prime actor)
    (hinjective : Set.InjOn homomorphism (actor : Set G))
    (hcomplete : SignalizerComplete prime actor signalizer) :
    SignalizerComplete prime (actor.map homomorphism) (mappedSignalizer homomorphism actor signalizer) := by
  have himage := SignalizerCompatible.map prime hprime homomorphism actor signalizer hpgroup
    hinjective (signalizerGenerated actor signalizer) hcomplete
  rw [signalizerGenerated_map_eq homomorphism actor signalizer hinjective] at himage
  exact himage

end CFSG.RankThreeEvenClassification.Helpers
