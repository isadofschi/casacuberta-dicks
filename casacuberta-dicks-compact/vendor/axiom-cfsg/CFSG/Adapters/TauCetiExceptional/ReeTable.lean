/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/ReeTable.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.TauCetiExceptional.ReeBasis
public import CFSG.Adapters.TauCetiExceptional.ReeCoeff
public import CFSG.Quasithin.Background.G2UCodes
public import CFSG.Quasithin.Background.G2URoots
public import Mathlib
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.QuadraticAlgebra.Defs
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Bitwise
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.Basify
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
public import TauCeti.Algebra.Lie.G2.ShortRoot.AdmissibleLattice

public section

namespace CFSG.TauCetiBridge.Ree

open CFSG.Blueprint.Chevalley CFSG.Quasithin.G2U

@[expose] def conjCoeff (E E2 X : Matrix (Fin 7) (Fin 7) ℤ) : ℕ → Matrix (Fin 7) (Fin 7) ℤ
  | 0 => X
  | 1 => E * X - X * E
  | 2 => E2 * X - E * X * E + X * E2
  | 3 => E * X * E2 - E2 * X * E
  | _ => E2 * X * E2

theorem conjCoeff_inl_zero : ∀ s : Fin 14, ∀ j : Fin 5,
    conjCoeff (tcE (.inl 0)) (tcE2 (.inl 0)) (basisMat s) j =
      ∑ u : Fin 14, colXc j (nodeMap 0) (lab s) (lab u) • basisMat u := by
  decide +kernel

theorem conjCoeff_inl_one : ∀ s : Fin 14, ∀ j : Fin 5,
    conjCoeff (tcE (.inl 1)) (tcE2 (.inl 1)) (basisMat s) j =
      ∑ u : Fin 14, colXc j (nodeMap 1) (lab s) (lab u) • basisMat u := by
  decide +kernel

theorem conjCoeff_inr_zero : ∀ s : Fin 14, ∀ j : Fin 5,
    conjCoeff (tcE (.inr 0)) (tcE2 (.inr 0)) (basisMat s) j =
      ∑ u : Fin 14, colYc j (nodeMap 0) (lab s) (lab u) • basisMat u := by
  decide +kernel

theorem conjCoeff_inr_one : ∀ s : Fin 14, ∀ j : Fin 5,
    conjCoeff (tcE (.inr 1)) (tcE2 (.inr 1)) (basisMat s) j =
      ∑ u : Fin 14, colYc j (nodeMap 1) (lab s) (lab u) • basisMat u := by
  decide +kernel

theorem conjCoeff_inl (i : Fin 2) (s : Fin 14) (j : Fin 5) :
    conjCoeff (tcE (.inl i)) (tcE2 (.inl i)) (basisMat s) j =
      ∑ u : Fin 14, colXc j (nodeMap i) (lab s) (lab u) • basisMat u := by
  fin_cases i
  · exact conjCoeff_inl_zero s j
  · exact conjCoeff_inl_one s j

theorem conjCoeff_inr (i : Fin 2) (s : Fin 14) (j : Fin 5) :
    conjCoeff (tcE (.inr i)) (tcE2 (.inr i)) (basisMat s) j =
      ∑ u : Fin 14, colYc j (nodeMap i) (lab s) (lab u) • basisMat u := by
  fin_cases i
  · exact conjCoeff_inr_zero s j
  · exact conjCoeff_inr_one s j

end CFSG.TauCetiBridge.Ree
