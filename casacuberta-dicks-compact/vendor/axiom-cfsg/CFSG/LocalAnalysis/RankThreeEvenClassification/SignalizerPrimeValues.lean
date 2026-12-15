/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/RankThreeEvenClassification/SignalizerPrimeValues.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.RankThreeEvenClassification.AmbientHallIntersection
public import CFSG.LocalAnalysis.RankThreeEvenClassification.HallFoundations
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerCommonFixed
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerPrimeCompatibility
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerSubgroups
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

universe u

@[expose] def SignalizerPrimeValueCandidate {G : Type u} [Group G]
    (primes : Set ℕ) (actor : Subgroup G) (signalizer : G → Subgroup G)
    (element : G) (subgroup : Subgroup G) : Prop :=
  subgroup ≤ signalizer element ∧ actor ≤ Subgroup.normalizer (subgroup : Set G) ∧
    PrimeSetOrder primes (Nat.card subgroup) ∧
    signalizerCommonFixed actor signalizer ≤ Subgroup.normalizer (subgroup : Set G)

@[expose] noncomputable def primeSetSignalizer {G : Type u} [Group G]
    (primes : Set ℕ) (actor : Subgroup G) (signalizer : G → Subgroup G) (element : G) : Subgroup G :=
  ⨆ subgroup : {candidate : Subgroup G // SignalizerPrimeValueCandidate primes actor signalizer element candidate},
    subgroup.val

theorem primeSetSignalizer_le_value {G : Type u} [Group G]
    (primes : Set ℕ) (actor : Subgroup G) (signalizer : G → Subgroup G) (element : G) :
    primeSetSignalizer primes actor signalizer element ≤ signalizer element := by
  apply iSup_le
  intro subgroup
  exact subgroup.property.1

theorem le_primeSetSignalizer_of_candidate {G : Type u} [Group G]
    (primes : Set ℕ) (actor : Subgroup G) (signalizer : G → Subgroup G)
    (element : G) (subgroup : Subgroup G)
    (hcandidate : SignalizerPrimeValueCandidate primes actor signalizer element subgroup) :
    subgroup ≤ primeSetSignalizer primes actor signalizer element := by
  unfold primeSetSignalizer
  exact le_iSup (fun candidate : {candidate : Subgroup G //
    SignalizerPrimeValueCandidate primes actor signalizer element candidate} => candidate.val)
    ⟨subgroup, hcandidate⟩

theorem primeSetSignalizer_candidate {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (primes : Set ℕ)
    (actor : Subgroup G) (signalizer : G → Subgroup G)
    (hpgroup : IsPGroup prime actor) (hsignalizer : IsSolvableSignalizerFunctor prime actor signalizer)
    (element : G) (hmem : element ∈ actor) (hne : element ≠ 1) :
    SignalizerPrimeValueCandidate primes actor signalizer element
      (primeSetSignalizer primes actor signalizer element) := by
  have hvalue := signalizer_value_compatible prime hprime actor signalizer hsignalizer element hmem hne
  obtain ⟨greatest, hle, hnormalized, horder, hfixedNormalized, hgreatest⟩ :=
    exists_greatest_fixed_normalized_primeSetSubgroup prime hprime actor (signalizer element)
      hpgroup hvalue.normalized hvalue.solvable hvalue.primeComplement primes
  have hfixedEq : signalizerCommonFixed actor signalizer =
      signalizer element ⊓ Subgroup.centralizer (actor : Set G) :=
    signalizerCommonFixed_eq_value_centralizer prime actor actor signalizer hsignalizer le_rfl element hmem hne
  have hcandidate : SignalizerPrimeValueCandidate primes actor signalizer element greatest :=
    ⟨hle, hnormalized, horder, hfixedEq.symm ▸ hfixedNormalized⟩
  have heq : primeSetSignalizer primes actor signalizer element = greatest := by
    apply le_antisymm
    · apply iSup_le
      intro candidate
      exact hgreatest candidate.val candidate.property.1 candidate.property.2.1
        candidate.property.2.2.1 (hfixedEq ▸ candidate.property.2.2.2)
    · exact le_primeSetSignalizer_of_candidate primes actor signalizer element greatest hcandidate
  rw [heq]
  exact hcandidate

theorem primeSetSignalizer_primeSetOrder {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (primes : Set ℕ)
    (actor : Subgroup G) (signalizer : G → Subgroup G)
    (hpgroup : IsPGroup prime actor) (hsignalizer : IsSolvableSignalizerFunctor prime actor signalizer)
    (element : G) (hmem : element ∈ actor) (hne : element ≠ 1) :
    PrimeSetOrder primes (Nat.card (primeSetSignalizer primes actor signalizer element)) :=
  (primeSetSignalizer_candidate prime hprime primes actor signalizer hpgroup hsignalizer element hmem hne).2.2.1

theorem primeSetSignalizer_normalized {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (primes : Set ℕ)
    (actor : Subgroup G) (signalizer : G → Subgroup G)
    (hpgroup : IsPGroup prime actor) (hsignalizer : IsSolvableSignalizerFunctor prime actor signalizer)
    (element : G) (hmem : element ∈ actor) (hne : element ≠ 1) :
    actor ≤ Subgroup.normalizer (primeSetSignalizer primes actor signalizer element : Set G) :=
  (primeSetSignalizer_candidate prime hprime primes actor signalizer hpgroup hsignalizer element hmem hne).2.1

theorem primeSetSignalizer_common_fixed_normalized {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (primes : Set ℕ)
    (actor : Subgroup G) (signalizer : G → Subgroup G)
    (hpgroup : IsPGroup prime actor) (hsignalizer : IsSolvableSignalizerFunctor prime actor signalizer)
    (element : G) (hmem : element ∈ actor) (hne : element ≠ 1) :
    signalizerCommonFixed actor signalizer ≤
      Subgroup.normalizer (primeSetSignalizer primes actor signalizer element : Set G) :=
  (primeSetSignalizer_candidate prime hprime primes actor signalizer hpgroup hsignalizer element hmem hne).2.2.2

end CFSG.RankThreeEvenClassification.Helpers
