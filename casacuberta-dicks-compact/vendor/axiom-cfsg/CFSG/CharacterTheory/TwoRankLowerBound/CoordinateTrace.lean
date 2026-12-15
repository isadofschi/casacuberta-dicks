/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/CoordinateTrace.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteSummandCoordinates
public import CFSG.CharacterTheory.TwoRankLowerBound.GroupAlgebraUnitResidue
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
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
public import Std.Tactic.BVDecide.Normalize.Prop

public section

open scoped BigOperators Classical

namespace CFSG.TwoRankLowerBound.Helpers

@[expose] noncomputable def supportedCoordinatesEquiv {ring index : Type*} [Ring ring]
    (vector : index → Type*) [∀ label, AddCommGroup (vector label)]
    [∀ label, Module ring (vector label)] (support : Set index) :
    supportedCoordinateSubmodule (ring := ring) vector support ≃ₗ[ring]
      (∀ label : support, vector label.val) where
  toFun := fun value label => value.val label.val
  invFun := fun value => ⟨fun label => if hmember : label ∈ support then value ⟨label, hmember⟩ else 0,
    fun label hnot => dite_eq_right hnot⟩
  left_inv := by
    intro value
    apply Subtype.ext
    funext label
    by_cases hmember : label ∈ support
    · simp only [dite_eq_left hmember]
    · simpa only [dite_eq_right hmember] using (value.property label hmember).symm
  right_inv := by
    intro value
    funext label
    simp only [dite_eq_left label.property]
  map_add' := by intros; rfl
  map_smul' := by intros; rfl

@[expose] noncomputable def coordinatewiseEndomorphism {ring index : Type*} [Semiring ring]
    (vector : index → Type*) [∀ label, AddCommMonoid (vector label)]
    [∀ label, Module ring (vector label)] (operator : ∀ label, Module.End ring (vector label)) :
    Module.End ring (∀ label, vector label) :=
  LinearMap.pi (fun label => (operator label).comp (LinearMap.proj label))

theorem coordinatewiseEndomorphism_apply {ring index : Type*} [Semiring ring]
    (vector : index → Type*) [∀ label, AddCommMonoid (vector label)]
    [∀ label, Module ring (vector label)] (operator : ∀ label, Module.End ring (vector label))
    (value : ∀ label, vector label) (label : index) :
    coordinatewiseEndomorphism vector operator value label = operator label (value label) := rfl

theorem coordinatewiseEndomorphism_trace {ring index : Type*} [CommRing ring] [Fintype index]
    (vector : index → Type*) [∀ label, AddCommGroup (vector label)]
    [∀ label, Module ring (vector label)] [∀ label, Module.Free ring (vector label)]
    [∀ label, Module.Finite ring (vector label)]
    (operator : ∀ label, Module.End ring (vector label)) :
    LinearMap.trace ring (∀ label, vector label) (coordinatewiseEndomorphism vector operator) =
      ∑ label, LinearMap.trace ring (vector label) (operator label) := by
  have hexpansion : coordinatewiseEndomorphism vector operator =
      ∑ label, (LinearMap.single ring vector label).comp
        ((operator label).comp (LinearMap.proj label)) := by
    apply LinearMap.ext
    intro value
    funext label
    simp [LinearMap.sum_apply, coordinatewiseEndomorphism_apply]
  rw [hexpansion, map_sum]
  apply Finset.sum_congr rfl
  intro label _
  rw [LinearMap.trace_comp_comm']
  congr 1
  apply LinearMap.ext
  intro value
  simp

@[expose] noncomputable def coordinatewiseSupportedEndomorphism {ring index : Type*} [Ring ring]
    (vector : index → Type*) [∀ label, AddCommGroup (vector label)]
    [∀ label, Module ring (vector label)] (support : Set index)
    (operator : ∀ label, Module.End ring (vector label)) :
    Module.End ring (supportedCoordinateSubmodule (ring := ring) vector support) :=
  { toFun := fun value => ⟨coordinatewiseEndomorphism vector operator value.val, by
      intro label hnot
      simp only [coordinatewiseEndomorphism_apply, value.property label hnot, map_zero]⟩
    map_add' := by intros; apply Subtype.ext; exact map_add _ _ _
    map_smul' := by intros; apply Subtype.ext; exact LinearMap.map_smul _ _ _ }

theorem coordinatewiseSupportedEndomorphism_trace {ring index : Type*}
    [CommRing ring] [Fintype index] (vector : index → Type*)
    [∀ label, AddCommGroup (vector label)] [∀ label, Module ring (vector label)]
    [∀ label, Module.Free ring (vector label)] [∀ label, Module.Finite ring (vector label)]
    (support : Set index) (operator : ∀ label, Module.End ring (vector label)) :
    LinearMap.trace ring (supportedCoordinateSubmodule (ring := ring) vector support)
      (coordinatewiseSupportedEndomorphism vector support operator) =
      ∑ label : support, LinearMap.trace ring (vector label.val) (operator label.val) := by
  let equivalence := supportedCoordinatesEquiv (ring := ring) vector support
  have hconjugate : equivalence.conj (coordinatewiseSupportedEndomorphism vector support operator) =
      coordinatewiseEndomorphism (fun label : support => vector label.val)
        (fun label => operator label.val) := by
    apply LinearMap.ext
    intro value
    funext label
    simp [LinearEquiv.conj_apply_apply, equivalence, supportedCoordinatesEquiv,
      coordinatewiseSupportedEndomorphism, coordinatewiseEndomorphism_apply]
  rw [← LinearMap.trace_conj' _ equivalence, hconjugate, coordinatewiseEndomorphism_trace]

theorem groupAlgebra_leftMultiplication_trace {ring group : Type*} [CommRing ring]
    [Group group] [Finite group] (value : MonoidAlgebra ring group) :
    LinearMap.trace ring (MonoidAlgebra ring group)
      (Algebra.lmul ring (MonoidAlgebra ring group) value) = Nat.card group • value.coeff 1 := by
  let := Fintype.ofFinite group
  rw [LinearMap.trace_eq_matrix_trace ring (MonoidAlgebra.basis group ring), Matrix.trace]
  change (∑ element : group, LinearMap.toMatrix (MonoidAlgebra.basis group ring)
    (MonoidAlgebra.basis group ring) (Algebra.lmul ring (MonoidAlgebra ring group) value)
    element element) = _
  simp only [groupAlgebra_leftMultiplicationMatrix_apply, mul_inv_cancel]
  simp [Nat.card_eq_fintype_card]

theorem groupAlgebra_nonidentity_translation_trace {ring group : Type*} [CommRing ring]
    [Group group] [Finite group] (element : group) (hnonidentity : element ≠ 1) :
    LinearMap.trace ring (MonoidAlgebra ring group)
      (Algebra.lmul ring (MonoidAlgebra ring group) (MonoidAlgebra.single element 1)) = 0 := by
  rw [groupAlgebra_leftMultiplication_trace]
  simp [MonoidAlgebra.coeff_single, Ne.symm hnonidentity]

end CFSG.TwoRankLowerBound.Helpers
