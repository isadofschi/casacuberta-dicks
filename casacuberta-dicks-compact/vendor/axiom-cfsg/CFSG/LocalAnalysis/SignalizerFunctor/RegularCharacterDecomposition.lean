/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/RegularCharacterDecomposition.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.LocalAnalysis.SignalizerFunctor.RegularCharacterValues
public import CFSG.LocalAnalysis.SignalizerFunctor.RegularSimpleMultiplicity
public import CFSG.LocalAnalysis.SignalizerFunctor.SemisimpleCharacterDecomposition
public import Mathlib.Algebra.DirectSum.LinearMap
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
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RepresentationTheory.AlgebraRepresentation.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.SimpleRing.Principal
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

public section

universe groupUniverse

namespace CFSG.SignalizerFunctor.Helpers

theorem finite_group_regular_simple_decomposition
    (GroupType : Type groupUniverse) [Group GroupType] [Finite GroupType] :
    ∃ summands : Set (Submodule (MonoidAlgebra ℂ GroupType) (MonoidAlgebra ℂ GroupType)),
      ∃ finite : summands.Finite,
        DirectSum.IsInternal (fun summand : summands => summand.val) ∧
        (∀ summand ∈ summands, IsSimpleModule (MonoidAlgebra ℂ GroupType) summand) ∧
        (∀ element : GroupType, (Representation.leftRegular ℂ GroupType).character element =
          ∑ summand ∈ finite.toFinset,
            (Representation.ofModule' (k := ℂ) (G := GroupType) summand).character element) := by
  classical
  let : Fintype GroupType := Fintype.ofFinite GroupType
  let : FiniteDimensional ℂ (MonoidAlgebra ℂ GroupType) :=
    Module.Finite.of_basis (MonoidAlgebra.basis GroupType ℂ)
  obtain ⟨summands, finite, independent, spanning, simple, character⟩ :=
    group_algebra_simple_character_decomposition (GroupType := GroupType) (MonoidAlgebra ℂ GroupType)
  refine ⟨summands, finite, ?_, simple, ?_⟩
  · apply DirectSum.isInternal_submodule_of_iSupIndep_of_iSup_eq_top
      ((sSupIndep_iff summands).mp independent)
    rw [iSup_subtype]
    rwa [sSup_eq_iSup] at spanning
  · rwa [group_algebra_regular_representation] at character

theorem finite_group_regular_character_identity
    (GroupType : Type groupUniverse) [Group GroupType] [Finite GroupType] :
    ∃ summands : Set (Submodule (MonoidAlgebra ℂ GroupType) (MonoidAlgebra ℂ GroupType)),
      ∃ finite : summands.Finite,
        DirectSum.IsInternal (fun summand : summands => summand.val) ∧
        (∀ summand ∈ summands, IsSimpleModule (MonoidAlgebra ℂ GroupType) summand) ∧
        (let _ : Finite summands := finite.to_subtype
         let classes := Quotient (simpleSummandSetoid (fun summand : summands => summand.val))
         let _ : Fintype classes := Fintype.ofFinite classes
         ∀ element : GroupType, (Representation.leftRegular ℂ GroupType).character element =
           ∑ summandClass : classes,
             (Module.finrank ℂ summandClass.out.val : ℂ) *
               (Representation.ofModule' (k := ℂ) (G := GroupType) summandClass.out.val).character element) := by
  classical
  obtain ⟨summands, finite, internal, simple, character⟩ := finite_group_regular_simple_decomposition GroupType
  refine ⟨summands, finite, internal, simple, ?_⟩
  let : Fintype summands := finite.fintype
  let : Fintype (Quotient (simpleSummandSetoid (fun summand : summands => summand.val))) := Fintype.ofFinite _
  dsimp only
  intro element
  apply regular_simple_character_identity (fun summand : summands => summand.val) internal
    (fun summand => simple summand.val summand.property)
  intro selected
  rw [character selected]
  exact Finset.sum_subtype finite.toFinset (fun _summand => Set.Finite.mem_toFinset finite) _

end CFSG.SignalizerFunctor.Helpers
