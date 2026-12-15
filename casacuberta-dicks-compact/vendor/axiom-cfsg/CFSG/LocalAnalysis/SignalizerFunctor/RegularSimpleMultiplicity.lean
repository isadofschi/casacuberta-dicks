/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/RegularSimpleMultiplicity.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.LocalAnalysis.SignalizerFunctor.RegularCharacterValues
public import CFSG.LocalAnalysis.SignalizerFunctor.SimpleGroupAlgebraHomDimensions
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
public import Mathlib.RepresentationTheory.AlgebraRepresentation.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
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
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.HopfAlgebra.Basic

public section

universe groupUniverse indexUniverse

namespace CFSG.SignalizerFunctor.Helpers

theorem finite_group_algebra_submodule_finiteDimensional
    {GroupType : Type groupUniverse} [Group GroupType] [Finite GroupType]
    (submodule : Submodule (MonoidAlgebra ℂ GroupType) (MonoidAlgebra ℂ GroupType)) :
    FiniteDimensional ℂ submodule := by
  let : Fintype GroupType := Fintype.ofFinite GroupType
  let : FiniteDimensional ℂ (MonoidAlgebra ℂ GroupType) := Module.Finite.of_basis (MonoidAlgebra.basis GroupType ℂ)
  exact Module.Finite.equiv ((Submodule.restrictScalarsEquiv ℂ (MonoidAlgebra ℂ GroupType)
    (MonoidAlgebra ℂ GroupType) submodule).restrictScalars ℂ)

theorem regular_simple_summand_multiplicity
    {GroupType : Type groupUniverse} [Group GroupType] [Finite GroupType]
    {IndexType : Type indexUniverse} [Fintype IndexType] [DecidableEq IndexType]
    (summands : IndexType → Submodule (MonoidAlgebra ℂ GroupType) (MonoidAlgebra ℂ GroupType))
    (internal : DirectSum.IsInternal summands)
    (simple : ∀ index, IsSimpleModule (MonoidAlgebra ℂ GroupType) (summands index))
    (selected : IndexType) :
    Nat.card {index : IndexType // Nonempty ((summands index) ≃ₗ[MonoidAlgebra ℂ GroupType] (summands selected))} =
      Module.finrank ℂ (summands selected) := by
  classical
  let : ∀ index, FiniteDimensional ℂ (summands index) := fun index => finite_group_algebra_submodule_finiteDimensional (summands index)
  let : ∀ index, IsSimpleModule (MonoidAlgebra ℂ GroupType) (summands index) := simple
  have dimensions := group_algebra_hom_finrank_decomposition summands internal (summands selected)
  rw [group_algebra_regular_hom_finrank] at dimensions
  have indicator : ∀ index,
      Module.finrank ℂ ((summands index) →ₗ[MonoidAlgebra ℂ GroupType] (summands selected)) =
        if Nonempty ((summands index) ≃ₗ[MonoidAlgebra ℂ GroupType] (summands selected)) then 1 else 0 :=
    fun index => simple_group_algebra_hom_finrank (summands index) (summands selected)
  simp_rw [indicator] at dimensions
  rw [Nat.card_eq_fintype_card, Fintype.card_subtype]
  simpa only [Finset.card_filter] using dimensions.symm

noncomputable def simpleSummandSetoid
    {GroupType : Type groupUniverse} [Group GroupType]
    {IndexType : Type indexUniverse}
    (summands : IndexType → Submodule (MonoidAlgebra ℂ GroupType) (MonoidAlgebra ℂ GroupType)) :
    Setoid IndexType :=
  { r := fun first second => Nonempty ((summands first) ≃ₗ[MonoidAlgebra ℂ GroupType] (summands second))
    iseqv :=
      { refl := fun _index => ⟨LinearEquiv.refl _ _⟩
        symm := fun ⟨equivalence⟩ => ⟨equivalence.symm⟩
        trans := fun ⟨first⟩ ⟨second⟩ => ⟨first.trans second⟩ } }

theorem regular_simple_character_identity
    {GroupType : Type groupUniverse} [Group GroupType] [Finite GroupType]
    {IndexType : Type indexUniverse} [Fintype IndexType] [DecidableEq IndexType]
    (summands : IndexType → Submodule (MonoidAlgebra ℂ GroupType) (MonoidAlgebra ℂ GroupType))
    (internal : DirectSum.IsInternal summands)
    (simple : ∀ index, IsSimpleModule (MonoidAlgebra ℂ GroupType) (summands index))
    (character_sum : ∀ element : GroupType, (Representation.leftRegular ℂ GroupType).character element =
      ∑ index, (Representation.ofModule' (k := ℂ) (G := GroupType) (summands index)).character element)
    (element : GroupType)
    [Fintype (Quotient (simpleSummandSetoid summands))] :
    (Representation.leftRegular ℂ GroupType).character element =
      ∑ summandClass : Quotient (simpleSummandSetoid summands),
        (Module.finrank ℂ (summands summandClass.out) : ℂ) *
          (Representation.ofModule' (k := ℂ) (G := GroupType) (summands summandClass.out)).character element := by
  classical
  let classes := Quotient (simpleSummandSetoid summands)
  let projection : IndexType → classes := Quotient.mk _
  let character : IndexType → ℂ := fun index =>
    (Representation.ofModule' (k := ℂ) (G := GroupType) (summands index)).character element
  rw [character_sum, ← Fintype.sum_fiberwise projection character]
  apply Finset.sum_congr rfl
  intro summandClass _member
  have fiber_equiv : ∀ index : IndexType, projection index = summandClass ↔
      Nonempty ((summands index) ≃ₗ[MonoidAlgebra ℂ GroupType] (summands summandClass.out)) := by
    intro index
    conv_lhs => rw [← Quotient.out_eq summandClass]
    rw [Quotient.eq]
    rfl
  have fiber_card : Fintype.card {index : IndexType // projection index = summandClass} =
      Module.finrank ℂ (summands summandClass.out) := by
    rw [Fintype.card_congr (Equiv.subtypeEquivRight fiber_equiv), ← Nat.card_eq_fintype_card]
    exact regular_simple_summand_multiplicity summands internal simple summandClass.out
  have fiber_character : ∀ index : {index : IndexType // projection index = summandClass},
      character index.val = character summandClass.out := by
    intro index
    obtain ⟨equivalence⟩ := (fiber_equiv index.val).mp index.property
    exact equivalent_group_algebra_characters equivalence element
  change (∑ index : {index : IndexType // projection index = summandClass}, character index.val) = _
  rw [Finset.sum_eq_card_nsmul (fun index _member => fiber_character index), nsmul_eq_mul, Finset.card_univ, fiber_card]

end CFSG.SignalizerFunctor.Helpers
