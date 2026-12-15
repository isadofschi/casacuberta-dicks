/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/BrauerThirdMainTheorem/CentralIntegrality.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.Blocks.Defs
public import CFSG.CharacterTheory.BrauerThirdMainTheorem.CentralCharacters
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
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.HopfAlgebra.Basic

public section

open CFSG
namespace CFSG.BrauerThirdMainTheorem.Helpers

theorem centralChar_integral_coefficients {G : Type*} [Group G] [Finite G]
    {character coefficients : G → ℂ} (hcharacter : character ∈ BlocksIrr G)
    (hcoefficients : ∀ element, coefficients element ∈ BlocksAlgInt)
    (hcentral : ∀ element conjugator : G,
      coefficients (conjugator * element * conjugator⁻¹) = coefficients element) :
    IsIntegral ℤ (BlocksCentralChar character coefficients) := by
  classical
  let : Fintype G := Fintype.ofFinite G
  obtain ⟨space, _, _, _, representation, hirreducible, rfl⟩ := hcharacter
  let : representation.IsIrreducible := hirreducible
  let integerElement : MonoidAlgebra BlocksAlgInt G :=
    ∑ element : G, MonoidAlgebra.single element ⟨coefficients element, hcoefficients element⟩
  have : Algebra.IsIntegral ℤ BlocksAlgInt :=
    IsIntegralClosure.isIntegral_algebra ℤ ℂ
  have hintegerElement : IsIntegral ℤ integerElement :=
    isIntegral_trans (R := ℤ) (A := BlocksAlgInt) integerElement
      (Algebra.IsIntegral.isIntegral (R := BlocksAlgInt) integerElement)
  let coefficientMap := MonoidAlgebra.mapRingHom G BlocksAlgInt.val.toRingHom
  let actionMap := representation.asAlgebraHom.toRingHom.comp coefficientMap
  have hoperatorIntegral : IsIntegral ℤ (actionMap integerElement) := by
    apply IsIntegral.map_of_comp_eq (RingHom.id ℤ) actionMap
    · ext integer
      simp
    · exact hintegerElement
  have hoperator : actionMap integerElement = coefficientOperator representation coefficients := by
    simp only [actionMap, coefficientMap, integerElement, RingHom.comp_apply, map_sum,
      MonoidAlgebra.mapRingHom_single, coefficientOperator]
    apply Finset.sum_congr rfl
    intro element _
    change representation.asAlgebraHom (MonoidAlgebra.single element (coefficients element)) = _
    exact Representation.asAlgebraHom_single representation element (coefficients element)
  rw [hoperator, coefficientOperator_scalar representation coefficients hcentral] at hoperatorIntegral
  have : Nontrivial representation.asModule :=
    IsSimpleModule.nontrivial (MonoidAlgebra ℂ G) representation.asModule
  have : Nontrivial space := representation.asModuleEquiv.symm.toEquiv.nontrivial
  apply (isIntegral_algebraMap_iff (R := ℤ) (A := ℂ) (B := Module.End ℂ space)).mp
  exact hoperatorIntegral

theorem centralChar_localRing {G : Type*} [Group G] [Finite G]
    (m : Ideal BlocksAlgInt) (hm : m.IsMaximal)
    {character coefficients : G → ℂ} (hcharacter : character ∈ BlocksIrr G)
    (hcoefficients : BlocksIsCentralR m coefficients) :
    BlocksCentralChar character coefficients ∈ BlocksLocalRing m := by
  classical
  let : Fintype G := Fintype.ofFinite G
  obtain ⟨denominator, hdenominator, hvalues⟩ := common_denominator m hm Finset.univ
    coefficients (fun entry _ => hcoefficients.1 entry)
  let scaled : G → ℂ := (denominator : ℂ) • coefficients
  have hscaled : ∀ element, scaled element ∈ BlocksAlgInt := by
    intro element
    obtain ⟨numerator, hnumerator⟩ := hvalues element (Finset.mem_univ element)
    change (denominator : ℂ) * coefficients element ∈ BlocksAlgInt
    rw [← hnumerator]
    exact numerator.property
  have hscaledCentral : ∀ element conjugator : G,
      scaled (conjugator * element * conjugator⁻¹) = scaled element := by
    intro element conjugator
    change (denominator : ℂ) * coefficients (conjugator * element * conjugator⁻¹) =
      (denominator : ℂ) * coefficients element
    rw [hcoefficients.2]
  have hintegral := centralChar_integral_coefficients hcharacter hscaled hscaledCentral
  let numerator : BlocksAlgInt := ⟨BlocksCentralChar character scaled,
    (mem_integralClosure_iff ℤ ℂ).mpr hintegral⟩
  refine ⟨numerator, denominator, hdenominator, ?_⟩
  change BlocksCentralChar character coefficients =
    BlocksCentralChar character ((denominator : ℂ) • coefficients) / (denominator : ℂ)
  rw [centralChar_smul, mul_div_cancel_left₀ _ (denominator_ne_zero m hdenominator)]

end CFSG.BrauerThirdMainTheorem.Helpers
