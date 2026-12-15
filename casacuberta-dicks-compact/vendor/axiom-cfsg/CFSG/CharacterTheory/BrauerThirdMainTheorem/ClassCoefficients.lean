/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/BrauerThirdMainTheorem/ClassCoefficients.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.Blocks.Defs
public import CFSG.CharacterTheory.BrauerThirdMainTheorem.CentralIntegrality
public import CFSG.CharacterTheory.BrauerThirdMainTheorem.Convolution
public import CFSG.CharacterTheory.BrauerThirdMainTheorem.LocalRing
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
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.PiTensorProduct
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
public import Std.Tactic.BVDecide.Normalize.Prop
public import Mathlib.Algebra.Group.ConjFinite

public section

open CFSG
open scoped Classical

namespace CFSG.BrauerThirdMainTheorem.Helpers

@[expose] noncomputable def classCoefficients {G : Type*} [Group G] (conjugacyClass : ConjClasses G) : G → ℂ :=
  fun element => if ConjClasses.mk element = conjugacyClass then 1 else 0

theorem classCoefficients_central {G : Type*} [Group G]
    (m : Ideal BlocksAlgInt) (hm : m.IsMaximal) (conjugacyClass : ConjClasses G) :
    BlocksIsCentralR m (classCoefficients conjugacyClass) := by
  classical
  constructor
  · intro element
    unfold classCoefficients
    split_ifs
    · exact localRing_one m hm
    · exact localRing_zero m hm
  · intro element conjugator
    have hequal : ConjClasses.mk (conjugator * element * conjugator⁻¹) = ConjClasses.mk element :=
      ConjClasses.mk_eq_mk_iff_isConj.mpr (isConj_iff.mpr ⟨conjugator, rfl⟩).symm
    simp only [classCoefficients, hequal]

theorem central_class_expansion {G : Type*} [Group G] [Finite G]
    (coefficients : G → ℂ) (hcentral : ∀ element conjugator : G,
      coefficients (conjugator * element * conjugator⁻¹) = coefficients element)
    (representatives : ConjClasses G → G)
    (hrepresentatives : ∀ conjugacyClass, ConjClasses.mk (representatives conjugacyClass) = conjugacyClass) :
    coefficients = ∑ᶠ conjugacyClass : ConjClasses G,
      coefficients (representatives conjugacyClass) • classCoefficients conjugacyClass := by
  classical
  let : Fintype (ConjClasses G) := Fintype.ofFinite _
  rw [finsum_eq_sum_of_fintype]
  ext element
  rw [Finset.sum_apply]
  simp only [Pi.smul_apply, smul_eq_mul, classCoefficients, mul_ite, mul_one, mul_zero]
  rw [Finset.sum_eq_single (ConjClasses.mk element)]
  · have hconjugate : IsConj (representatives (ConjClasses.mk element)) element :=
      ConjClasses.mk_eq_mk_iff_isConj.mp (hrepresentatives _)
    obtain ⟨conjugator, hconjugator⟩ := isConj_iff.mp hconjugate
    rw [ite_eq_left rfl]
    exact (congrArg coefficients hconjugator).symm.trans
      (hcentral (representatives (ConjClasses.mk element)) conjugator)
  · intro other _ hother
    exact ite_eq_right (Ne.symm hother)
  · intro hnotMember
    exact (hnotMember (Finset.mem_univ _)).elim

theorem centralChar_maxIdeal_coefficients {G : Type*} [Group G] [Finite G]
    (m : Ideal BlocksAlgInt) (hm : m.IsMaximal)
    {character coefficients : G → ℂ} (hcharacter : character ∈ BlocksIrr G)
    (hcoefficients : ∀ element, coefficients element ∈ BlocksLocalMaxIdeal m)
    (hcentral : ∀ element conjugator : G,
      coefficients (conjugator * element * conjugator⁻¹) = coefficients element) :
    BlocksCentralChar character coefficients ∈ BlocksLocalMaxIdeal m := by
  classical
  let : Fintype (ConjClasses G) := Fintype.ofFinite _
  choose representatives hrepresentatives using (fun conjugacyClass : ConjClasses G =>
    ConjClasses.exists_rep conjugacyClass)
  rw [central_class_expansion coefficients hcentral representatives hrepresentatives,
    finsum_eq_sum_of_fintype, centralChar_sum]
  apply localMaxIdeal_sum m hm
  intro conjugacyClass _
  rw [centralChar_smul]
  exact localMaxIdeal_mul_localRing m hm (hcoefficients _)
    (centralChar_localRing m hm hcharacter (classCoefficients_central m hm conjugacyClass))

end CFSG.BrauerThirdMainTheorem.Helpers
