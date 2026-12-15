/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/LargeEvenClassification/AbelianCoordinates.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.LargeEvenClassification.AbelianGeneratorRank
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniExact
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Module.StablyFree.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Echelon.Zsqrtd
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
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.LargeEvenClassification.Helpers

universe groupUniverse indexUniverse

def piPowerKernelEquiv {Index : Type indexUniverse} (Factors : Index → Type groupUniverse)
    [∀ index, CommGroup (Factors index)] (prime : ℕ) :
    (powMonoidHom prime : ((index : Index) → Factors index) →* _).ker ≃*
      ((index : Index) → (powMonoidHom prime : Factors index →* _).ker) := {
  toFun := fun element index => ⟨element.val index, by
    change element.val index ^ prime = 1
    exact congrArg (fun entry : (index : Index) → Factors index => entry index)
      (show element.val ^ prime = 1 from element.property)⟩
  invFun := fun element => ⟨fun index => (element index).val, by
    change (fun index => (element index).val) ^ prime = 1
    exact funext (fun index => (element index).property)⟩
  left_inv := fun _ => rfl
  right_inv := fun _ => rfl
  map_mul' := fun _ _ => rfl }

theorem prime_power_cyclic_product_generator_rank {Index : Type indexUniverse} [Fintype Index]
    {prime : ℕ} (hprime : prime.Prime) (exponent : Index → ℕ)
    (hpositive : ∀ index, 0 < exponent index) :
    pGeneratorRank prime ((index : Index) → Multiplicative (ZMod (prime ^ exponent index))) =
      Fintype.card Index := by
  let : ∀ index, NeZero (prime ^ exponent index) := fun index =>
    ⟨pow_ne_zero _ hprime.ne_zero⟩
  let Factors := fun index => Multiplicative (ZMod (prime ^ exponent index))
  have hfactorCard : ∀ index, Nat.card (Factors index) = prime ^ exponent index := by
    intro index
    rw [Nat.card_congr Multiplicative.ofAdd.symm, Nat.card_eq_fintype_card]
    exact ZMod.card _
  have hpgroup : IsPGroup prime ((index : Index) → Factors index) := by
    apply IsPGroup.of_card (n := ∑ index, exponent index)
    rw [Nat.card_pi]
    simp only [hfactorCard]
    exact Finset.prod_pow_eq_pow_sum Finset.univ exponent prime
  have hkernelCard : ∀ index,
      Nat.card (powMonoidHom prime : Factors index →* Factors index).ker = prime := by
    intro index
    rw [IsCyclic.card_powMonoidHom_ker, hfactorCard]
    exact Nat.gcd_eq_right (dvd_pow_self _ (Nat.ne_zero_of_lt (hpositive index)))
  unfold pGeneratorRank
  rw [commutative_frattini_card_eq_power_kernel hprime hpgroup,
    Nat.card_congr (piPowerKernelEquiv Factors prime).toEquiv, Nat.card_pi]
  simp only [hkernelCard, Finset.prod_const, Finset.card_univ]
  exact Nat.log_pow hprime.one_lt _

theorem commutative_pGroup_coordinates {Ambient : Type groupUniverse} [CommGroup Ambient]
    [Finite Ambient] {prime : ℕ} (hprime : prime.Prime) (hpgroup : IsPGroup prime Ambient) :
    ∃ (Index : Type) (_ : Fintype Index) (exponent : Index → ℕ),
      (∀ index, 0 < exponent index) ∧
      Nonempty (Ambient ≃* ((index : Index) → Multiplicative (ZMod (prime ^ exponent index)))) ∧
      Fintype.card Index = pGeneratorRank prime Ambient := by
  classical
  let : Fact prime.Prime := ⟨hprime⟩
  obtain ⟨Index, finiteIndex, orders, horders, ⟨equivalence⟩⟩ :=
    CommGroup.equiv_prod_multiplicative_zmod_of_finite Ambient
  let := finiteIndex
  let Factors := fun index => Multiplicative (ZMod (orders index))
  let : ∀ index, NeZero (orders index) := fun index => ⟨by have := horders index; omega⟩
  have hproductGroup := hpgroup.of_surjective equivalence.toMonoidHom equivalence.surjective
  have hfactorGroup : ∀ index, IsPGroup prime (Factors index) := by
    intro index
    apply hproductGroup.of_surjective (Pi.evalMonoidHom Factors index)
    intro element
    exact ⟨Function.update (fun index => (1 : Factors index)) index element, by simp⟩
  have hfactorCard : ∀ index, Nat.card (Factors index) = orders index := by
    intro index
    rw [Nat.card_congr Multiplicative.ofAdd.symm, Nat.card_eq_fintype_card]
    exact ZMod.card _
  obtain ⟨exponent, hexponent⟩ := Classical.axiomOfChoice (fun index =>
    (hfactorGroup index).exists_card_eq)
  have hordersPower : ∀ index, orders index = prime ^ exponent index := by
    intro index
    exact (hfactorCard index).symm.trans (hexponent index)
  have hpositive : ∀ index, 0 < exponent index := by
    intro index
    by_contra hzero
    have heq : exponent index = 0 := by omega
    have hlarge := horders index
    rw [hordersPower index, heq, pow_zero] at hlarge
    omega
  let factorEquivalence : ∀ index, Factors index ≃*
      Multiplicative (ZMod (prime ^ exponent index)) := fun index => by
    rw [← hordersPower index]
  let coordinates := equivalence.trans (MulEquiv.piCongrRight factorEquivalence)
  refine ⟨Index, finiteIndex, exponent, hpositive, ⟨coordinates⟩, ?_⟩
  rw [pGeneratorRank_mulEquiv hprime hpgroup coordinates,
    prime_power_cyclic_product_generator_rank hprime exponent hpositive]

def dependentPiReindex {Index : Type indexUniverse} {NewIndex : Type}
    (Factors : Index → Type groupUniverse) [∀ index, Mul (Factors index)]
    (equivalence : Index ≃ NewIndex) :
    ((index : Index) → Factors index) ≃* ((index : NewIndex) → Factors (equivalence.symm index)) := {
  toEquiv := Equiv.piCongrLeft' Factors equivalence
  map_mul' := fun _ _ => rfl }

def dependentPiPair (Factors : Fin 2 → Type groupUniverse) [∀ index, Mul (Factors index)] :
    ((index : Fin 2) → Factors index) ≃* Factors 0 × Factors 1 := {
  toEquiv := piFinTwoEquiv Factors
  map_mul' := fun _ _ => rfl }

theorem commutative_pGroup_rank_two_coordinates {Ambient : Type groupUniverse} [CommGroup Ambient]
    [Finite Ambient] {prime : ℕ} (hprime : prime.Prime) (hpgroup : IsPGroup prime Ambient)
    (hrank : pGeneratorRank prime Ambient ≤ 2) :
    IsCyclic Ambient ∨ ∃ upper lower : ℕ, 0 < lower ∧ lower ≤ upper ∧
      Nonempty (Ambient ≃* Multiplicative (ZMod (prime ^ upper)) ×
        Multiplicative (ZMod (prime ^ lower))) := by
  classical
  obtain ⟨Index, finiteIndex, exponent, hpositive, ⟨coordinates⟩, hcard⟩ :=
    commutative_pGroup_coordinates hprime hpgroup
  let := finiteIndex
  let : ∀ index, NeZero (prime ^ exponent index) := fun index =>
    ⟨pow_ne_zero _ hprime.ne_zero⟩
  let Factors := fun index => Multiplicative (ZMod (prime ^ exponent index))
  have hcardBound : Fintype.card Index ≤ 2 := hcard.trans_le hrank
  by_cases hsmall : Fintype.card Index ≤ 1
  · left
    have hcases : Fintype.card Index = 0 ∨ Fintype.card Index = 1 := by omega
    rcases hcases with hzero | hone
    · let : IsEmpty Index := Fintype.card_eq_zero_iff.mp hzero
      exact isCyclic_of_injective coordinates.toMonoidHom coordinates.injective
    · let : Unique Index := Classical.choice (Fintype.card_eq_one_iff_nonempty_unique.mp hone)
      let evaluation := MulEquiv.piUnique Factors
      exact isCyclic_of_injective (evaluation.toMonoidHom.comp coordinates.toMonoidHom)
        (evaluation.injective.comp coordinates.injective)
  · right
    have htwo : Fintype.card Index = 2 := by omega
    let indexing := Fintype.equivFinOfCardEq htwo
    let first := exponent (indexing.symm 0)
    let second := exponent (indexing.symm 1)
    let pairCoordinates : Ambient ≃* Multiplicative (ZMod (prime ^ first)) ×
        Multiplicative (ZMod (prime ^ second)) :=
      coordinates.trans ((dependentPiReindex Factors indexing).trans
        (dependentPiPair (fun index => Factors (indexing.symm index))))
    rcases le_total second first with hordered | hordered
    · exact ⟨first, second, hpositive _, hordered, ⟨pairCoordinates⟩⟩
    · exact ⟨second, first, hpositive _, hordered, ⟨pairCoordinates.trans MulEquiv.prodComm⟩⟩

end CFSG.LargeEvenClassification.Helpers
