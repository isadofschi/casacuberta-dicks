/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/CoprimeClassDegreeScalarAlternative.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.LocalAnalysis.SignalizerFunctor.AlgebraicIntegerCancellation
public import CFSG.LocalAnalysis.SignalizerFunctor.CharacterIntegrality
public import CFSG.LocalAnalysis.SignalizerFunctor.ClassSumIntegrality
public import CFSG.LocalAnalysis.SignalizerFunctor.FiniteOrderScalarAlternative
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.Convex.StrictCombination
public import Mathlib.Analysis.InnerProductSpace.OfNorm
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.NumberField.House
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.RepresentationTheory.Character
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

universe groupUniverse vectorUniverse

namespace CFSG.SignalizerFunctor.Helpers

@[expose] noncomputable def conjugacyClassFinset
    {GroupType : Type groupUniverse} [Group GroupType] [Finite GroupType]
    (element : GroupType) : Finset GroupType := by
  classical
  exact (Set.toFinite (ConjClasses.mk element).carrier).toFinset

theorem mem_conjugacyClassFinset
    {GroupType : Type groupUniverse} [Group GroupType] [Finite GroupType]
    (element selected : GroupType) : selected ∈ conjugacyClassFinset element ↔ IsConj element selected := by
  classical
  simp only [conjugacyClassFinset, Set.Finite.mem_toFinset, ConjClasses.mem_carrier_iff_mk_eq,
    ConjClasses.mk_eq_mk_iff_isConj, isConj_comm]

theorem conjugacyClassFinset_invariant
    {GroupType : Type groupUniverse} [Group GroupType] [Finite GroupType]
    (element conjugator selected : GroupType) (member : selected ∈ conjugacyClassFinset element) :
    conjugator * selected * conjugator⁻¹ ∈ conjugacyClassFinset element := by
  rw [mem_conjugacyClassFinset] at member ⊢
  exact member.trans (isConj_iff.mpr ⟨conjugator, rfl⟩)

theorem conjugacyClassFinset_same_character
    {GroupType : Type groupUniverse} [Group GroupType] [Finite GroupType]
    {VectorType : Type vectorUniverse} [AddCommGroup VectorType] [Module ℂ VectorType]
    (representation : Representation ℂ GroupType VectorType) (element selected : GroupType)
    (member : selected ∈ conjugacyClassFinset element) :
    representation.character selected = representation.character element := by
  obtain ⟨conjugator, equal⟩ := isConj_iff.mp ((mem_conjugacyClassFinset element selected).mp member)
  rw [← equal]
  exact representation.char_conj element conjugator

theorem coprime_class_degree_character_ratio_integral
    {GroupType : Type groupUniverse} [Group GroupType] [Finite GroupType]
    {VectorType : Type vectorUniverse} [AddCommGroup VectorType] [Module ℂ VectorType]
    [FiniteDimensional ℂ VectorType] [Nontrivial VectorType]
    (representation : Representation ℂ GroupType VectorType) [representation.IsIrreducible]
    (element : GroupType)
    (coprime : Nat.Coprime (Module.finrank ℂ VectorType) (conjugacyClassFinset element).card) :
    IsIntegral ℤ (representation.character element / (Module.finrank ℂ VectorType : ℂ)) := by
  apply integral_coprime_quotient (representation.character element) (Module.finrank ℂ VectorType)
    (conjugacyClassFinset element).card (Module.finrank_pos (R := ℂ) (M := VectorType)) coprime
    (finite_group_character_integral representation element)
  exact irreducible_class_sum_central_character_integral representation (conjugacyClassFinset element)
    (conjugacyClassFinset_invariant element) element (conjugacyClassFinset_same_character representation element)

theorem coprime_class_degree_scalar_alternative
    {GroupType : Type groupUniverse} [Group GroupType] [Finite GroupType]
    {VectorType : Type vectorUniverse} [AddCommGroup VectorType] [Module ℂ VectorType]
    [FiniteDimensional ℂ VectorType] [Nontrivial VectorType]
    (representation : Representation ℂ GroupType VectorType) [representation.IsIrreducible]
    (element : GroupType)
    (coprime : Nat.Coprime (Module.finrank ℂ VectorType) (conjugacyClassFinset element).card) :
    representation.character element = 0 ∨
      representation element = (representation.character element / (Module.finrank ℂ VectorType : ℂ)) •
        (1 : Module.End ℂ VectorType) := by
  have finite_order : representation element ^ orderOf element = 1 := by
    rw [← map_pow, pow_orderOf_eq_one, map_one]
  exact finite_order_integral_trace_ratio_scalar_alternative (representation element) (orderOf element)
    (orderOf_pos element) finite_order (coprime_class_degree_character_ratio_integral representation element coprime)

end CFSG.SignalizerFunctor.Helpers
