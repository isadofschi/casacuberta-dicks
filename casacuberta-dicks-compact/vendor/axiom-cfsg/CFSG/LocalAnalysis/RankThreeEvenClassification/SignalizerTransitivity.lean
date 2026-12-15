/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/RankThreeEvenClassification/SignalizerTransitivity.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerIntersectionGrowth
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerPrimeCompatibility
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

theorem signalizer_prime_compatible_transitivity
    {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (subgroupPrime : ℕ) (hsubgroupPrime : subgroupPrime.Prime)
    (actor : Subgroup G) (signalizer : G → Subgroup G)
    (hsignalizer : IsSolvableSignalizerFunctor prime actor signalizer)
    (hcomm : IsMulCommutative actor) (hpower : ∀ member : actor, member ^ prime = 1)
    (hcard : Nat.card actor = prime ^ 3) (initialFirst initialSecond : Subgroup G)
    (hinitialFirst : Maximal (SignalizerPrimeCompatible prime subgroupPrime actor signalizer) initialFirst)
    (hinitialSecond : Maximal (SignalizerPrimeCompatible prime subgroupPrime actor signalizer) initialSecond) :
    CommonFixedConjugate actor signalizer initialFirst initialSecond := by
  classical
  by_contra hinitial
  let badPairs := {pair : Subgroup G × Subgroup G //
    Maximal (SignalizerPrimeCompatible prime subgroupPrime actor signalizer) pair.1 ∧
    Maximal (SignalizerPrimeCompatible prime subgroupPrime actor signalizer) pair.2 ∧
    ¬CommonFixedConjugate actor signalizer pair.1 pair.2}
  have : Nonempty badPairs := ⟨⟨(initialFirst, initialSecond), hinitialFirst, hinitialSecond, hinitial⟩⟩
  obtain ⟨largestPair, hsizeMaximal⟩ := Finite.exists_max
    (fun pair : badPairs => Nat.card (pair.1.1 ⊓ pair.1.2 : Subgroup G))
  let first := largestPair.1.1
  let second := largestPair.1.2
  let lower := first ⊓ second
  have hfirst : Maximal (SignalizerPrimeCompatible prime subgroupPrime actor signalizer) first :=
    largestPair.2.1
  have hsecond : Maximal (SignalizerPrimeCompatible prime subgroupPrime actor signalizer) second :=
    largestPair.2.2.1
  have hnotConjugate : ¬CommonFixedConjugate actor signalizer first second := largestPair.2.2.2
  have hfirstStrict : first ⊓ second < first := by
    apply lt_of_le_of_ne inf_le_left
    intro heq
    have hle : first ≤ second := by
      rw [← heq]
      exact inf_le_right
    have hequal := hfirst.eq_of_le hsecond.1 hle
    apply hnotConjugate
    rw [hequal]
    exact CommonFixedConjugate.refl actor signalizer second
  have hsecondStrict : first ⊓ second < second := by
    apply lt_of_le_of_ne inf_le_right
    intro heq
    have hle : second ≤ first := by
      rw [← heq]
      exact inf_le_left
    have hequal := hsecond.eq_of_le hfirst.1 hle
    apply hnotConjugate
    rw [hequal]
    exact CommonFixedConjugate.refl actor signalizer first
  have hlargerConjugate : ∀ left right : Subgroup G,
      Maximal (SignalizerPrimeCompatible prime subgroupPrime actor signalizer) left →
      Maximal (SignalizerPrimeCompatible prime subgroupPrime actor signalizer) right →
      Nat.card lower < Nat.card (left ⊓ right : Subgroup G) →
        CommonFixedConjugate actor signalizer left right := by
    intro left right hleft hright hlarger
    by_contra hnot
    have hbounded := hsizeMaximal ⟨(left, right), hleft, hright, hnot⟩
    change Nat.card (left ⊓ right : Subgroup G) ≤ Nat.card lower at hbounded
    omega
  obtain ⟨conjugator, hconjugator, maximal, hmaximal, hfirstGrowth, hsecondGrowth⟩ :=
    signalizer_prime_compatible_intersection_growth prime hprime subgroupPrime hsubgroupPrime
      actor signalizer hsignalizer hcomm hpower hcard first second hfirst.1 hsecond.1
        hfirstStrict hsecondStrict
  have hfirstConjugateMaximal := maximal_signalizer_prime_compatible_conjugate prime subgroupPrime
    actor signalizer hsignalizer first hfirst conjugator hconjugator
  have hfirstMaximalConjugate := hlargerConjugate _ _ hfirstConjugateMaximal hmaximal
    (subgroup_card_lt_of_lt _ _ hfirstGrowth)
  have hsecondMaximalConjugate := hlargerConjugate _ _ hsecond hmaximal
    (subgroup_card_lt_of_lt _ _ hsecondGrowth)
  have hfirstOwnConjugate : CommonFixedConjugate actor signalizer first
      (first.map (MulAut.conj conjugator).toMonoidHom) := ⟨conjugator, hconjugator, rfl⟩
  apply hnotConjugate
  exact CommonFixedConjugate.trans actor signalizer first maximal second
    (CommonFixedConjugate.trans actor signalizer first _ maximal hfirstOwnConjugate hfirstMaximalConjugate)
    (CommonFixedConjugate.symm actor signalizer second maximal hsecondMaximalConjugate)

end CFSG.RankThreeEvenClassification.Helpers
