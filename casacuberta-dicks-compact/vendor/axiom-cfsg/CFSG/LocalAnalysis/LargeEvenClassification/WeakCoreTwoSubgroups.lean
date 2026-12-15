/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/WeakCoreTwoSubgroups.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.Helpers
public import CFSG.LocalAnalysis.LargeEvenClassification.InvariantKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.NormalElementary
public import CFSG.LocalAnalysis.LargeEvenClassification.PGroupHyperplaneGeneration
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
public import CFSG.LocalAnalysis.LargeEvenClassification.WeakCore
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.OrderForm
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
public import Mathlib.Algebra.Module.StablyFree.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Geometry.Euclidean.Volume.Basic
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
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Monotonicity.Lemmas
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open CFSG.Open

namespace CFSG.LargeEvenClassification.Helpers

universe groupUniverse

theorem elementary_pRank_card {Ambient : Type groupUniverse} [Group Ambient] [Finite Ambient]
    {prime rank : ℕ} (hprime : 1 < prime) (Elementary : Subgroup Ambient)
    (helementary : IsElemAbelian prime Elementary) (hcard : Nat.card Elementary = prime ^ rank) :
    pRank prime Elementary = rank := by
  have hlower : rank ≤ pRank prime Elementary := by
    apply le_csSup
    · refine ⟨Nat.card Ambient, ?_⟩
      rintro otherRank ⟨OtherElementary, _, _, hotherCard⟩
      exact rank_exponent_le_card hprime OtherElementary hotherCard
    · exact ⟨Elementary, le_rfl, helementary, hcard⟩
  obtain ⟨Witness, hle, _, hwitnessCard⟩ := pRank_witness hprime Elementary
  have hcardBound := Nat.card_le_card_of_injective (Subgroup.inclusion hle)
    (Subgroup.inclusion_injective hle)
  rw [hwitnessCard, hcard] at hcardBound
  exact le_antisymm ((Nat.pow_le_pow_iff_right hprime).mp hcardBound) hlower

theorem elementary_hyperplane_rank_lower {Ambient : Type groupUniverse} [Group Ambient]
    [Finite Ambient] {prime rank : ℕ} (hprime : prime.Prime) (Elementary : Subgroup Ambient)
    (helementary : IsElemAbelian prime Elementary) (hcard : Nat.card Elementary = prime ^ rank)
    (Fixers : Subgroup Elementary) (hindex : Fixers.index ≤ prime) :
    rank ≤ pRank prime (Fixers.map Elementary.subtype) + 1 := by
  let : Fact prime.Prime := ⟨hprime⟩
  have hpgroup : IsPGroup prime Fixers := (IsPGroup.of_card hcard).to_subgroup Fixers
  obtain ⟨fixerRank, hfixerCard⟩ := hpgroup.exists_card_eq
  have hmapCard : Nat.card (Fixers.map Elementary.subtype) = prime ^ fixerRank :=
    (Nat.card_congr (Fixers.equivMapOfInjective Elementary.subtype Subtype.val_injective).toEquiv).symm.trans
      hfixerCard
  have hmapElementary : IsElemAbelian prime (Fixers.map Elementary.subtype) := by
    apply elementary_subgroup_of_le Elementary (Fixers.map Elementary.subtype) helementary
    intro element helement
    obtain ⟨source, _, rfl⟩ := helement
    exact source.property
  have hformula := Fixers.index_mul_card
  rw [hfixerCard, hcard] at hformula
  have hpower : prime ^ rank ≤ prime ^ (fixerRank + 1) := by
    rw [← hformula, pow_succ]
    exact (Nat.mul_le_mul_right (prime ^ fixerRank) hindex).trans_eq (mul_comm _ _)
  rw [elementary_pRank_card hprime.one_lt _ hmapElementary hmapCard]
  exact (Nat.pow_le_pow_iff_right hprime.one_lt).mp hpower

theorem normalized_two_subgroup_le_weak_core {Ambient : Type groupUniverse} [Group Ambient]
    [Finite Ambient] {prime rank : ℕ} (hprime : prime.Prime) (hodd : prime ≠ 2)
    (Parent Elementary TwoSubgroup : Subgroup Ambient)
    (helementary : IsElemAbelian prime Elementary) (hcard : Nat.card Elementary = prime ^ rank)
    (hrank : 4 ≤ rank) (helementaryLe : Elementary ≤ Parent)
    (hpgroup : IsPGroup 2 TwoSubgroup)
    (hstable : ∀ conjugator : Elementary, ∀ element : Ambient, element ∈ TwoSubgroup →
      conjugator.val * element * conjugator.val⁻¹ ∈ TwoSubgroup) :
    TwoSubgroup ≤ weakTwoGeneratedPCore prime Parent := by
  let : CommGroup Elementary := { (inferInstance : Group Elementary) with
    mul_comm := @mul_comm' Elementary _ helementary.1 }
  let action := invariantSubgroupConjugation Elementary.subtype TwoSubgroup hstable
  have hexponent : ∀ element : Elementary, element ^ prime = 1 := by
    intro element
    apply Subtype.ext
    exact helementary.2 element element.property
  have hgenerates := pGroup_hyperplane_fixed_generation hprime Nat.prime_two hodd
    (IsPGroup.of_card hcard) hexponent hpgroup action
  have helementaryRank : 3 ≤ pRank prime Elementary := by
    rw [elementary_pRank_card hprime.one_lt Elementary helementary hcard]
    omega
  have hspanLe : hyperplaneFixedSpan prime action ≤
      (weakTwoGeneratedPCore prime Parent).comap TwoSubgroup.subtype := by
    apply iSup_le
    intro Fixers element helement
    let Mapped := Fixers.val.map Elementary.subtype
    have hmappedLe : Mapped ≤ Elementary := by
      intro entry hentry
      obtain ⟨source, _, rfl⟩ := hentry
      exact source.property
    have hmappedRank : 2 ≤ pRank prime Mapped := by
      have hrankBound := elementary_hyperplane_rank_lower hprime Elementary helementary hcard
        Fixers.val Fixers.property
      change rank ≤ pRank prime Mapped + 1 at hrankBound
      omega
    have hnormalizer := elementary_normalizer_le_weak_core hprime.one_lt Parent Elementary Mapped
      helementary hmappedLe helementaryLe hmappedRank helementaryRank
    apply hnormalizer
    apply Subgroup.centralizer_le_normalizer
    apply Subgroup.mem_centralizer_iff.mpr
    intro fixer hfixer
    obtain ⟨source, hsource, rfl⟩ := hfixer
    have hfixed := congrArg (fun entry : TwoSubgroup => entry.val) (helement ⟨source, hsource⟩)
    change source.val * element.val * source.val⁻¹ = element.val at hfixed
    exact mul_inv_eq_iff_eq_mul.mp hfixed
  rw [hgenerates] at hspanLe
  intro element helement
  exact hspanLe (Subgroup.mem_top (⟨element, helement⟩ : TwoSubgroup))

end CFSG.LargeEvenClassification.Helpers
