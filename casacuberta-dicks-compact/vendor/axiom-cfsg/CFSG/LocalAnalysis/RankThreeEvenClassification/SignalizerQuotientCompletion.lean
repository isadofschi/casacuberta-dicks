/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/RankThreeEvenClassification/SignalizerQuotientCompletion.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerImageCompletion
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerImages
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerPreimages
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerSubgroups
public import CFSG.LocalAnalysis.RankThreeEvenClassification.ThetaPlaneExactQuotient
public import CFSG.Open.Catalog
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

theorem signalizer_complete_iff_mapped_complete_of_compatible_kernel
    {G : Type u} {H : Type v} [Group G] [Group H] [Finite G] [Finite H]
    (prime : ℕ) (hprime : prime.Prime) (homomorphism : G →* H)
    (hsurjective : Function.Surjective homomorphism)
    (actor plane : Subgroup G) (signalizer : G → Subgroup G)
    (hpgroup : IsPGroup prime actor) (hplaneLe : plane ≤ actor)
    (hpower : ∀ member : plane, member ^ prime = 1) (hplaneCard : Nat.card plane = prime ^ 2)
    (hsignalizer : IsSolvableSignalizerFunctor prime actor signalizer)
    (hkernelCompatible : SignalizerCompatible prime actor signalizer homomorphism.ker)
    (hinjective : Set.InjOn homomorphism (actor : Set G)) :
    SignalizerComplete prime actor signalizer ↔
      SignalizerComplete prime (actor.map homomorphism) (mappedSignalizer homomorphism actor signalizer) := by
  constructor
  · exact SignalizerComplete.map prime hprime homomorphism actor signalizer hpgroup hinjective
  · intro hcomplete
    let preimage := (signalizerGenerated (actor.map homomorphism)
      (mappedSignalizer homomorphism actor signalizer)).comap homomorphism
    have hpreimage := SignalizerCompatible.comap prime hprime homomorphism hsurjective actor signalizer
      hpgroup hsignalizer hkernelCompatible _ hcomplete hinjective
    have hpreimageLe : preimage ≤ signalizerGenerated actor signalizer :=
      SignalizerCompatible.le_generated prime hprime actor plane signalizer hplaneLe hpower hplaneCard
        preimage hpreimage
    have hgeneratedLe : signalizerGenerated actor signalizer ≤ preimage := by
      apply Subgroup.map_le_iff_le_comap.mp
      rw [signalizerGenerated_map_eq homomorphism actor signalizer hinjective]
    have heq : preimage = signalizerGenerated actor signalizer := le_antisymm hpreimageLe hgeneratedLe
    change SignalizerCompatible prime actor signalizer (signalizerGenerated actor signalizer)
    change SignalizerCompatible prime actor signalizer preimage at hpreimage
    rw [heq] at hpreimage
    exact hpreimage

theorem signalizer_completion_comap_eq_of_compatible_kernel
    {G : Type u} {H : Type v} [Group G] [Group H] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (homomorphism : G →* H)
    (actor plane : Subgroup G) (signalizer : G → Subgroup G)
    (hplaneLe : plane ≤ actor) (hpower : ∀ member : plane, member ^ prime = 1)
    (hplaneCard : Nat.card plane = prime ^ 2)
    (hkernelCompatible : SignalizerCompatible prime actor signalizer homomorphism.ker)
    (hinjective : Set.InjOn homomorphism (actor : Set G)) :
    (signalizerGenerated (actor.map homomorphism) (mappedSignalizer homomorphism actor signalizer)).comap
      homomorphism = signalizerGenerated actor signalizer := by
  rw [← signalizerGenerated_map_eq homomorphism actor signalizer hinjective]
  exact Subgroup.comap_map_eq_self
    (SignalizerCompatible.le_generated prime hprime actor plane signalizer hplaneLe hpower hplaneCard
      homomorphism.ker hkernelCompatible)

theorem quotient_actor_injOn_of_compatible_kernel
    {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (actor kernel : Subgroup G) [kernel.Normal]
    (signalizer : G → Subgroup G) (hpgroup : IsPGroup prime actor)
    (hcompatible : SignalizerCompatible prime actor signalizer kernel) :
    Set.InjOn (QuotientGroup.mk' kernel) (actor : Set G) := by
  apply injOn_pSubgroup_of_prime_complement_kernel prime hprime (QuotientGroup.mk' kernel)
    (by rw [QuotientGroup.ker_mk']; exact hcompatible.primeComplement) actor hpgroup

theorem signalizer_complete_iff_quotient_complete
    {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (actor plane kernel : Subgroup G) [kernel.Normal]
    (signalizer : G → Subgroup G) (hpgroup : IsPGroup prime actor)
    (hplaneLe : plane ≤ actor) (hpower : ∀ member : plane, member ^ prime = 1)
    (hplaneCard : Nat.card plane = prime ^ 2)
    (hsignalizer : IsSolvableSignalizerFunctor prime actor signalizer)
    (hkernelCompatible : SignalizerCompatible prime actor signalizer kernel) :
    SignalizerComplete prime actor signalizer ↔
      SignalizerComplete prime (actor.map (QuotientGroup.mk' kernel))
        (mappedSignalizer (QuotientGroup.mk' kernel) actor signalizer) := by
  apply signalizer_complete_iff_mapped_complete_of_compatible_kernel prime hprime
    (QuotientGroup.mk' kernel) (QuotientGroup.mk'_surjective kernel) actor plane signalizer hpgroup
      hplaneLe hpower hplaneCard hsignalizer
  · rw [QuotientGroup.ker_mk']
    exact hkernelCompatible
  · exact quotient_actor_injOn_of_compatible_kernel prime hprime actor kernel signalizer hpgroup
      hkernelCompatible

end CFSG.RankThreeEvenClassification.Helpers
