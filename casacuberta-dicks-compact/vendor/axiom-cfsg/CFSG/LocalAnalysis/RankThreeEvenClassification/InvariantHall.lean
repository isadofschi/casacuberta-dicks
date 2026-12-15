/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/RankThreeEvenClassification/InvariantHall.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.RankThreeEvenClassification.HallConjugacy
public import CFSG.LocalAnalysis.RankThreeEvenClassification.HallContainment
public import CFSG.LocalAnalysis.RankThreeEvenClassification.HallFoundations
public import CFSG.LocalAnalysis.RankThreeEvenClassification.HallTransport
public import CFSG.LocalAnalysis.RankThreeEvenClassification.InvariantConjugacy
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SemidirectHall
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerImages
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

universe u v

theorem exists_invariant_hall_containing {actor : Type u} {acted : Type v}
    [Group actor] [Group acted] [Finite actor] [Finite acted] [Group.IsSolvable acted]
    [MulDistribMulAction actor acted]
    (prime : ℕ) (hprime : prime.Prime) (hpgroup : IsPGroup prime actor)
    (hcomplement : ¬prime ∣ Nat.card acted) (primes : Set ℕ)
    (subgroup : Subgroup acted) (horder : PrimeSetOrder primes (Nat.card subgroup))
    (hinvariant : ∀ member : actor,
      subgroup.map (MulDistribMulAction.toMonoidHom acted member) = subgroup) :
    ∃ hall : Subgroup acted, HallFor primes hall ∧ subgroup ≤ hall ∧
      ∀ member : actor, hall.map (MulDistribMulAction.toMonoidHom acted member) = hall := by
  have : Fact prime.Prime := ⟨hprime⟩
  have : Group.IsNilpotent actor := hpgroup.isNilpotent
  let action := MulDistribMulAction.toMulAut actor acted
  let extension := SemidirectProduct acted actor action
  have : Finite extension := Finite.of_equiv (acted × actor) SemidirectProduct.equivProd.symm
  have : Group.IsSolvable extension := Group.isSolvable_of_ker_le_range
    (SemidirectProduct.inl : acted →* extension) (SemidirectProduct.rightHom : extension →* actor)
    (le_of_eq SemidirectProduct.range_inl_eq_ker_rightHom.symm)
  let extendedPrimes := primes ∪ {prime}
  let initial := invariantSemidirectSubgroup action subgroup hinvariant
  have hinitialOrder : PrimeSetOrder extendedPrimes (Nat.card initial) := by
    rw [invariant_semidirect_subgroup_card action subgroup hinvariant]
    apply PrimeSetOrder.mul
    · intro divisor hdivisor hdiv
      exact Or.inl (horder divisor hdivisor hdiv)
    · obtain ⟨dimension, hcard⟩ := hpgroup.exists_card_eq
      rw [hcard]
      exact PrimeSetOrder.prime_pow extendedPrimes prime hprime (Or.inr rfl) dimension
  obtain ⟨extensionHall, hextensionHall, hinitialLe⟩ :=
    hall_containment_of_solvable extendedPrimes initial hinitialOrder
  have hactorLe : ∀ member : actor, (SemidirectProduct.inr member : extension) ∈ extensionHall := by
    intro member
    apply hinitialLe
    change (SemidirectProduct.inr member : extension).left ∈ subgroup
    simp
  let hall := extensionHall.comap (SemidirectProduct.inl : acted →* extension)
  have hhall : HallFor primes hall := by
    constructor
    · have hcardDiv : Nat.card hall ∣ Nat.card extensionHall := by
        have hle : hall.map (SemidirectProduct.inl : acted →* extension) ≤ extensionHall :=
          Subgroup.map_le_iff_le_comap.mpr le_rfl
        have hdiv := Subgroup.card_dvd_of_le hle
        rw [Subgroup.card_map_of_injective SemidirectProduct.inl_injective] at hdiv
        exact hdiv
      intro divisor hdivisor hdiv
      obtain hmem | heq := hextensionHall.1 divisor hdivisor (hdiv.trans hcardDiv)
      · exact hmem
      · have hequal : divisor = prime := heq
        exact False.elim (hcomplement (hequal ▸ hdiv.trans hall.card_subgroup_dvd_card))
    · intro divisor hdivisor hdiv
      have hindex : hall.index = extensionHall.index :=
        semidirect_subgroup_index action extensionHall hactorLe
      have hnotMem := hextensionHall.2 divisor hdivisor (hindex ▸ hdiv)
      exact fun hmem => hnotMem (Or.inl hmem)
  refine ⟨hall, hhall, ?_, semidirect_comap_inl_invariant action extensionHall hactorLe⟩
  intro element helement
  apply hinitialLe
  change (SemidirectProduct.inl element : extension).left ∈ subgroup
  simpa only [SemidirectProduct.left_inl] using helement

theorem exists_invariant_hall {actor : Type u} {acted : Type v}
    [Group actor] [Group acted] [Finite actor] [Finite acted] [Group.IsSolvable acted]
    [MulDistribMulAction actor acted]
    (prime : ℕ) (hprime : prime.Prime) (hpgroup : IsPGroup prime actor)
    (hcomplement : ¬prime ∣ Nat.card acted) (primes : Set ℕ) :
    ∃ hall : Subgroup acted, HallFor primes hall ∧
      ∀ member : actor, hall.map (MulDistribMulAction.toMonoidHom acted member) = hall := by
  obtain ⟨hall, hhall, _, hinvariant⟩ := exists_invariant_hall_containing prime hprime hpgroup
    hcomplement primes (⊥ : Subgroup acted)
    (by rw [Subgroup.card_bot]; exact PrimeSetOrder.one primes)
    (by intro member; exact Subgroup.map_bot _)
  exact ⟨hall, hhall, hinvariant⟩

theorem exists_fixed_conjugator_of_invariant_halls {actor : Type u} {acted : Type v}
    [Group actor] [Group acted] [Finite acted] [Group.IsSolvable acted]
    [MulDistribMulAction actor acted]
    (prime : ℕ) (hprime : prime.Prime) (hpgroup : IsPGroup prime actor)
    (hcomplement : ¬prime ∣ Nat.card acted) (primes : Set ℕ)
    (first second : Subgroup acted) (hfirst : HallFor primes first) (hsecond : HallFor primes second)
    (hfirstInvariant : ∀ member : actor,
      first.map (MulDistribMulAction.toMonoidHom acted member) = first)
    (hsecondInvariant : ∀ member : actor,
      second.map (MulDistribMulAction.toMonoidHom acted member) = second) :
    ∃ conjugator : acted, (∀ member : actor, member • conjugator = conjugator) ∧
      first.map (MulAut.conj conjugator).toMonoidHom = second :=
  exists_fixed_conjugator_of_pGroup_prime_complement_action prime hprime hpgroup hcomplement
    first second hfirstInvariant hsecondInvariant (hall_conjugacy_of_solvable primes first second hfirst hsecond)

end CFSG.RankThreeEvenClassification.Helpers
